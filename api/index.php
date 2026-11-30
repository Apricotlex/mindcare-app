<?php
// Setup header biar Flutter bisa akses API
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: POST, GET");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

// Koneksi ke Database (Default XAMPP: user 'root', password kosong)
$host = "localhost";
$user = "root";
$pass = "";
$db   = "db_mindcare";

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die(json_encode(["status" => "error", "message" => "Koneksi gagal: " . $conn->connect_error]));
}

// Ambil data JSON dari Flutter
$data = json_decode(file_get_contents("php://input"), true);
$action = isset($_GET['action']) ? $_GET['action'] : '';

// FITUR 1: Ambil Pertanyaan
if ($action == 'get_questions') {
    $sql = "SELECT * FROM questions";
    $result = $conn->query($sql);
    $questions = [];
    while ($row = $result->fetch_assoc()) {
        $questions[] = $row;
    }
    echo json_encode(["status" => "success", "data" => $questions]);
}

// FITUR 2: Hitung Skor Skrining (CORE BUSINESS LOGIC)
else if ($action == 'submit_assessment') {
    $user_id = $data['user_id'];
    $jawaban = $data['jawaban']; // Array nilai jawaban, misal [2, 3, 1]
    
    $total_skor = array_sum($jawaban);
    $kategori = "Ringan";

    if ($total_skor >= 8) {
        $kategori = "Berat";
    } else if ($total_skor >= 4) {
        $kategori = "Sedang";
    }

    // Simpan ke database
    $tanggal = date("Y-m-d");
    $stmt = $conn->prepare("INSERT INTO assessments (user_id, total_skor, kategori, tanggal) VALUES (?, ?, ?, ?)");
    $stmt->bind_param("iiss", $user_id, $total_skor, $kategori, $tanggal);
    
    if ($stmt->execute()) {
        echo json_encode([
            "status" => "success", 
            "total_skor" => $total_skor, 
            "kategori" => $kategori,
            "message" => "Hasil skrining berhasil disimpan!"
        ]);
    } else {
        echo json_encode(["status" => "error", "message" => "Gagal menyimpan data"]);
    }
}

// Kalau action-nya ngawur
else {
    echo json_encode(["status" => "error", "message" => "Action tidak dikenal"]);
}

$conn->close();
?>