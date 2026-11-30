<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\MindCareController;

Route::get('/questions', [MindCareController::class, 'getQuestions']);
Route::post('/assessments', [MindCareController::class, 'submitAssessment']);
Route::get('/psychologists', [MindCareController::class, 'getPsychologists']);
