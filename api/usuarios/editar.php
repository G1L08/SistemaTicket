<?php
header('Content-Type: application/json');
require_once '../config/database.php';
session_start();
if (!isset($_SESSION['usuario_id'])) { echo json_encode(['success'=>false,'message'=>'No autorizado']); exit; }

$data = json_decode(file_get_contents("php://input"), true);

if (empty($data['id_usuario']) || empty($data['nombre']) || empty($data['apellido_paterno']) || empty($data['correo']) || empty($data['id_rol'])) {
    echo json_encode(['success'=>false, 'message'=>'Faltan campos obligatorios']); exit;
}

try {
    $pdo->beginTransaction();

    // Actualizamos todos los datos
    $stmt = $pdo->prepare("UPDATE usuario SET Nombre = ?, Apellido_paterno = ?, Apellido_materno = ?, correo = ?, Puesto = ?, estado = ? WHERE Id_usuario = ?");
    $stmt->execute([
        $data['nombre'],
        $data['apellido_paterno'],
        $data['apellido_materno'] ?? '',
        $data['correo'],
        $data['puesto'] ?? '',
        $data['estado'] ?? 1,
        $data['id_usuario']
    ]);

    // Actualizamos el rol (borramos el anterior e insertamos el nuevo)
    $stmtDel = $pdo->prepare("DELETE FROM usuariorol WHERE Id_usuario = ?");
    $stmtDel->execute([$data['id_usuario']]);

    $stmtIns = $pdo->prepare("INSERT INTO usuariorol (Id_usuario, Id_rol) VALUES (?, ?)");
    $stmtIns->execute([$data['id_usuario'], $data['id_rol']]);

    $pdo->commit();
    echo json_encode(['success'=>true]);
} catch (Exception $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    echo json_encode(['success'=>false, 'message'=>$e->getMessage()]);
}
?>