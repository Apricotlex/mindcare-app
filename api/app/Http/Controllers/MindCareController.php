<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class MindCareController extends Controller
{
    // 1. GET PERTANYAAN (Dari tabel questions)
    public function getQuestions()
    {
        $questions = DB::table('questions')->get();
        return response()->json(["status" => "success", "data" => $questions]);
    }

    // 2. SUBMIT SKOR (Business Logic Hitung Skor)
    public function submitAssessment(Request $request)
    {
        $user_id = $request->input('user_id', 1);
        $jawaban = $request->input('jawaban', []);
        
        $total_skor = array_sum($jawaban);
        $kategori = ($total_skor >= 8) ? "Berat" : (($total_skor >= 4) ? "Sedang" : "Ringan");
        $tanggal = date("Y-m-d");

        DB::table('assessments')->insert([
            'user_id' => $user_id,
            'total_skor' => $total_skor,
            'kategori' => $kategori,
            'tanggal' => $tanggal,
            'created_at' => now(),
            'updated_at' => now(),
        ]);
        
        return response()->json([
            "status" => "success", 
            "total_skor" => $total_skor, 
            "kategori" => $kategori
        ]);
    }

    // 3. GET PSIKOLOG (Dari tabel users dengan role psikolog)
    public function getPsychologists()
    {
        $psikolog = DB::table('users')->where('role', 'psikolog')->get();
        return response()->json(["status" => "success", "data" => $psikolog]);
    }
}
