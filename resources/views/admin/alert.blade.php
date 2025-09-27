@extends('layouts.app')

@section('content')
<div class="container">
    <div class="card mt-5">
        <h3 class="card-header p-3">All Alert</h3>
        <div class="card-body">
            <table class="table table-bordered data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User Name</th>
                        <th>User Phone</th>
                        <th>Incident</th>
                        <th>IP Address</th>
                        <th>Description</th>
                        <th>Total Response</th>
                        <th>Latitude</th>
                        <th>Longitude</th>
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
                    className: 'btn btn-secondary btn-sm'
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
            ajax: "{{ route('alert') }}",
            columns: [{
                    data: 'id',
                    name: 'id'
                },
                {
                    data: 'user_name',
                    name: 'user_name'
                },
                {
                    data: 'user_phone',
                    name: 'user_phone'
                },
                {
                    data: 'incident_name',
                    name: 'incident_name'
                },
                {
                    data: 'ip_address',
                    name: 'ip_address'
                },
                {
                    data: 'description',
                    name: 'description'
                },
                {
                    data: 'alert_response',
                    name: 'alert_response'
                },
                {
                    data: 'latitude',
                    name: 'latitude'
                },
                {
                    data: 'longitude',
                    name: 'longitude'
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
                    0
                    // Send AJAX request to delete user
                    $.ajax({
                        url: "" + userId,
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