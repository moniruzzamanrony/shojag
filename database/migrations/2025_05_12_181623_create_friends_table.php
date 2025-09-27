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
        Schema::create('friends', function (Blueprint $table) {
            $table->id();
            $table->integer('status');
            $table->integer('sender_id');
            $table->integer('receiver_id');
            $table->double('sender_latitude')->nullable();
            $table->double('sender_longitude')->nullable();
            $table->double('receiver_latitude')->nullable();
            $table->double('receiver_longitude')->nullable();
            $table->enum('sender_share_status', ['off', 'limited', 'unlimited'])->default('off');
            $table->dateTime('sender_time_limit')->nullable();
            $table->enum('receiver_share_status',['off', 'limited', 'unlimited'])->default('off');
            $table->dateTime('receiver_time_limit')->nullable();
            $table->timestamps();
        });
    }
    

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('friends');
    }
};
