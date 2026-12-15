<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class MindCareController extends Controller
{
    // 1. GET PERTANYAAN
    public function getQuestions(Request $request)
    {
        $kategori = $request->query('kategori');
        $query = DB::table('questions');
        if ($kategori && $kategori != 'Semua') {
            $query->where('kategori', $kategori);
        }
        $questions = $query->get();
        return response()->json(["status" => "success", "data" => $questions]);
    }

    // 2. SUBMIT SKOR
    public function submitAssessment(Request $request)
    {
        $user_id = $request->input('user_id', 1);
        $jawaban = $request->input('jawaban', []);
        $total_skor = array_sum($jawaban);
        // Rentang 10 - 50 (10 soal x 1-5)
        if ($total_skor >= 38) {
            $kategori = "Berat";
        } elseif ($total_skor >= 25) {
            $kategori = "Sedang";
        } else {
            $kategori = "Ringan";
        }
        $tanggal = date("Y-m-d");

        DB::table('assessments')->insert([
            'user_id' => $user_id,
            'total_skor' => $total_skor,
            'kategori' => $kategori,
            'tanggal' => $tanggal,
        ]);
        return response()->json(["status" => "success", "total_skor" => $total_skor, "kategori" => $kategori]);
    }

    // 3. GET PSIKOLOG
    public function getPsychologists()
    {
        $psikolog = DB::table('users')->where('role', 'psikolog')
            ->select('id', 'nama', 'foto_url', 'spesialisasi', 'pengalaman_tahun', 'rating', 'harga', 'deskripsi_singkat')->get();
        return response()->json(["status" => "success", "data" => $psikolog]);
    }

    // 4. LOGIN
    public function login(Request $request)
    {
        $email = $request->input('email');
        $password = $request->input('password');
        $user = DB::table('users')->where('email', $email)->first();
        if ($user && $user->password == $password) {
            return response()->json(["status" => "success", "message" => "Login Berhasil", "user" => ["id" => $user->id, "nama" => $user->nama, "role" => $user->role]]);
        }
        return response()->json(["status" => "error", "message" => "Email atau Password salah"], 401);
    }

    // 5. REGISTER
    public function register(Request $request)
    {
        $nama = $request->input('nama');
        $email = $request->input('email');
        $password = $request->input('password');
        $cek = DB::table('users')->where('email', $email)->first();
        if ($cek) { return response()->json(["status" => "error", "message" => "Email sudah terdaftar"], 400); }
        DB::table('users')->insert(['nama' => $nama, 'email' => $email, 'password' => $password, 'role' => 'mahasiswa', 'created_at' => now()]);
        return response()->json(["status" => "success", "message" => "Registrasi Berhasil, silakan login"]);
    }

    // 6. BOOKING
    public function bookPsychologist(Request $request)
    {
        $user_id = $request->input('user_id', 1);
        $psychologist_id = $request->input('psychologist_id');
        $psychologist = DB::table('users')->where('id', $psychologist_id)->where('role', 'psikolog')->first();
        if (!$psychologist) { return response()->json(["status" => "error", "message" => "Psikolog tidak ditemukan"], 404); }
        DB::table('bookings')->insert(['user_id' => $user_id, 'schedule_id' => 1, 'status' => 'Pending', 'created_at' => now(), 'updated_at' => now()]);
        return response()->json(["status" => "success", "message" => "Berhasil melakukan booking dengan " . $psychologist->nama]);
    }

    // 7. AMBIL PESAN CHAT
    public function getMessages(Request $request)
    {
        $user_id = $request->query('user_id', 1);
        $psikolog_id = $request->query('psikolog_id', 2);
        $messages = DB::table('messages')
            ->where(function($query) use ($user_id, $psikolog_id) {
                $query->where('sender_id', $user_id)->where('receiver_id', $psikolog_id);
            })
            ->orWhere(function($query) use ($user_id, $psikolog_id) {
                $query->where('sender_id', $psikolog_id)->where('receiver_id', $user_id);
            })
            ->orderBy('created_at', 'asc')->get();
        return response()->json(["status" => "success", "data" => $messages]);
    }

    // 8. KIRIM PESAN CHAT
    public function sendMessage(Request $request)
    {
        $sender_id = $request->input('sender_id', 1);
        $receiver_id = $request->input('receiver_id', 2);
        $message = $request->input('message');
        DB::table('messages')->insert(['sender_id' => $sender_id, 'receiver_id' => $receiver_id, 'message' => $message, 'created_at' => now()]);
        return response()->json(["status" => "success", "message" => "Pesan terkirim"]);
    }

    // 9. GET RIWAYAT SKRINING
    public function getHistory(Request $request)
    {
        $user_id = $request->query('user_id', 1);
        $history = DB::table('assessments')->where('user_id', $user_id)->orderBy('tanggal', 'desc')->get();
        return response()->json(["status" => "success", "data" => $history]);
    }

    // 10. GET PROFILE
    public function getProfile(Request $request)
    {
        $user_id = $request->query('user_id', 1);
        $user = DB::table('users')->where('id', $user_id)->first();
        if (!$user) { return response()->json(["status" => "error", "message" => "User tidak ditemukan"], 404); }
        return response()->json(["status" => "success", "data" => $user]);
    }

    // 11. UPDATE PROFILE
    public function updateProfile(Request $request)
    {
        $user_id = $request->input('user_id', 1);
        DB::table('users')->where('id', $user_id)->update([
            'nama' => $request->input('nama'),
            'tanggal_lahir' => $request->input('tanggal_lahir'),
            'jenis_kelamin' => $request->input('jenis_kelamin'),
            'no_telepon' => $request->input('no_telepon'),
        ]);
        return response()->json(["status" => "success", "message" => "Profil berhasil diupdate"]);
    }
}