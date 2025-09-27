@extends('layouts.app')

@section('content')
<section class="text-center py-6">
    <div class="container">
        <div class="row">
            <div class="col-lg-6 mx-auto">
                <img src="{{ asset('assets/img/404.svg') }}" alt="404" class="mw-100 mx-auto mb-5" height="300">
                <h1 class="fw-700">Page Not Found!</h1>
                <p class="fs-16 opacity-60">The page you are looking for has not been found on our server.</p>
                <a href="{{ url('/') }}" class="btn btn-primary mt-4">Back to Home</a>
            </div>
        </div>
    </div>
</section>
@endsection

