@extends('layouts.app')
@section('content')
<div class="container">
    <h1>Alert Details</h1>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>ID</th>
                <th>User</th>
                <th>Incident</th>
                <th>Description</th>
                <th>Address</th>
                <th>Geo Address</th>
                <th>Date</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>{{ $alert->id }}</td>
                <td>{{ $alert->user->first_name }} {{ $alert->user->last_name }} </td>
                <td>{{ $alert->incident->title ?? $alert->custom_incident }}</td>
                <td>{{ $alert->description }}</td>
                <td>{{ $alert->address }}</td>
                <td>{{ $alert->geo_address }}</td>
                <td>{{ $alert->created_at->format('F j, Y, g:i a') }}</td>
            </tr>
        </tbody>
    </table>
    <a href="{{ route('alert') }}" class="btn btn-primary">Back to Alerts</a>
</div>
@endsection