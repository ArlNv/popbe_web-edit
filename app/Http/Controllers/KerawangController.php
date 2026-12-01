<?php

namespace App\Http\Controllers;

use App\Models\KerawangArtisan;
use App\Models\KerawangProduct;

class KerawangController extends Controller
{
    public function index()
    {
        $products = KerawangProduct::where('is_active', true)->latest()->get();
        $artisans = KerawangArtisan::where('is_active', true)->orderBy('name')->get();

        return view('kerawang.index', compact('products', 'artisans'));
    }

    public function show(KerawangProduct $product)
    {
        abort_unless($product->is_active, 404);

        return view('kerawang.show', compact('product'));
    }

    public function artisan(KerawangArtisan $artisan)
    {
        abort_unless($artisan->is_active, 404);

        $artisan->load(['products' => fn ($query) => $query->where('is_active', true)->latest()]);

        return view('kerawang.artisan', compact('artisan'));
    }
}
