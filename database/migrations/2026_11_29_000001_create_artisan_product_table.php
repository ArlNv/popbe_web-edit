<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('artisan_product', function (Blueprint $table) {
            $table->id();
            $table->foreignId('artisan_id')->constrained('kerawang_artisans')->cascadeOnDelete();
            $table->foreignId('product_id')->constrained('kerawang_products')->cascadeOnDelete();
            $table->timestamps();
            $table->unique(['artisan_id', 'product_id']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('artisan_product');
    }
};
