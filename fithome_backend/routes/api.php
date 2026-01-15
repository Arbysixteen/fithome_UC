<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\WorkoutController;

Route::post('/auth/register', [AuthController::class, 'register']);
Route::post('/auth/login', [AuthController::class, 'login']);
Route::post('/auth/logout', [AuthController::class, 'logout']);

Route::get('/user/profile', [UserController::class, 'getProfile']);
Route::put('/user/profile/update', [UserController::class, 'updateProfile']);

Route::get('/workout/today', [WorkoutController::class, 'getTodayWorkout']);
Route::post('/workout/complete', [WorkoutController::class, 'completeWorkout']);
Route::get('/workout/history', [WorkoutController::class, 'getHistory']);
Route::get('/workout/progress/weekly', [WorkoutController::class, 'getWeeklyProgress']);
Route::get('/workout/progress/monthly', [WorkoutController::class, 'getMonthlyProgress']);
