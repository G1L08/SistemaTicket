<?php
header('Content-Type: application/json');
require_once '../config/database.php';
session_start();
if (!isset($_SESSION['usuario_id'])) { echo json_encode(['success'=>false,'message'=>'No autorizado']); exit; }

$data = json_decode(file_get_contents("php://input"), true);

if (empty($data['id_usuario'])) {
    echo json_encode(['success'=>false, 'message'=>'Falta ID']); exit;
}

try {
    if ($data['id_usuario'] == $_SESSION['usuario_id']) {
        echo json_encode(['success'=>false, 'message'=>'No puedes eliminar tu propio usuario']); exit;
    }

    $stmt = $pdo->prepare("DELETE FROM usuario WHERE Id_usuario = ?");
    $stmt->execute([$data['id_usuario']]);
    echo json_encode(['success'=>true]);
} catch (Exception $e) {
    echo json_encode(['success'=>false, 'message'=>$e->getMessage()]);
}
?>