<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

require_once 'config.php';
session_start();

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'GET') {
    // Fetch questions
    if (isset($_GET['action']) && $_GET['action'] === 'questions') {
        $subject = isset($_GET['subject']) ? $_GET['subject'] : 'General';
        $stmt = $pdo->prepare("SELECT id, question_text, option_a, option_b, option_c, option_d FROM questions WHERE subject = ? ORDER BY RAND() LIMIT 10");
        $stmt->execute([$subject]);
        $questions = $stmt->fetchAll();
        echo json_encode(['success' => true, 'questions' => $questions]);
    }
    else if(isset($_GET['action']) && $_GET['action'] === 'check_answer') {
        $question_id = $_GET['id'];
        $stmt = $pdo->prepare("SELECT correct_option FROM questions WHERE id = ?");
        $stmt->execute([$question_id]);
        $result = $stmt->fetch();
        echo json_encode(['success' => true, 'correct_option' => $result['correct_option']]);
    }
} elseif ($method === 'POST') {
    $data = json_decode(file_get_contents("php://input"), true);
    
    // Save score
    if (isset($data['action']) && $data['action'] === 'save_score') {
        $user_id = $data['user_id'];
        $score = $data['score'];
        $total_questions = $data['total_questions'];
        
        $stmt = $pdo->prepare("INSERT INTO scores (user_id, score, total_questions) VALUES (?, ?, ?)");
        if ($stmt->execute([$user_id, $score, $total_questions])) {
            echo json_encode(['success' => true, 'message' => 'Score saved successfully!']);
        } else {
            echo json_encode(['success' => false, 'message' => 'Failed to save score.']);
        }
    }
}
?>
