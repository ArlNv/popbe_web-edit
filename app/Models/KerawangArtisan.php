<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class KerawangArtisan extends Model
{
    protected $fillable = ['name', 'location', 'phone', 'email', 'description', 'image_path', 'is_active'];

    protected function casts(): array
    {
        return ['is_active' => 'boolean'];
    }
}
