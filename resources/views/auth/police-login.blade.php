@extends('layouts.app')
@section('content')
<div class="container d-flex justify-content-center align-items-center min-vh-100">
    <div class="col-md-5">
        <div class="card border-0 shadow-lg rounded-4" style="background-color: #ECF0F1;">

            <div class="text-center mb-5">
            <a href="{{ url('/') }}">
                <img src="{{asset('assets/img/logo.png')}}" alt="Logo" style="width: 25%; height: auto;">
            </a>
            </div>
            <!-- Card Header with Icon -->
            <div class="card-header text-white text-center py-4 rounded-top-2" style="background-color: #16626d;">
                <h4 class="mb-0">
                    <i class="bi bi-person-circle me-2"></i> {{ __('Police Admin Login') }}
                </h4>
            </div>

            <div class="card-body p-4">
                <form method="POST" action="{{ route('policeadmin.login.submit') }}">
                    @csrf
                    <input type="hidden" name="role" value="admin">

                    <!-- Email Field with Icon -->
                    <div class="mb-3">
                        <label for="email" class="form-label text-dark fw-bold">{{ __('Email Address') }}</label>
                        <div class="input-group">
                            <span class="input-group-text bg-white border-secondary"><i class="bi bi-envelope-fill text-muted"></i></span>
                            <input id="email" type="email" class="form-control border-secondary @error('email') is-invalid @enderror" name="email" value="{{ old('email') }}" required autocomplete="email" autofocus placeholder="Enter your email">
                        </div>
                        @error('email')
                            <span class="invalid-feedback d-block text-danger" role="alert">
                                <strong>{{ $message }}</strong>
                            </span>
                        @enderror
                    </div>

                    <!-- Password Field with Toggle Eye Icon -->
                    <div class="mb-3">
                        <label for="password" class="form-label text-dark fw-bold">{{ __('Password') }}</label>
                        <div class="input-group">
                            <span class="input-group-text bg-white border-secondary"><i class="bi bi-lock-fill text-muted"></i></span>
                            <input id="password" type="password" class="form-control border-secondary @error('password') is-invalid @enderror" name="password" required autocomplete="current-password" placeholder="Enter your password">
                            <!-- <span class="input-group-text bg-white border-secondary">
                                <i class="bi bi-eye-slash text-muted" id="togglePassword" style="cursor: pointer;"></i>
                            </span> -->
                        </div>
                        @error('password')
                            <span class="invalid-feedback d-block text-danger" role="alert">
                                <strong>{{ $message }}</strong>
                            </span>
                        @enderror
                    </div>

                    <!-- Remember Me Checkbox -->
                    <div class="mb-3 form-check">
                        <input type="checkbox" class="form-check-input border-secondary" id="remember" name="remember" {{ old('remember') ? 'checked' : '' }}>
                        <label class="form-check-label text-dark" for="remember">{{ __('Remember Me') }}</label>
                    </div>

                    <!-- Submit Button -->
                    <div class="d-flex justify-content-between align-items-center">
                        <button type="submit" class="btn text-white w-100 py-2 fw-bold" style="background-color: #16626d;">
                            <i class="bi bi-box-arrow-in-right"></i> {{ __('Login') }}
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
@endsection
