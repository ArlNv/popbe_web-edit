@extends('layouts.admin')

@section('page-title', $editing ? 'Edit Profil Pengrajin' : 'Tambah Pengrajin')

@section('content')
<div class="container-fluid">
    <div class="card border-0 shadow-sm">
        <div class="card-body">
            <form method="POST" enctype="multipart/form-data"
                action="{{ $editing ? route('admin.kerawang.artisans.update', $artisan) : route('admin.kerawang.artisans.store') }}">
                @csrf
                @if ($editing)
                    @method('PUT')
                @endif

                <div class="mb-3">
                    <label class="form-label">Nama pengrajin</label>
                    <input class="form-control @error('name') is-invalid @enderror" name="name"
                        value="{{ old('name', $artisan->name) }}" required>
                    @error('name')
                        <div class="invalid-feedback">{{ $message }}</div>
                    @enderror
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Lokasi</label>
                        <input class="form-control" name="location" value="{{ old('location', $artisan->location) }}">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Nomor telepon/WhatsApp</label>
                        <input class="form-control" name="phone" value="{{ old('phone', $artisan->phone) }}">
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" class="form-control @error('email') is-invalid @enderror" name="email"
                        value="{{ old('email', $artisan->email) }}">
                    @error('email')
                        <div class="invalid-feedback">{{ $message }}</div>
                    @enderror
                </div>

                <div class="mb-3">
                    <label class="form-label">Deskripsi</label>
                    <textarea class="form-control" name="description" rows="5">{{ old('description', $artisan->description) }}</textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label">Foto (maks. 5 MB)</label>
                    <input type="file" class="form-control @error('image') is-invalid @enderror" name="image" accept="image/*">
                    @error('image')
                        <div class="invalid-feedback">{{ $message }}</div>
                    @enderror
                    @if ($artisan->image_path)
                        <div class="form-text">Unggah foto baru jika ingin mengganti foto saat ini.</div>
                    @endif
                </div>

                @php
                    $activeValue = (string) old('is_active', $editing ? (int) $artisan->is_active : 1);
                @endphp
                <div class="mb-4">
                    <label class="form-label">Status</label>
                    <select class="form-select" name="is_active">
                        <option value="1" @if ($activeValue === '1') selected @endif>Aktif, tampil di direktori</option>
                        <option value="0" @if ($activeValue === '0') selected @endif>Nonaktif, sembunyikan</option>
                    </select>
                </div>

                <button class="btn btn-primary">Simpan</button>
                <a class="btn btn-outline-secondary" href="{{ route('admin.kerawang.artisans.index') }}">Batal</a>
            </form>
        </div>
    </div>
</div>
@endsection
