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
        Schema::create('projects', function (Blueprint $table) {
            $table->id();
            $table->foreignId('owner_id')->constrained('users')->cascadeOnDelete();
            $table->string('title', 160);
            $table->string('slug', 180)->unique();
            $table->string('tagline', 255)->nullable();
            $table->text('description');
            $table->string('hackathon_name', 150)->nullable();
            $table->string('status', 30)->default('recruiting')->index();
            $table->string('cover_image_path', 255)->nullable();
            $table->string('repo_url', 255)->nullable();
            $table->string('demo_url', 255)->nullable();
            $table->unsignedTinyInteger('max_members')->default(4);
            $table->json('looking_for_roles')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('projects');
    }
};
