<?php
declare(strict_types=1);
// Ubicar en public_html/oregano_api/google_oauth.php
// Entrega client_id / client_secret de Google OAuth SOLO a peticiones firmadas por la
// exe (ver oregano_privado/correo_lib.php). Antes cualquiera con la URL los obtenia.
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
header('X-Content-Type-Options: nosniff');

require dirname(__DIR__, 2) . '/oregano_privado/correo_lib.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') oc_responder(405, false, 'Método no permitido', 'DATOS');

try {
    $pdo = oc_pdo();
    oc_verificar_firma($pdo, '');          // GET sin cuerpo: se firma sha256("")
} catch (Throwable $e) {
    error_log('Oregano google_oauth: ' . $e->getMessage());
    oc_responder(503, false, 'Servicio temporalmente no disponible', 'SERVICIO');
}

$file = dirname(__DIR__, 2) . '/oregano_privado/google_oauth_config.php';
if (!is_file($file)) oc_responder(503, false, 'Configuración Google no disponible', 'SERVICIO');
$config = require $file;
$id     = trim((string)($config['client_id'] ?? ''));
$secret = trim((string)($config['client_secret'] ?? ''));
if ($id === '' || $secret === '') oc_responder(503, false, 'Credenciales Google incompletas', 'SERVICIO');

http_response_code(200);
echo json_encode(['ok' => true, 'client_id' => $id, 'client_secret' => $secret], JSON_UNESCAPED_SLASHES);
