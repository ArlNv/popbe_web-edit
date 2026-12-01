@extends('layouts.admin')
@section('page-title', 'Katalog Kerawang')
@section('content')
<div class="container-fluid">
    @if(session('success'))<div class="alert alert-success">{{ session('success') }}</div>@endif
    <div class="d-flex justify-content-between align-items-center mb-3"><p class="text-secondary mb-0">Kelola karya yang tampil pada katalog publik.</p><a class="btn btn-primary" href="{{ route('admin.kerawang.products.create') }}"><i class="fas fa-plus me-1"></i>Tambah Produk</a></div>
    <div class="card border-0 shadow-sm"><div class="table-responsive"><table class="table align-middle mb-0"><thead><tr><th>Produk</th><th>Kategori</th><th>Status</th><th class="text-end">Aksi</th></tr></thead><tbody>
    @forelse($products as $product)<tr><td><div class="d-flex align-items-center gap-3">@if($product->image_path)<img src="{{ asset('storage/'.$product->image_path) }}" alt="" style="width:56px;height:56px;object-fit:cover;border-radius:8px">@elseif($product->image_url)<img src="{{ $product->image_url }}" alt="" style="width:56px;height:56px;object-fit:cover;border-radius:8px">@endif<div><strong>{{ $product->name }}</strong><div class="small text-secondary">{{ \Illuminate\Support\Str::limit($product->description, 80) }}</div></div></div></td><td>{{ $product->category ?: '—' }}</td><td><span class="badge {{ $product->is_active ? 'bg-success' : 'bg-secondary' }}">{{ $product->is_active ? 'Aktif' : 'Nonaktif' }}</span></td><td class="text-end"><a class="btn btn-sm btn-outline-primary" href="{{ route('admin.kerawang.products.edit', $product) }}">Edit</a> <form class="d-inline" method="POST" action="{{ route('admin.kerawang.products.destroy', $product) }}" onsubmit="return confirm('Hapus produk ini?')">@csrf @method('DELETE')<button class="btn btn-sm btn-outline-danger">Hapus</button></form></td></tr>
    @empty<tr><td colspan="4" class="text-center text-secondary py-4">Belum ada produk katalog.</td></tr>@endforelse
    </tbody></table></div><div class="card-body">{{ $products->links() }}</div></div>
</div>
@endsection
