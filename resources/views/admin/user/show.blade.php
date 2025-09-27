@extends('layouts.app')

@section('content')
<div class="container">
    <div class="card mt-4 shadow-lg border-0 rounded-4">
        <!-- Card Header -->
        <div class="card-header text-white text-center py-4 rounded-top-4" style="background-color: #2C3E50;">
            <h3 class="mb-0"><i class="bi bi-person-circle me-2"></i> User Details</h3>
        </div>

        <!-- Card Body -->
        <div class="card-body p-4">
            <div class="row">
                <!-- Profile Picture -->
                <div class="col-md-4 text-center">
                    <img src="{{ $user->profile_pic ? asset('storage/profile/' . $user->profile_pic) : asset('assets/img/default-avatar.svg') }}"
                        alt="User Avatar" class="img-fluid rounded-circle shadow-lg" width="150" height="150">
                    <h4 class="mt-3 fw-bold">{{ $user->first_name }} {{ $user->last_name }}</h4>
                    <p class="text-muted">{{ $user->type_id ? $user->type->name : 'N/A' }}</p>
                </div>

                <!-- User Details -->
                <div class="col-md-8">
                    <table class="table table-bordered">
                        <tr>
                            <th class="w-25">User ID</th>
                            <td>{{ $user->id }}</td>
                        </tr>
                        <tr>
                            <th>Email</th>
                            <td>{{ $user->email ?? 'N/A' }}</td>
                        </tr>
                        <tr>
                            <th>Phone</th>
                            <td>{{ $user->phone ?? 'N/A' }}</td>
                        </tr>
                        <tr>
                            <th>Date of Birth</th>
                            <td>{{ $user->dob ?? 'N/A' }}</td>
                        </tr>
                        <tr>
                            <th>NID</th>
                            <td>{{ $user->nid ?? 'N/A' }}</td>
                        </tr>
                        <tr>
                            <th>Address</th>
                            <td>{{ $user->address ?? 'N/A' }}</td>
                        </tr>
                        <tr>
                            <th>Premium User</th>
                            <td>
                                <span class="badge {{ $user->premium_expire_at < now() ? 'bg-success' : 'bg-secondary' }}">
                                    {{ $user->premium_expire_at < now() ? 'Yes' : 'No' }}
                                </span>
                            </td>
                        </tr>
                        <tr>
                            <th>Premium Expiry</th>
                            <td>{{ $user->premium_expire_at ?? 'N/A' }}</td>
                        </tr>
                        <tr>
                            <th>Created alert</th>
                            <td>
                            <a href="{{route('alert',['id' => $user->id])}}" class="btn btn-link">
                                {{ count($user->alert) }}</td>
                            </a>
                        </tr>

                        <tr>
                            <th>Respond alert</th>
                            <td>
                                <a href="" class="btn btn-link">
                                    {{ count($user->alertresponse) }}
                                </a>
                            </td>
                        </tr>

                        <tr>
                            <th>FnF</th>
                            <a href="" class="btn btn-link">
                            <td>{{ count($user->fnf) }}</td>
                            </a>
                        </tr>
                    </table>
                </div>
            </div>
            <div class="text-center mt-4">
                <a href="{{ route('users') }}" class="btn btn-secondary">
                    <i class="bi bi-arrow-left"></i> Back to Users
                </a>
            </div>
        </div>
    </div>
</div>
@endsection