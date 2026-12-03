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
        Schema::table('users', function (Blueprint $table) {
            $table->string('avatar_path', 255)->nullable()->after('password');
            $table->text('bio')->nullable()->after('avatar_path');
            $table->string('university', 150)->nullable()->index()->after('bio');
            $table->string('major', 150)->nullable()->after('university');
            $table->string('preferred_role', 50)->nullable()->index()->after('major');
            $table->string('experience_level', 30)->default('intermediate')->after('preferred_role');
            $table->string('github_url', 255)->nullable()->after('experience_level');
            $table->string('portfolio_url', 255)->nullable()->after('github_url');
            $table->boolean('is_available')->default(true)->index()->after('portfolio_url');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropIndex(['university']);
            $table->dropIndex(['preferred_role']);
            $table->dropIndex(['is_available']);

            $table->dropColumn([
                'avatar_path',
                'bio',
                'university',
                'major',
                'preferred_role',
                'experience_level',
                'github_url',
                'portfolio_url',
                'is_available',
            ]);
        });
    }
};
