@extends('layouts.app')

@section('content')
<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h1>Pages</h1>
        <a href="{{ route('pages.create') }}" class="btn btn-primary">Add New Page</a>
    </div>

    <div class="card">
        <div class="card-body">
            @if ($pages->count() > 0)
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th scope="col">#</th>
                            <th scope="col">Title</th>
                            <th scope="col">Type</th>
                            <th scope="col">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($pages as $page)
                            <tr>
                                <th scope="row">{{ $loop->iteration }}</th>
                                <td><a href="{{ route('pages.show', $page->id) }}">{{ $page->title }}</a></td>
                                <td>{{ ucfirst($page->type) }}</td>
                                <td>
                                    <a href="{{ route('pages.edit', $page->id) }}" class="btn btn-warning btn-sm">Edit</a>
                                    <form action="{{ route('pages.destroy', $page->id) }}" method="POST" style="display: inline;">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                                    </form>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            @else
                <p class="text-center">No pages found. <a href="{{ route('pages.create') }}">Create one now!</a></p>
            @endif
        </div>
    </div>
</div>
@endsection
