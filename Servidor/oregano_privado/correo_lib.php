<?php
declare(strict_types=1);
// Funciones comunes de oregano_api (correo y Google OAuth).
// Ubicar en oregano_privado/ (fuera de public_html), junto a config.php (base de datos)
// y config_correo.php (secreto de firma y limites).
//
// FIRMA (la calcula la exe, el cliente no captura nada):
//   X-Oregano-Ts     segundos Unix (UTC)
//   X-Oregano-Nonce  32 hex aleatorios, no se aceptan repetidos
//   X-Oregano-Firma  hex( HMAC-SHA256( "v1\n" . ts . "\n" . nonce . "\n" . sha256hex(cuerpo), secreto ) )
// El cuerpo (JSON con el RFC, destinatarios y adjuntos) queda cubierto por su sha256.

function oc_config(): array {
    static $c = null;
    if ($c === null) {
        $c = require __DIR__ . '/config_correo.php';
    }
    return $c;
}

function oc_responder(int $code, bool $ok, string $error = '', string $codigo = '', array $extra = []): never {
    http_response_code($code);
    echo json_encode(['ok' => $ok, 'codigo' => $codigo, 'error' => $error] + $extra, JSON_UNESCAPED_UNICODE);
    exit;
}

function oc_pdo(): PDO {
    $db = require __DIR__ . '/config.php';
    return new PDO('mysql:host=' . $db['db_host'] . ';dbname=' . $db['db_name'] . ';charset=utf8mb4',
        $db['db_user'], $db['db_pass'],
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_EMULATE_PREPARES => false]);
}

// Sin X-Forwarded-For: lo puede inventar el cliente.
function oc_ip(): string {
    return substr((string)($_SERVER['REMOTE_ADDR'] ?? ''), 0, 45);
}

// Bitacora del servidor. Nunca detiene la respuesta.
function oc_registrar(PDO $pdo, string $rfc, string $empresa, string $resultado, string $codigo,
                      int $destinatarios = 0, int $bytes = 0, string $version = ''): void {
    try {
        $pdo->prepare('INSERT INTO correo_envios_srv (fecha, rfc, id_empresa, ip, destinatarios, bytes, resultado, codigo, version) ' .
                      'VALUES (NOW(), ?, ?, ?, ?, ?, ?, ?, ?)')
            ->execute([substr($rfc, 0, 13), substr($empresa, 0, 5), oc_ip(), $destinatarios, $bytes,
                       $resultado, substr($codigo, 0, 20), substr($version, 0, 20)]);
    } catch (Throwable $e) {
        error_log('Oregano correo bitacora: ' . $e->getMessage());
    }
}

function oc_verificar_firma(PDO $pdo, string $cuerpo, string $rfc = '', string $empresa = ''): void {
    $cfg = oc_config();

    // Demasiadas firmas invalidas desde esta IP hoy: rechazar sin revisar.
    $st = $pdo->prepare("SELECT COUNT(*) FROM correo_envios_srv WHERE ip=? AND codigo='FIRMA' AND fecha>=CURDATE()");
    $st->execute([oc_ip()]);
    if ((int)$st->fetchColumn() >= (int)$cfg['max_fallas_firma_ip']) {
        oc_responder(429, false, 'Demasiadas solicitudes rechazadas desde este equipo; intente mañana.', 'FIRMA_LIMITE');
    }

    $ts    = (string)($_SERVER['HTTP_X_OREGANO_TS'] ?? '');
    $nonce = strtolower((string)($_SERVER['HTTP_X_OREGANO_NONCE'] ?? ''));
    $firma = strtolower((string)($_SERVER['HTTP_X_OREGANO_FIRMA'] ?? ''));
    if (!preg_match('/^\d{9,11}$/D', $ts) || !preg_match('/^[0-9a-f]{32}$/D', $nonce) ||
        !preg_match('/^[0-9a-f]{64}$/D', $firma)) {
        oc_registrar($pdo, $rfc, $empresa, 'RECHAZO', 'FIRMA');
        oc_responder(401, false, 'Solicitud sin firma. Actualice el sistema de facturación.', 'FIRMA');
    }
    $mensaje  = "v1\n" . $ts . "\n" . $nonce . "\n" . hash('sha256', $cuerpo);
    $esperada = hash_hmac('sha256', $mensaje, hex2bin($cfg['firma_secreto']));
    if (!hash_equals($esperada, $firma)) {
        oc_registrar($pdo, $rfc, $empresa, 'RECHAZO', 'FIRMA');
        oc_responder(401, false, 'Firma inválida. Actualice el sistema de facturación.', 'FIRMA');
    }
    // La firma es valida: si la hora no coincide se regresa la del servidor para que
    // la exe corrija la diferencia y reintente una vez.
    $ahora = time();
    if (abs($ahora - (int)$ts) > (int)$cfg['ventana_firma']) {
        oc_responder(401, false, 'La fecha y hora del equipo no coinciden con las del servidor.', 'FIRMA_HORA',
                     ['ts_servidor' => $ahora]);
    }
    try {
        $pdo->prepare('INSERT INTO correo_nonces (nonce, creado) VALUES (?, NOW())')->execute([$nonce]);
    } catch (PDOException $e) {
        if ((int)($e->errorInfo[1] ?? 0) === 1062) {
            oc_registrar($pdo, $rfc, $empresa, 'RECHAZO', 'FIRMA');
            oc_responder(401, false, 'Solicitud repetida.', 'FIRMA');
        }
        throw $e;
    }
    if (random_int(1, 100) === 1) {
        $pdo->exec('DELETE FROM correo_nonces WHERE creado < NOW() - INTERVAL 1 HOUR');
    }
}
