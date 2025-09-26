<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class UfcdUser extends Model
{
    use HasFactory;

    protected $table = 'ufcds_users';

    protected $fillable = [
        'user_id',
        'ufcd_id'
    ];
}
