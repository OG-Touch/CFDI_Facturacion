<?php
declare(strict_types=1);
// Ubicar en public_html/oregano_api/enviar_correo.php
// PHP 8+, PDO MySQL. Funciones y firma en oregano_privado/correo_lib.php.
//
// Sin activacion ni clave por cliente: la exe firma cada peticion (ver correo_lib.php).
// El RFC se registra solo en su primer envio (tabla correo_rfc). Control del servidor:
//   - correo_rfc.bloqueado = 1      -> 403 BLOQUEADO
//   - limite diario por RFC / IP / global (config_correo.php; correo_rfc.limite_diario
//     cambia el de un RFC)        -> 429 LIMITE_DIARIO
// Respuesta: {"ok":bool, "codigo":"...", "error":"..."} en UTF-8.
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');

require dirname(__DIR__, 2) . '/oregano_privado/correo_lib.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') oc_responder(405, false, 'Método no permitido', 'DATOS');
if (stripos($_SERVER['CONTENT_TYPE'] ?? '', 'application/json') !== 0) oc_responder(415, false, 'Se requiere JSON', 'DATOS');
if ((int)($_SERVER['CONTENT_LENGTH'] ?? 0) > 15000000) oc_responder(413, false, 'Solicitud demasiado grande', 'DATOS');
$raw = file_get_contents('php://input', false, null, 0, 15000001);
if ($raw === false || strlen($raw) > 15000000) oc_responder(413, false, 'Solicitud demasiado grande', 'DATOS');
$d = json_decode($raw, true);
if (!is_array($d)) oc_responder(400, false, 'JSON inválido', 'DATOS');

$cfg     = oc_config();
$rfc     = strtoupper(trim((string)($d['rfc'] ?? '')));
$empresa = (string)($d['company'] ?? '');
$version = substr((string)($d['version'] ?? ''), 0, 20);
if (!preg_match('/^[A-Z&Ñ0-9]{12,13}$/uD', $rfc)) oc_responder(400, false, 'RFC inválido', 'DATOS');
if (!preg_match('/^[A-Za-z0-9_-]{0,5}$/D', $empresa)) oc_responder(400, false, 'Empresa inválida', 'DATOS');

try {
    $pdo = oc_pdo();
    oc_verificar_firma($pdo, $raw, $rfc, $empresa);

    // Nombre a mostrar en From: el de la empresa del cliente.
    $nombre = trim(preg_replace('/[\x00-\x1F\x7F"<>\\\\]+/u', ' ', (string)($d['nombre'] ?? '')) ?? '');
    if (!mb_check_encoding($nombre, 'UTF-8')) $nombre = '';
    $nombre = mb_substr($nombre, 0, 60, 'UTF-8');

    // Registro automatico del RFC en su primer envio.
    $pdo->prepare('INSERT INTO correo_rfc (rfc, id_empresa, nombre, primer_envio) VALUES (?, ?, ?, NOW()) ' .
                  'ON DUPLICATE KEY UPDATE id_empresa=VALUES(id_empresa), ' .
                  "nombre=IF(VALUES(nombre)<>'', VALUES(nombre), nombre)")
        ->execute([$rfc, $empresa, $nombre]);
    $st = $pdo->prepare('SELECT bloqueado, motivo, limite_diario FROM correo_rfc WHERE rfc=?');
    $st->execute([$rfc]);
    $r = $st->fetch(PDO::FETCH_ASSOC) ?: ['bloqueado' => 0, 'motivo' => null, 'limite_diario' => null];

    if ((int)$r['bloqueado'] === 1) {
        oc_registrar($pdo, $rfc, $empresa, 'RECHAZO', 'BLOQUEADO', 0, 0, $version);
        oc_responder(403, false, 'El envío de correo está suspendido para este RFC. Comuníquese con Orégano Software.', 'BLOQUEADO');
    }

    // Limites del dia (solo cuentan los envios aceptados).
    $limRfc = $r['limite_diario'] !== null ? (int)$r['limite_diario'] : (int)$cfg['limite_diario_rfc'];
    $cuenta = function (string $where, array $p) use ($pdo): int {
        $st = $pdo->prepare("SELECT COUNT(*) FROM correo_envios_srv WHERE resultado='OK' AND fecha>=CURDATE() AND $where");
        $st->execute($p);
        return (int)$st->fetchColumn();
    };
    if ($cuenta('rfc=?', [$rfc]) >= $limRfc ||
        $cuenta('ip=?', [oc_ip()]) >= (int)$cfg['limite_diario_ip'] ||
        $cuenta('1=1', []) >= (int)$cfg['limite_diario_global']) {
        oc_registrar($pdo, $rfc, $empresa, 'RECHAZO', 'LIMITE_DIARIO', 0, 0, $version);
        oc_responder(429, false, 'Límite diario de correo alcanzado, intente mañana o use otra cuenta.', 'LIMITE_DIARIO');
    }
} catch (Throwable $e) {
    error_log('Oregano correo DB: ' . $e->getMessage());
    oc_responder(503, false, 'Servicio temporalmente no disponible', 'SERVICIO');
}

