<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Ufcd extends Model
{
    use HasFactory;

    protected $table = 'ufcds';

    protected $fillable = [
        'nome',
        'area_id'
    ];
}
