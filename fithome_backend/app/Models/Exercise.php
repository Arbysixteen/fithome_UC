<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Exercise extends Model
{
    protected $fillable = [
        'workout_id',
        'name',
        'description',
        'sets',
        'reps',
        'duration',
        'image_url',
        'order',
    ];

    protected function casts(): array
    {
        return [
            'sets' => 'integer',
            'reps' => 'integer',
            'duration' => 'integer',
            'order' => 'integer',
        ];
    }

    public function workout()
    {
        return $this->belongsTo(Workout::class);
    }
}
