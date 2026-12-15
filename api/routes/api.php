<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\MindCareController;

Route::get('/questions', [MindCareController::class, 'getQuestions']);
Route::post('/assessments', [MindCareController::class, 'submitAssessment']);
Route::get('/psychologists', [MindCareController::class, 'getPsychologists']);
Route::post('/login', [MindCareController::class, 'login']);
Route::post('/register', [MindCareController::class, 'register']);
Route::post('/book', [MindCareController::class, 'bookPsychologist']);
Route::get('/messages', [MindCareController::class, 'getMessages']);
Route::post('/messages', [MindCareController::class, 'sendMessage']);
Route::get('/history', [MindCareController::class, 'getHistory']);
Route::get('/profile', [MindCareController::class, 'getProfile']);
Route::post('/profile', [MindCareController::class, 'updateProfile']);