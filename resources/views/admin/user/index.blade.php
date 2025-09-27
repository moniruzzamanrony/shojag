@extends('layouts.app')
@section('content')
<div class="container">
    <div class="card mt-5">
        <h3 class="card-header p-3">All Users</h3>
        <div class="card-body">
            <table class="table table-bordered data-table">
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>User Type</th>
                        <th>Is Premium</th>
                        <th width="100px">Action</th>
                    </tr>
                </thead>
                <tbody>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script type="text/javascript">
    $(document).ready(function() {
        var table = $('.data-table').DataTable({
            processing: true,
            serverSide: true,
            responsive: true, // Ensure it's responsive
            paging: true, //Enable pagination
            pageLength: 25, //Default items per page
            lengthMenu: [25, 50, 100], //Allow changing pagination
            dom: '<"row"<"col-md-6"B><"col-md-6"f>>' + // Buttons & Search
                '<"row"<"col-md-6"l><"col-md-6"p>>' + // Length & Pagination
                '<"row"<"col-12"t>>' + // Table
                '<"row"<"col-md-6"i><"col-md-6"p>>', // Info & Pagination
            buttons: [{
                    extend: 'copy',
                    text: '<i class="bi bi-clipboard"></i> Copy',
                    className: 'btn btn-primary btn-sm'
                },
                {
                    extend: 'csv',
                    text: '<i class="bi bi-file-earmark-spreadsheet"></i> CSV',
                    className: 'btn btn-success btn-sm'
                },
                {
                    extend: 'excel',
                    text: '<i class="bi bi-file-earmark-excel"></i> Excel',
                    className: 'btn btn-success btn-sm'
                },
                {
                    extend: 'pdf',
                    text: '<i class="bi bi-file-earmark-pdf"></i> PDF',
                    className: 'btn btn-info btn-sm'
                },
                {
                    extend: 'print',
                    text: '<i class="bi bi-printer"></i> Print',
                    className: 'btn btn-secondary btn-sm'
                }
            ],
            ajax: "{{ route('users') }}",
            columns: [{
                    data: 'id',
                    name: 'id'
                },
                {
                    data: null,
                    name: 'name',
                    render: function(data, type, row) {
                        return row.first_name + ' ' + row.last_name;
                    }
                },
                {
                    data: 'email',
                    name: 'email'
                },
                {
                    data: 'phone',
                    name: 'phone'
                },
                {
                    data: 'type_name',
                    name: 'type_name'
                },
                {
                    data: 'is_premium',
                    name: 'is_premium'
                },
                {
                    data: 'action',
                    name: 'action',
                    orderable: false,
                    searchable: false
                }
            ],
            language: {
                paginate: {
                    previous: " Previous ",
                    next: " Next "
                }
            }
        });

        // DELETE BUTTON WITH SWEETALERT CONFIRMATION
        $(document).on('click', '.delete-btn', function() {
            let userId = $(this).data('id');

            // Show SweetAlert Confirmation
            Swal.fire({
                title: "Are you sure?",
                text: "If you delete this, all related data will be deleted.",
                icon: "warning",
                showCancelButton: true,
                confirmButtonColor: "#d33",
                cancelButtonColor: "#3085d6",
                confirmButtonText: "Yes, delete it!"
            }).then((result) => {
                if (result.isConfirmed) {
                    // Send AJAX request to delete user
                    $.ajax({
                        url: "{{ route('users.destroy', '') }}/" + userId,
                        type: "DELETE",
                        headers: {
                            "X-CSRF-TOKEN": $('meta[name="csrf-token"]').attr("content")
                        },
                        success: function(response) {
                            Swal.fire("Deleted!", response.message, "success");
                            table.ajax.reload(); // Refresh DataTable
                        },
                        error: function(xhr) {
                            Swal.fire("Error!", "Something went wrong.", "error");
                        }
                    });
                }
            });
        });

    });
</script>
@endsection