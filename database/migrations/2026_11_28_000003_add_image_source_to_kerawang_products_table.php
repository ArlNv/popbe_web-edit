<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('kerawang_products', function (Blueprint $table) {
            $table->string('image_url', 2048)->nullable()->after('image_path');
            $table->string('image_credit')->nullable()->after('image_url');
            $table->string('image_credit_url', 2048)->nullable()->after('image_credit');
        });
    }

    public function down(): void
    {
        Schema::table('kerawang_products', function (Blueprint $table) {
            $table->dropColumn(['image_url', 'image_credit', 'image_credit_url']);
        });
    }
};
