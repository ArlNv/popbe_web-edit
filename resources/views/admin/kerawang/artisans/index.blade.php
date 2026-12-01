@extends('layouts.admin')
@section('page-title', 'Direktori Pengrajin')
@section('content')
<div class="container-fluid">
    @if(session('success'))<div class="alert alert-success">{{ session('success') }}</div>@endif
    <div class="d-flex justify-content-between align-items-center mb-3"><p class="text-secondary mb-0">Kelola profil dan informasi kontak pengrajin.</p><a class="btn btn-primary" href="{{ route('admin.kerawang.artisans.create') }}"><i class="fas fa-plus me-1"></i>Tambah Pengrajin</a></div>
    <div class="card border-0 shadow-sm"><div class="table-responsive"><table class="table align-middle mb-0"><thead><tr><th>Pengrajin</th><th>Lokasi</th><th>Kontak</th><th>Status</th><th class="text-end">Aksi</th></tr></thead><tbody>
    @forelse($artisans as $artisan)<tr><td><div class="d-flex align-items-center gap-3">@if($artisan->image_path)<img src="{{ asset('storage/'.$artisan->image_path) }}" alt="" style="width:56px;height:56px;object-fit:cover;border-radius:50%">@endif<div><strong>{{ $artisan->name }}</strong><div class="small text-secondary">{{ \Illuminate\Support\Str::limit($artisan->description, 70) }}</div></div></div></td><td>{{ $artisan->location ?: '—' }}</td><td>{{ $artisan->phone ?: $artisan->email ?: '—' }}</td><td><span class="badge {{ $artisan->is_active ? 'bg-success' : 'bg-secondary' }}">{{ $artisan->is_active ? 'Aktif' : 'Nonaktif' }}</span></td><td class="text-end"><a class="btn btn-sm btn-outline-primary" href="{{ route('admin.kerawang.artisans.edit', $artisan) }}">Edit</a> <form class="d-inline" method="POST" action="{{ route('admin.kerawang.artisans.destroy', $artisan) }}" onsubmit="return confirm('Hapus profil pengrajin ini?')">@csrf @method('DELETE')<button class="btn btn-sm btn-outline-danger">Hapus</button></form></td></tr>
    @empty<tr><td colspan="5" class="text-center text-secondary py-4">Belum ada profil pengrajin.</td></tr>@endforelse
    </tbody></table></div><div class="card-body">{{ $artisans->links() }}</div></div>
</div>
@endsection
