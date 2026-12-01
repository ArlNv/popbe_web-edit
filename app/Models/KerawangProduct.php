<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class KerawangProduct extends Model
{
    protected $fillable = ['name', 'category', 'description', 'image_path', 'image_url', 'image_credit', 'image_credit_url', 'is_active'];

    protected function casts(): array
    {
        return ['is_active' => 'boolean'];
    }

    public function artisans()
    {
        return $this->belongsToMany(KerawangArtisan::class, 'artisan_product', 'product_id', 'artisan_id')
            ->withTimestamps();
    }
}
