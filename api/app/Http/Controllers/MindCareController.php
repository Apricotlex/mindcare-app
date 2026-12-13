<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class MindCareController extends Controller
{
    // 1. GET PERTANYAAN (Bisa difilter berdasarkan kategori)
    public function getQuestions(Request $request)
    {
        $kategori = $request->query('kategori'); // Ambil kategori dari URL

        $query = DB::table('questions');
        
        // Kalau kategori dikirim dari Flutter, filter datanya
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
        $kategori = ($total_skor >= 8) ? "Berat" : (($total_skor >= 4) ? "Sedang" : "Ringan");
        $tanggal = date("Y-m-d");

        // REVISI: Hapus created_at dan updated_at karena tabelnya nggak punya kolom itu
        DB::table('assessments')->insert([
            'user_id' => $user_id,
            'total_skor' => $total_skor,
            'kategori' => $kategori,
            'tanggal' => $tanggal,
        ]);
        
        return response()->json([
            "status" => "success", 
            "total_skor" => $total_skor, 
            "kategori" => $kategori
        ]);
    }

    // 3. GET PSIKOLOG
    public function getPsychologists()
    {
        $psikolog = DB::table('users')->where('role', 'psikolog')->get();
        return response()->json(["status" => "success", "data" => $psikolog]);
    }

    // 4. FITUR LOGIN
    public function login(Request $request)
    {
        $email = $request->input('email');
        $password = $request->input('password');

        $user = DB::table('users')->where('email', $email)->first();

        // Cek apakah user ada dan password cocok
        if ($user && $user->password == $password) { 
            return response()->json([
                "status" => "success",
                "message" => "Login Berhasil",
                "user" => [
                    "id" => $user->id,
                    "nama" => $user->nama,
                    "role" => $user->role
                ]
            ]);
        }

        return response()->json(["status" => "error", "message" => "Email atau Password salah"], 401);
    }

    // 5. FITUR REGISTER
    public function register(Request $request)
    {
        $nama = $request->input('nama');
        $email = $request->input('email');
        $password = $request->input('password');

        // Cek apakah email sudah dipakai
        $cek = DB::table('users')->where('email', $email)->first();
        if ($cek) {
            return response()->json(["status" => "error", "message" => "Email sudah terdaftar"], 400);
        }

        DB::table('users')->insert([
            'nama' => $nama,
            'email' => $email,
            'password' => $password,
            'role' => 'mahasiswa',
            'created_at' => now(),
        ]);

        return response()->json(["status" => "success", "message" => "Registrasi Berhasil, silakan login"]);
    }

    // 6. FITUR BOOKING
    public function bookPsychologist(Request $request)
    {
        $user_id = $request->input('user_id', 1);
        $psychologist_id = $request->input('psychologist_id');
        
        $psychologist = DB::table('users')->where('id', $psychologist_id)->where('role', 'psikolog')->first();
        if (!$psychologist) {
            return response()->json(["status" => "error", "message" => "Psikolog tidak ditemukan"], 404);
        }

        DB::table('bookings')->insert([
            'user_id' => $user_id,
            'schedule_id' => 1, // Dummy sementara
            'status' => 'Pending',
            'created_at' => now(),
            'updated_at' => now(),
        ]);
        
        return response()->json([
            "status" => "success", 
            "message" => "Berhasil melakukan booking dengan " . $psychologist->nama
        ]);
    }
}