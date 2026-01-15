<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class WorkoutHistory extends Model
{
    protected $table = 'workout_history';
    
    protected $fillable = [
        'user_id',
        'workout_id',
        'completed_at',
        'calories_burned',
        'duration_minutes',
    ];

    protected function casts(): array
    {
        return [
            'completed_at' => 'datetime',
            'calories_burned' => 'integer',
            'duration_minutes' => 'integer',
        ];
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function workout()
    {
        return $this->belongsTo(Workout::class);
    }
}
