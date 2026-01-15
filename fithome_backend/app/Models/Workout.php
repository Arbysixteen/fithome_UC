<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Workout extends Model
{
    protected $fillable = [
        'user_id',
        'name',
        'description',
        'category',
        'duration',
        'calories',
        'difficulty',
        'date',
        'is_completed',
        'completed_at',
    ];

    protected function casts(): array
    {
        return [
            'date' => 'date',
            'is_completed' => 'boolean',
            'completed_at' => 'datetime',
            'duration' => 'integer',
            'calories' => 'integer',
        ];
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function exercises()
    {
        return $this->hasMany(Exercise::class)->orderBy('order');
    }

    public function history()
    {
        return $this->hasMany(WorkoutHistory::class);
    }
}
