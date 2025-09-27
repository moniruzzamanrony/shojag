@extends('layouts.app')
@section('content')

<div class="container">
    <div class="card mt-5">
        <h3 class="card-header p-3">All Alert Response</h3>
        <div class="card-body">
            <table class="table table-bordered data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Alert ID</th>
                        <th>Responder ID</th>
                        <th>Responder Type</th>
                        <th>Message</th>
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
            responsive: true,
            paging: true,
            pageLength: 25,
            lengthMenu: [25, 50, 100],
            dom: '<"row"<"col-md-6"B><"col-md-6"f>>' +
                '<"row"<"col-md-6"l><"col-md-6"p>>' +
                '<"row"<"col-12"t>>' +
                '<"row"<"col-md-6"i><"col-md-6"p>>',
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
            ajax: "{{ route('alert.response') }}",
            columns: [{
                    data: 'id',
                    name: 'id'
                },
                {
                    data: 'alert_id',
                    name: 'alert_id'
                },

                {
                    data: 'responder_id',
                    name: 'responder_id'
                },

                {
                    data: 'responder_id',
                    name: 'responder_id'
                },
               
                {
                    data: 'message',
                    name: 'message'
                    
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