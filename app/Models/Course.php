<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Course extends Model
{
    use HasFactory;

    protected $table = 'courses';

    protected $fillable = [
        'codigo',
        'nome',
        'data_inicio',
        'data_fim',
        'nr_horas',
        'localizacao',
        'area',
    ];
}
