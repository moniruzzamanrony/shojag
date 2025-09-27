@extends('layouts.app')
@section('content')

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-12">
            <div class="main-content">
                <div class="p-4 bg-light">
                    <div class="row g-4">
                        <!-- Summary Cards -->
                        @php
                        $totalUser = DB::table('users')->count();
                        $premiumUser = DB::table('users')->where('premium_expire_at', '>=', now())->count();
                        $total_alert = DB::table('alerts')->count();
                        $active_alert = DB::table('alerts')->where('status',1)->count();
                        $closed_alert = DB::table('alerts')->where('status',3)->count();
                        $total_incident = DB::table('incidents')->count();
                        @endphp

                        @foreach([
                        ['Total Users', $totalUser, 'fas fa-users', 'primary', route('users')],
                        ['Premium Users', $premiumUser, 'fas fa-crown', 'warning',route('users')],
                        ['Total Alerts', $total_alert, 'fas fa-bell', 'danger', route('alert')],
                        ['Active Alerts', $active_alert, 'fas fa-check-circle', 'success',route('alert')],
                        ['Closed Alerts', $closed_alert, 'fas fa-times-circle', 'secondary',route('alert')],
                        ['Total Incidents', $total_incident, 'fas fa-exclamation-triangle', 'info', route('incident.index')],
                        ] as $data)
                        <div class="col-12 col-md-6 col-lg-4">
                            <a href="{{ $data[4] }}" class="text-decoration-none">
                                <div class="card shadow-lg border-0 hover-shadow">
                                    <div class="card-body d-flex align-items-center">
                                        <div class="icon-container bg-{{ $data[3] }} text-white rounded-circle d-flex align-items-center justify-content-center me-3" style="width: 50px; height: 50px;">
                                            <i class="{{ $data[2] }} fa-lg"></i>
                                        </div>
                                        <div>
                                            <h2 class="card-title fw-bold mb-1 text-dark">{{ $data[1] }}</h2>
                                            <p class="card-text text-muted">{{ $data[0] }}</p>
                                        </div>
                                    </div>
                                </div>
                            </a>
                        </div>
                        @endforeach
                    </div>

                    <!-- Charts Section -->
                    <div class="row g-4 mt-4">
                        <div class="col-md-6">
                            <div class="card shadow-lg border-0">
                                <div class="card-body">
                                    <h5 class="card-title text-center">Orders Overview</h5>
                                    <canvas id="ordersChart"></canvas>
                                    <div class="position-relative mt-3">
                                        <select id="timeRange" name="timeRange" class="form-select">
                                            <option value="weekly">Weekly</option>
                                            <option value="monthly">Monthly</option>
                                            <option value="yearly">Yearly</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="card shadow-lg border-0 h-100">
                                <div class="card-body">
                                    <h5 class="card-title text-center">Summary Overview</h5>
                                    <canvas id="summaryChart"></canvas>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection