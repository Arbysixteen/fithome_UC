<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Workout;
use App\Models\Exercise;
use App\Models\WorkoutHistory;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class WorkoutController extends Controller
{
    public function getTodayWorkout(Request $request)
    {
        $uid = $request->header('X-User-UID');
        
        if (!$uid) {
            return response()->json([
                'success' => false,
                'message' => 'User UID not provided'
            ], 401);
        }

        $user = User::where('uid', $uid)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found'
            ], 404);
        }

        $today = Carbon::today();
        $workout = Workout::where('user_id', $user->id)
            ->where('date', $today)
            ->with('exercises')
            ->first();

        if (!$workout) {
            $workout = $this->generateWorkout($user, $today);
        }

        return response()->json([
            'success' => true,
            'data' => $workout
        ], 200);
    }

    private function generateWorkout(User $user, $date)
    {
        $workoutData = $this->calculateWorkoutPlan($user);
        
        $workout = Workout::create([
            'user_id' => $user->id,
            'name' => $workoutData['name'],
            'description' => $workoutData['description'],
            'category' => $workoutData['category'],
            'duration' => $workoutData['duration'],
            'calories' => $workoutData['calories'],
            'difficulty' => $workoutData['difficulty'],
            'date' => $date,
        ]);

        foreach ($workoutData['exercises'] as $index => $exerciseData) {
            Exercise::create([
                'workout_id' => $workout->id,
                'name' => $exerciseData['name'],
                'description' => $exerciseData['description'],
                'sets' => $exerciseData['sets'],
                'reps' => $exerciseData['reps'],
                'duration' => $exerciseData['duration'] ?? null,
                'order' => $index,
            ]);
        }

        return $workout->load('exercises');
    }

    private function calculateWorkoutPlan(User $user)
    {
        $bmi = null;
        if ($user->height && $user->weight) {
            $heightInMeters = $user->height / 100;
            $bmi = $user->weight / ($heightInMeters * $heightInMeters);
        }

        $difficulty = 'medium';
        if ($bmi) {
            if ($bmi < 18.5) $difficulty = 'easy';
            elseif ($bmi > 30) $difficulty = 'easy';
            elseif ($bmi >= 25) $difficulty = 'medium';
            else $difficulty = 'medium';
        }

        $goal = $user->goal ?? 'stay_fit';
        
        $workoutTemplates = $this->getWorkoutTemplates($goal, $difficulty);
        $template = $workoutTemplates[array_rand($workoutTemplates)];

        return $template;
    }

    private function getWorkoutTemplates($goal, $difficulty)
    {
        $templates = [];

        if ($goal === 'lose_weight') {
            $templates[] = [
                'name' => 'Fat Burning HIIT',
                'description' => 'High intensity interval training to burn maximum calories',
                'category' => 'Cardio',
                'duration' => 30,
                'calories' => 350,
                'difficulty' => $difficulty,
                'exercises' => [
                    ['name' => 'Jumping Jacks', 'description' => 'Full body cardio exercise', 'sets' => 3, 'reps' => 20, 'duration' => 30],
                    ['name' => 'Burpees', 'description' => 'Full body explosive movement', 'sets' => 3, 'reps' => 15, 'duration' => null],
                    ['name' => 'Mountain Climbers', 'description' => 'Core and cardio exercise', 'sets' => 3, 'reps' => 20, 'duration' => 30],
                    ['name' => 'High Knees', 'description' => 'Cardio exercise', 'sets' => 3, 'reps' => 30, 'duration' => 30],
                    ['name' => 'Jump Squats', 'description' => 'Explosive leg exercise', 'sets' => 3, 'reps' => 12, 'duration' => null],
                ],
            ];
        } elseif ($goal === 'build_muscle') {
            $templates[] = [
                'name' => 'Strength Building',
                'description' => 'Build muscle mass with resistance exercises',
                'category' => 'Strength',
                'duration' => 45,
                'calories' => 300,
                'difficulty' => $difficulty,
                'exercises' => [
                    ['name' => 'Push-ups', 'description' => 'Upper body strength', 'sets' => 4, 'reps' => 15, 'duration' => null],
                    ['name' => 'Squats', 'description' => 'Lower body strength', 'sets' => 4, 'reps' => 20, 'duration' => null],
                    ['name' => 'Plank', 'description' => 'Core stability', 'sets' => 3, 'reps' => 1, 'duration' => 60],
                    ['name' => 'Lunges', 'description' => 'Leg strength', 'sets' => 3, 'reps' => 12, 'duration' => null],
                    ['name' => 'Tricep Dips', 'description' => 'Arm strength', 'sets' => 3, 'reps' => 15, 'duration' => null],
                ],
            ];
        } elseif ($goal === 'improve_endurance') {
            $templates[] = [
                'name' => 'Endurance Builder',
                'description' => 'Improve cardiovascular endurance',
                'category' => 'Cardio',
                'duration' => 40,
                'calories' => 320,
                'difficulty' => $difficulty,
                'exercises' => [
                    ['name' => 'Running in Place', 'description' => 'Cardio warm-up', 'sets' => 1, 'reps' => 1, 'duration' => 300],
                    ['name' => 'Jump Rope', 'description' => 'Cardio exercise', 'sets' => 4, 'reps' => 50, 'duration' => 60],
                    ['name' => 'Boxing Jabs', 'description' => 'Upper body cardio', 'sets' => 3, 'reps' => 30, 'duration' => 45],
                    ['name' => 'Butt Kicks', 'description' => 'Leg cardio', 'sets' => 3, 'reps' => 30, 'duration' => 30],
                ],
            ];
        } else {
            $templates[] = [
                'name' => 'Full Body Workout',
                'description' => 'Balanced workout for overall fitness',
                'category' => 'Mixed',
                'duration' => 35,
                'calories' => 280,
                'difficulty' => $difficulty,
                'exercises' => [
                    ['name' => 'Jumping Jacks', 'description' => 'Warm-up exercise', 'sets' => 2, 'reps' => 20, 'duration' => 30],
                    ['name' => 'Push-ups', 'description' => 'Upper body', 'sets' => 3, 'reps' => 12, 'duration' => null],
                    ['name' => 'Squats', 'description' => 'Lower body', 'sets' => 3, 'reps' => 15, 'duration' => null],
                    ['name' => 'Plank', 'description' => 'Core', 'sets' => 3, 'reps' => 1, 'duration' => 45],
                    ['name' => 'Lunges', 'description' => 'Legs', 'sets' => 3, 'reps' => 10, 'duration' => null],
                ],
            ];
        }

        return $templates;
    }

    public function completeWorkout(Request $request)
    {
        $uid = $request->header('X-User-UID');
        
        if (!$uid) {
            return response()->json([
                'success' => false,
                'message' => 'User UID not provided'
            ], 401);
        }

        $user = User::where('uid', $uid)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found'
            ], 404);
        }

        $workoutId = $request->input('workout_id');
        $workout = Workout::where('id', $workoutId)
            ->where('user_id', $user->id)
            ->first();

        if (!$workout) {
            return response()->json([
                'success' => false,
                'message' => 'Workout not found'
            ], 404);
        }

        $workout->update([
            'is_completed' => true,
            'completed_at' => now(),
        ]);

        WorkoutHistory::create([
            'user_id' => $user->id,
            'workout_id' => $workout->id,
            'completed_at' => now(),
            'calories_burned' => $workout->calories,
            'duration_minutes' => $workout->duration,
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Workout completed successfully',
            'data' => $workout->fresh()
        ], 200);
    }

    public function getHistory(Request $request)
    {
        $uid = $request->header('X-User-UID');
        
        if (!$uid) {
            return response()->json([
                'success' => false,
                'message' => 'User UID not provided'
            ], 401);
        }

        $user = User::where('uid', $uid)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found'
            ], 404);
        }

        $workouts = Workout::where('user_id', $user->id)
            ->orderBy('date', 'desc')
            ->with('exercises')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $workouts
        ], 200);
    }

    public function getWeeklyProgress(Request $request)
    {
        $uid = $request->header('X-User-UID');
        
        if (!$uid) {
            return response()->json([
                'success' => false,
                'message' => 'User UID not provided'
            ], 401);
        }

        $user = User::where('uid', $uid)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found'
            ], 404);
        }

        $weekStart = Carbon::now()->startOfWeek();
        $weekEnd = Carbon::now()->endOfWeek();

        $history = WorkoutHistory::where('user_id', $user->id)
            ->whereBetween('completed_at', [$weekStart, $weekEnd])
            ->get();

        $totalWorkouts = $history->count();
        $totalCalories = $history->sum('calories_burned');
        $totalMinutes = $history->sum('duration_minutes');

        $dailyData = [];
        for ($i = 0; $i < 7; $i++) {
            $day = $weekStart->copy()->addDays($i);
            $workoutsCount = $history->filter(function($item) use ($day) {
                return $item->completed_at->isSameDay($day);
            })->count();
            
            $dailyData[] = [
                'day' => $day->format('Y-m-d'),
                'workouts' => $workoutsCount,
            ];
        }

        $streak = $this->calculateStreak($user);

        return response()->json([
            'success' => true,
            'data' => [
                'total_workouts' => $totalWorkouts,
                'total_calories' => $totalCalories,
                'total_minutes' => $totalMinutes,
                'streak' => $streak,
                'daily_data' => $dailyData,
            ]
        ], 200);
    }

    public function getMonthlyProgress(Request $request)
    {
        $uid = $request->header('X-User-UID');
        
        if (!$uid) {
            return response()->json([
                'success' => false,
                'message' => 'User UID not provided'
            ], 401);
        }

        $user = User::where('uid', $uid)->first();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found'
            ], 404);
        }

        $monthStart = Carbon::now()->startOfMonth();
        $monthEnd = Carbon::now()->endOfMonth();

        $history = WorkoutHistory::where('user_id', $user->id)
            ->whereBetween('completed_at', [$monthStart, $monthEnd])
            ->get();

        $totalWorkouts = $history->count();
        $totalCalories = $history->sum('calories_burned');
        $totalMinutes = $history->sum('duration_minutes');

        return response()->json([
            'success' => true,
            'data' => [
                'total_workouts' => $totalWorkouts,
                'total_calories' => $totalCalories,
                'total_minutes' => $totalMinutes,
            ]
        ], 200);
    }

    private function calculateStreak(User $user)
    {
        $streak = 0;
        $currentDate = Carbon::today();

        while (true) {
            $hasWorkout = WorkoutHistory::where('user_id', $user->id)
                ->whereDate('completed_at', $currentDate)
                ->exists();

            if ($hasWorkout) {
                $streak++;
                $currentDate->subDay();
            } else {
                break;
            }
        }

        return $streak;
    }
}
