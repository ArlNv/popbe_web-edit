@extends('layouts.app')

@section('content')
<style>
    .kg-detail{color:#0f172a;background:#f5f7fb}.kg-detail .kg-photo{width:100%;max-height:560px;object-fit:cover;border-radius:22px;background:#eef2ff}.kg-detail .kg-copy{white-space:pre-line;color:#64748b;line-height:1.9;font-size:1.05rem}
</style>
<div class="container py-4 kg-detail">
    <div class="row g-5 align-items-center">
        <div class="col-lg-6">
            @if($product->image_path)<img class="kg-photo" src="{{ asset('storage/'.$product->image_path) }}" alt="{{ $product->name }}">@elseif($product->image_url)<img class="kg-photo" src="{{ $product->image_url }}" alt="{{ $product->name }}">@else<div class="kg-photo d-grid place-items-center" style="height:420px;display:grid;place-items:center;background:linear-gradient(135deg,#1e3a8a,#0ea5e9);color:#dbeafe;font-size:5rem"><i class="fas fa-shirt"></i></div>@endif
        </div>
        <div class="col-lg-6">
            <span class="badge rounded-pill px-3 py-2" style="background:#eef2ff;color:#1d4ed8">{{ $product->category ?: 'Kerajinan Kerawang Gayo' }}</span>
            <h1 class="display-5 fw-bold mt-3" style="font-family:Georgia,serif;color:#0f172a">{{ $product->name }}</h1>
            <p class="kg-copy mt-4">{{ $product->description }}</p>
            <a href="{{ route('kerawang.index') }}#pengrajin" class="btn text-white rounded-pill px-4" style="background:linear-gradient(135deg,#2563eb,#0ea5e9)">Hubungi pengrajin</a>
        </div>
    </div>
</div>
@endsection
