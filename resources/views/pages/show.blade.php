@extends('layouts.app')

@section('content')
<div class="container mt-5">
    <div class="card">
        <div class="card-header">
            <h1>{{ $page->title }}</h1>
            <small class="text-muted">Type: {{ ucfirst($page->type) }}</small>
        </div>
        <div class="card-body">
            <p>{!! nl2br(e($page->content)) !!}</p>
        </div>
    </div>
</div>
@endsection
