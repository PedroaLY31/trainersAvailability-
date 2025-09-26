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
        Schema::create('courses_ufcds', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('ufcd_id');
            $table->unsignedBigInteger('curso_id');
            $table->foreign('ufcd_id')->references('id')->on('ufcds');
            $table->foreign('curso_id')->references('id')->on('courses');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('courses_ufcds');
    }
};
