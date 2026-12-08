<?php
header('Content-Type: application/json');
require_once '../config/database.php';
session_start();
if (!isset($_SESSION['usuario_id'])) { echo json_encode(['success'=>false,'message'=>'No autorizado']); exit; }

$data = json_decode(file_get_contents("php://input"), true);

if (empty($data['no_empleado']) || empty($data['nombre']) || empty($data['apellido_paterno']) || empty($data['correo']) || empty($data['password']) || empty($data['id_rol'])) {
    echo json_encode(['success'=>false, 'message'=>'Faltan campos obligatorios']); exit;
}

try {
    $stmt = $pdo->prepare("SELECT Id_usuario FROM usuario WHERE No_empleado = ? OR correo = ?");
    $stmt->execute([$data['no_empleado'], $data['correo']]);
    if ($stmt->fetch()) {
        echo json_encode(['success'=>false, 'message'=>'El número de empleado o correo ya existe']); exit;
    }

    $pdo->beginTransaction();

    $stmt = $pdo->prepare("INSERT INTO usuario (No_empleado, Nombre, Apellido_paterno, Apellido_materno, correo, contraseña, Puesto, estado) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
    $stmt->execute([
        $data['no_empleado'],
        $data['nombre'],
        $data['apellido_paterno'],
        $data['apellido_materno'] ?? '',
        $data['correo'],
        $data['password'],
        $data['puesto'] ?? '',
        $data['estado'] ?? 1
    ]);
    $id_usuario = $pdo->lastInsertId();

    $stmtRol = $pdo->prepare("INSERT INTO usuariorol (Id_usuario, Id_rol) VALUES (?, ?)");
    $stmtRol->execute([$id_usuario, $data['id_rol']]);

    $pdo->commit();
    echo json_encode(['success'=>true, 'id' => $id_usuario]);
} catch (Exception $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    echo json_encode(['success'=>false, 'message'=>$e->getMessage()]);
}
?>