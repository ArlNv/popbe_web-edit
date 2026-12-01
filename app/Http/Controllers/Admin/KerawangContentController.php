<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\KerawangArtisan;
use App\Models\KerawangProduct;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class KerawangContentController extends Controller
{
    public function products()
    {
        $products = KerawangProduct::latest()->paginate(15);
        return view('admin.kerawang.products.index', compact('products'));
    }

    public function createProduct()
    {
        $artisans = KerawangArtisan::orderBy('name')->get();
        return view('admin.kerawang.products.form', ['product' => new KerawangProduct(), 'editing' => false, 'artisans' => $artisans]);
    }

    public function storeProduct(Request $request)
    {
        $data = $this->validateProduct($request);
        $data['is_active'] = (bool) ($data['is_active'] ?? false);
        if ($request->hasFile('image')) $data['image_path'] = $request->file('image')->store('kerawang/products', 'public');
        $artisanIds = $data['artisan_ids'] ?? [];
        unset($data['artisan_ids']);
        $product = KerawangProduct::create($data);
        $product->artisans()->sync($artisanIds);
        return redirect()->route('admin.kerawang.products.index')->with('success', 'Produk katalog berhasil ditambahkan.');
    }

    public function editProduct(KerawangProduct $product)
    {
        $artisans = KerawangArtisan::orderBy('name')->get();
        $product->load('artisans');
        return view('admin.kerawang.products.form', compact('product', 'artisans') + ['editing' => true]);
    }

    public function updateProduct(Request $request, KerawangProduct $product)
    {
        $data = $this->validateProduct($request);
        $data['is_active'] = (bool) ($data['is_active'] ?? false);
        if ($request->hasFile('image')) {
            if ($product->image_path) Storage::disk('public')->delete($product->image_path);
            $data['image_path'] = $request->file('image')->store('kerawang/products', 'public');
        }
        $artisanIds = $data['artisan_ids'] ?? [];
        unset($data['artisan_ids']);
        $product->update($data);
        $product->artisans()->sync($artisanIds);
        return redirect()->route('admin.kerawang.products.index')->with('success', 'Produk katalog berhasil diperbarui.');
    }

    public function destroyProduct(KerawangProduct $product)
    {
        if ($product->image_path) Storage::disk('public')->delete($product->image_path);
        $product->delete();
        return back()->with('success', 'Produk katalog berhasil dihapus.');
    }

    public function artisans()
    {
        $artisans = KerawangArtisan::orderBy('name')->paginate(15);
        return view('admin.kerawang.artisans.index', compact('artisans'));
    }

    public function createArtisan()
    {
        return view('admin.kerawang.artisans.form', ['artisan' => new KerawangArtisan(), 'editing' => false]);
    }

    public function storeArtisan(Request $request)
    {
        $data = $this->validateArtisan($request);
        $data['is_active'] = (bool) ($data['is_active'] ?? false);
        if ($request->hasFile('image')) $data['image_path'] = $request->file('image')->store('kerawang/artisans', 'public');
        KerawangArtisan::create($data);
        return redirect()->route('admin.kerawang.artisans.index')->with('success', 'Pengrajin berhasil ditambahkan.');
    }

    public function editArtisan(KerawangArtisan $artisan)
    {
        return view('admin.kerawang.artisans.form', compact('artisan') + ['editing' => true]);
    }

    public function updateArtisan(Request $request, KerawangArtisan $artisan)
    {
        $data = $this->validateArtisan($request);
        $data['is_active'] = (bool) ($data['is_active'] ?? false);
        if ($request->hasFile('image')) {
            if ($artisan->image_path) Storage::disk('public')->delete($artisan->image_path);
            $data['image_path'] = $request->file('image')->store('kerawang/artisans', 'public');
        }
        $artisan->update($data);
        return redirect()->route('admin.kerawang.artisans.index')->with('success', 'Data pengrajin berhasil diperbarui.');
    }

    public function destroyArtisan(KerawangArtisan $artisan)
    {
        if ($artisan->image_path) Storage::disk('public')->delete($artisan->image_path);
        $artisan->delete();
        return back()->with('success', 'Data pengrajin berhasil dihapus.');
    }

    private function validateProduct(Request $request): array
    {
        return $request->validate([
            'name' => ['required', 'string', 'max:255'], 'category' => ['nullable', 'string', 'max:255'],
            'description' => ['required', 'string'], 'image' => ['nullable', 'image', 'max:5120'],
            'image_credit' => ['nullable', 'string', 'max:255'],
            'is_active' => ['nullable', 'boolean'],
            'artisan_ids' => ['nullable', 'array'], 'artisan_ids.*' => ['integer', 'exists:kerawang_artisans,id'],
        ]);
    }

    private function validateArtisan(Request $request): array
    {
        return $request->validate([
            'name' => ['required', 'string', 'max:255'], 'location' => ['nullable', 'string', 'max:255'],
            'phone' => ['nullable', 'string', 'max:50'], 'email' => ['nullable', 'email', 'max:255'],
            'description' => ['nullable', 'string'], 'image' => ['nullable', 'image', 'max:5120'],
            'is_active' => ['nullable', 'boolean'],
        ]);
    }
}
