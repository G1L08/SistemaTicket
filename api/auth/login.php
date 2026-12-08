<?php
header('Content-Type: application/json');
require_once '../config/database.php';

$entorno = 'DEV';

if ($entorno === 'DEV') {
    $base_url = 'https://201.150.215.35';
    $api_key = 'gawrqP5fho5U5WhnGAjeCaynAzD2pV8yWUBoyrLiDh99Pis9';
    $verificar_ssl = false;
} else {
    $base_url = 'https://dar.uaeh.edu.mx';
    $api_key = 'gawrqP5fho5U5WhnGAjeCaynAzD2pV8yWUBoyrLiDh99Pis9';
    $verificar_ssl = true;
}

$data = json_decode(file_get_contents("php://input"));
$no_empleado = trim($data->no_empleado ?? '');
$password = $data->password ?? $data->contraseña ?? '';

if (empty($no_empleado) || empty($password)) {
    echo json_encode(['success' => false, 'message' => 'Faltan credenciales']);
    exit;
}

$ch = curl_init($base_url . '/api/v1/auth/login/');
$payload = json_encode([
    "username" => $no_empleado,
    "password" => $password
]);

curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, $payload);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
curl_setopt($ch, CURLOPT_HTTPHEADER, [
    'Content-Type: application/json',
    'X-API-Key: ' . $api_key
]);
curl_setopt($ch, CURLOPT_TIMEOUT, 10);
if (!$verificar_ssl) {
    curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
    curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, false);
}

$response = curl_exec($ch);
$http_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

if ($http_code != 200) {
    echo json_encode(['success' => false, 'message' => 'Credenciales incorrectas o servicio no disponible.']);
    exit;
}

$api_result = json_decode($response, true);
if (!isset($api_result['success']) || $api_result['success'] !== true) {
    echo json_encode(['success' => false, 'message' => 'Credenciales incorrectas.']);
    exit;
}

$token = $api_result['data']['token'] ?? null;

$nombre_real = "Empleado";
$apellido_real = $no_empleado;
$correo_real = $no_empleado . "@uaeh.edu.mx";

if ($token) {
    $ch2 = curl_init($base_url . '/api/v1/asesores/detalle/');
    $payload2 = json_encode(["numero_empleado" => $no_empleado]);
    
    curl_setopt($ch2, CURLOPT_POST, true);
    curl_setopt($ch2, CURLOPT_POSTFIELDS, $payload2);
    curl_setopt($ch2, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch2, CURLOPT_HTTPHEADER, [
        'Content-Type: application/json',
        'X-API-Key: ' . $api_key,
        'Authorization: Bearer ' . $token
    ]);
    curl_setopt($ch2, CURLOPT_TIMEOUT, 10);
    if (!$verificar_ssl) {
        curl_setopt($ch2, CURLOPT_SSL_VERIFYPEER, false);
        curl_setopt($ch2, CURLOPT_SSL_VERIFYHOST, false);
    }

    $response2 = curl_exec($ch2);
    $http_code2 = curl_getinfo($ch2, CURLINFO_HTTP_CODE);
    curl_close($ch2);

    if ($http_code2 == 200) {
        $asesor_data = json_decode($response2, true);
        if (isset($asesor_data['success']) && $asesor_data['success'] === true) {
            $nombre_completo = $asesor_data['data']['nombre'] ?? '';
            $correo_real = $asesor_data['data']['correo'] ?? $correo_real;
            
            $partes = explode(' ', $nombre_completo);
            if (count($partes) > 1) {
                $nombre_real = $partes[0];
                $apellido_real = implode(' ', array_slice($partes, 1));
            } else {
                $nombre_real = $nombre_completo;
                $apellido_real = "";
            }
        }
    }
}

try {
    $stmt = $pdo->prepare("SELECT u.*, GROUP_CONCAT(r.Nombre_rol) as roles 
                           FROM Usuario u 
                           LEFT JOIN UsuarioRol ur ON u.Id_usuario = ur.Id_usuario 
                           LEFT JOIN Rol r ON ur.Id_rol = r.Id_rol 
                           WHERE u.No_empleado = ? 
                           GROUP BY u.Id_usuario");
    $stmt->execute([$no_empleado]);
    $usuario = $stmt->fetch();

    if ($usuario) {
        if ($usuario['estado'] == 0) {
            echo json_encode(['success' => false, 'message' => 'Su cuenta está inactiva. Comuníquese con TI.']);
            exit;
        }
        
        $roles = $usuario['roles'] ? explode(',', $usuario['roles']) : ['Usuario'];
        
        session_start();
        $_SESSION['usuario_id'] = $usuario['Id_usuario'];
        $_SESSION['usuario_nombre'] = $usuario['Nombre'] . ' ' . $usuario['Apellido_paterno'];
        $_SESSION['usuario_roles'] = $roles;
        
        echo json_encode([
            'success' => true,
            'usuario' => [
                'id' => $usuario['Id_usuario'],
                'nombre' => $_SESSION['usuario_nombre'],
                'correo' => $usuario['correo'],
                'roles' => $roles
            ]
        ]);
        exit;

    } else {
        $pdo->beginTransaction();
        
        $stmtInsert = $pdo->prepare("INSERT INTO usuario (No_empleado, Nombre, Apellido_paterno, correo, contraseña, estado) VALUES (?, ?, ?, ?, 'sso_auth', 1)");
        $stmtInsert->execute([$no_empleado, $nombre_real, $apellido_real, $correo_real]);
        $nuevo_id = $pdo->lastInsertId();

        $stmtRol = $pdo->prepare("INSERT INTO usuariorol (Id_usuario, Id_rol) VALUES (?, 3)");
        $stmtRol->execute([$nuevo_id]);
        
        $pdo->commit();

        session_start();
        $_SESSION['usuario_id'] = $nuevo_id;
        $_SESSION['usuario_nombre'] = $nombre_real . ' ' . $apellido_real;
        $_SESSION['usuario_roles'] = ['Usuario'];

        echo json_encode([
            'success' => true,
            'usuario' => [
                'id' => $nuevo_id,
                'nombre' => $_SESSION['usuario_nombre'],
                'correo' => $correo_real,
                'roles' => ['Usuario']
            ]
        ]);
        exit;
    }

} catch (Exception $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    echo json_encode(['success' => false, 'message' => 'Error en el servidor: ' . $e->getMessage()]);
    exit;
}
?>