$to      = $d['to'] ?? '';
$reply   = $d['reply_to'] ?? '';
$subject = $d['subject'] ?? '';
$html    = $d['html'] ?? '';
$files   = $d['attachments'] ?? [];
if (!is_string($to) || !is_string($reply) || !is_string($subject) || !is_string($html) || !is_array($files))
    oc_responder(400, false, 'Datos inválidos', 'DATOS');
$dest = preg_split('/[,;]+/', $to, -1, PREG_SPLIT_NO_EMPTY);
$dest = $dest ? array_map('trim', $dest) : [];
if (!$dest || count($dest) > (int)$cfg['max_destinatarios'])
    oc_responder(400, false, 'Número de destinatarios inválido (máximo ' . (int)$cfg['max_destinatarios'] . ')', 'DATOS');
foreach ($dest as $email)
    if (!filter_var($email, FILTER_VALIDATE_EMAIL) || preg_match('/[\r\n]/', $email))
        oc_responder(400, false, 'Destinatario inválido: ' . substr($email, 0, 80), 'DATOS');
if ($reply !== '' && (!filter_var($reply, FILTER_VALIDATE_EMAIL) || preg_match('/[\r\n]/', $reply)))
    oc_responder(400, false, 'Correo de respuesta (Reply-To) inválido', 'DATOS');
if ($subject === '' || strlen($subject) > 300 || preg_match('/[\r\n]/', $subject)) oc_responder(400, false, 'Asunto inválido', 'DATOS');
if (strlen($html) > 500000) oc_responder(400, false, 'Mensaje demasiado grande', 'DATOS');
if (count($files) > (int)$cfg['max_adjuntos']) oc_responder(400, false, 'Demasiados adjuntos', 'DATOS');

$remitente = $cfg['remitente'];
$deNombre  = $nombre !== '' ? $nombre : $cfg['remitente_nombre'];
$boundary  = '=_Oregano_' . bin2hex(random_bytes(18));
$headers = [
    'From: =?UTF-8?B?' . base64_encode($deNombre) . '?= <' . $remitente . '>',
    'MIME-Version: 1.0',
    'Content-Type: multipart/mixed; boundary="' . $boundary . '"',
    'X-Mailer: Oregano Facturacion',
];
if ($reply !== '') $headers[] = 'Reply-To: ' . $reply;
$body  = "This is a multipart MIME message.\r\n";
$body .= '--' . $boundary . "\r\nContent-Type: text/html; charset=UTF-8\r\nContent-Transfer-Encoding: base64\r\n\r\n";
$body .= chunk_split(base64_encode($html), 76, "\r\n");
$bytes = 0;
foreach ($files as $f) {
    if (!is_array($f) || !is_string($f['name'] ?? null) || !is_string($f['data'] ?? null)) oc_responder(400, false, 'Adjunto inválido', 'DATOS');
    $name = basename(str_replace('\\', '/', $f['name']));
    if (!preg_match('/^[A-Za-z0-9_.-]{1,120}$/D', $name)) oc_responder(400, false, 'Nombre de adjunto inválido', 'DATOS');
    $ext = strtolower(pathinfo($name, PATHINFO_EXTENSION));
    if (!in_array($ext, ['xml', 'pdf'], true)) oc_responder(400, false, 'Solo se permiten adjuntos XML y PDF', 'DATOS');
    $bin = base64_decode($f['data'], true);
    if ($bin === false || strlen($bin) > 8 * 1024 * 1024) oc_responder(400, false, 'Adjunto inválido o mayor de 8 MB', 'DATOS');
    $bytes += strlen($bin);
    $mime = $ext === 'pdf' ? 'application/pdf' : 'application/xml';
    $body .= '--' . $boundary . "\r\nContent-Type: $mime; name=\"$name\"\r\n";
    $body .= "Content-Transfer-Encoding: base64\r\nContent-Disposition: attachment; filename=\"$name\"\r\n\r\n";
    $body .= chunk_split(base64_encode($bin), 76, "\r\n");
}
$body .= '--' . $boundary . "--\r\n";
$encodedSubject = '=?UTF-8?B?' . base64_encode($subject) . '?=';

// mail() entrega al MTA local de cPanel/Exim: true = aceptado, no entrega final.
try {
    $accepted = mail(implode(', ', $dest), $encodedSubject, $body, implode("\r\n", $headers), '-f' . $remitente);
} catch (Throwable $e) {
    error_log('Oregano correo envio: ' . $e->getMessage());
    $accepted = false;
}
if (!$accepted) {
    oc_registrar($pdo, $rfc, $empresa, 'ERROR', 'MTA', count($dest), $bytes, $version);
    oc_responder(502, false, 'El servidor de correo no aceptó el mensaje', 'MTA');
}
oc_registrar($pdo, $rfc, $empresa, 'OK', '', count($dest), $bytes, $version);
try {
    $pdo->prepare('UPDATE correo_rfc SET ultimo_envio=NOW() WHERE rfc=?')->execute([$rfc]);
} catch (Throwable $e) {
}
oc_responder(200, true);
