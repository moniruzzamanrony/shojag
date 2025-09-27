@extends('layouts.policeapp')

@section('content')
<div class="container mt-5">
    <!-- Dashboard Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="text-primary">Dashboard</h2>
    </div>

    <!-- Summary Cards -->
    @php
    $totalOfficers = DB::table('validations')->count();
    $activeOfficers = DB::table('users')->where('type_id', 2)->count();
    $total_alert = DB::table('alerts')->whereIn('category_ids', [2]) ->count();
    $active_alert = DB::table('alerts')->whereIn('category_ids', [2])->whereIn('status', [1, 2])->count();
    $closed_alert = DB::table('alerts')->whereIn('category_ids', [2])->where('status',3) ->count();
    $total_incident = DB::table('incidents')->count();
    @endphp

    <!-- Statistics Overview -->
    <div class="row">
        <!-- Total Officers -->
        <div class="col-md-3">
            <a href="{{ route('total.police') }}" style="text-decoration: none; color: inherit;">
                <div class="card text-white bg-secondary mb-3">
                    <div class="card-body">
                        <h5 class="card-title"><i class="bi bi-person-badge-fill"></i> Total Police Officers</h5>
                        <p class="card-text">{{ $totalOfficers }}</p>
                    </div>
                </div>
            </a>
        </div>

        <!-- Active Cases -->
        <div class="col-md-3">
            <a href="{{ route('active.police') }}" style="text-decoration: none; color: inherit;">
                <div class="card text-white bg-info mb-3">
                    <div class="card-body">
                        <h5 class="card-title"><i class="bi bi-shield-fill-check"></i>Active Police Officers</h5>
                        <p class="card-text">{{ $activeOfficers }}</p>
                    </div>
                </div>
            </a>
        </div>

        <!-- Alerts -->
        <div class="col-md-3">
            <a href="{{ route('active.alert') }}" style="text-decoration: none; color: inherit;">
                <div class="card text-white bg-danger mb-3">
                    <div class="card-body">
                        <h5 class="card-title"><i class="fas fa-bell me-2"></i>Active Alerts</h5>
                        <p class="card-text">{{ $active_alert }}</p>
                    </div>
                </div>
            </a>
        </div>

        <!-- Closed Cases -->
        <div class="col-md-3">
            <a href="{{ route('closed.alert') }}" style="text-decoration: none; color: inherit;">
                <div class="card text-white bg-success mb-3">
                    <div class="card-body">
                        <h5 class="card-title"><i class="bi bi-check2-circle"></i> Closed Alerts</h5>
                        <p class="card-text">{{ $closed_alert }}</p>
                    </div>
                </div>
            </a>
        </div>

    </div>


    <!-- Recent Activity Table -->
    <div class="card mt-4">
        <div class="card-header">
            <h4>Recent Activity</h4>
        </div>
        <div class="card-body">
            <table class="table table-striped">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Officer</th>
                        <th>Action</th>
                        <th>Case ID</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>2024-11-05</td>
                        <td>Officer Smith</td>
                        <td>Case Opened</td>
                        <td>#12345</td>
                    </tr>
                    <tr>
                        <td>2024-11-04</td>
                        <td>Officer Johnson</td>
                        <td>Case Closed</td>
                        <td>#12344</td>
                    </tr>
                    <!-- Additional rows as needed -->
                </tbody>
            </table>
        </div>
    </div>

    <!-- Alerts Section -->
    <div class="card mt-4">
        <div class="card-header">
            <h4>Active Alerts</h4>
        </div>
        <div class="card-body">
            <ul class="list-group">
                @php
                $alerts = DB::table('alerts')->where('status', 1)->take(5)->get(); 
                @endphp
                @foreach ($alerts as $alert)
                <li class="list-group-item d-flex justify-content-between align-items-center">
                   {{ $alert->description }}
                    <span class="badge bg-danger">{{ $alert->status == 1 ? 'Active' : 'Closed' }}</span>
                </li>
                @endforeach
            </ul>
        </div>
    </div>
</div>
@endsection