<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('availabilities', function (Blueprint $table) {
            $table->id();
            $table->date('dia');
            $table->enum('periodo', ['manha', 'tarde']);
            $table->enum('status', ['branco', 'disponivel', 'indisponivel', 'reservado'])->default('branco');
            $table->unsignedBigInteger('user_id');
            $table->foreign('user_id')->references('id')->on('users');
            $table->unsignedBigInteger('ufcd_id')->nullable();
            $table->foreign('ufcd_id')->references('id')->on('ufcds');
            $table->unsignedBigInteger('course_id')->nullable();;
            $table->foreign('course_id')->references('id')->on('courses');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('availabilities');
    }
};
