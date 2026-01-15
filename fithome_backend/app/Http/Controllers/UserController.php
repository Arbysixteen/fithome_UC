<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class UserController extends Controller
{
    public function getProfile(Request $request)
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

        return response()->json([
            'success' => true,
            'data' => $user
        ], 200);
    }

    public function updateProfile(Request $request)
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

        $validator = Validator::make($request->all(), [
            'name' => 'sometimes|string|max:255',
            'height' => 'sometimes|integer|min:50|max:300',
            'weight' => 'sometimes|integer|min:20|max:300',
            'age' => 'sometimes|integer|min:10|max:120',
            'gender' => 'sometimes|in:male,female',
            'goal' => 'sometimes|in:lose_weight,build_muscle,stay_fit,improve_endurance',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'errors' => $validator->errors()
            ], 422);
        }

        $user->update($request->only([
            'name', 'height', 'weight', 'age', 'gender', 'goal'
        ]));

        return response()->json([
            'success' => true,
            'message' => 'Profile updated successfully',
            'data' => $user->fresh()
        ], 200);
    }
}
