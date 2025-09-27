
@extends('layouts.policeapp')
@section('content')
<div class="container">
    <div class="card mt-5">
        <h3 class="card-header p-3">All Active Police</h3>
        <div class="card-body">
            <table class="table table-bordered data-table">
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Name</th>
                        <th>Employee ID</th>
                        <th>Phone</th>
                        <th>Email</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                </tbody>
            </table>
        </div>
    </div>
</div>


<!-- Police Info Modal -->
<!-- Police Details Modal -->
<div class="modal fade" id="policeDetailsModal" tabindex="-1" aria-labelledby="policeModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="policeModalLabel">Police Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <table class="table table-bordered">
                    <tbody>

                        <tr>
                            <th>Name</th>
                            <td id="police_name"></td>
                        </tr>
                       
                        <tr>
                            <th>Employee ID</th>
                            <td id="police_employee_id"></td>
                        </tr>

                        <tr>
                            <th>Email</th>
                            <td id="police_email"></td>
                        </tr>

                        <tr>
                            <th>Phone</th>
                            <td id="police_phone"></td>
                        </tr>

                        <tr>
                            <th>Created At</th>
                            <td id="created_at"></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>



<script type="text/javascript">

$(document).ready(function () {

    $(document).ready(function () {
        // Handle view button click
        $(document).on('click', '.view-btn', function () {
            var policeId = $(this).data('id');

            $.ajax({
                url: "{{ route('police.show', '') }}/" + policeId,
                type: "GET",
                success: function (response) {
                    if (response) {
                        $('#police_name').text(response.first_name + ' ' + response.last_name);
                        $('#police_employee_id').text(response.police ? response.police.police_id : 'N/A');
                        $('#police_email').text(response.email ? response.email : 'N/A');
                        $('#police_phone').text(response.phone);
                        $('#created_at').text(response.created_at);

                        // Show modal
                        $('#policeDetailsModal').modal('show');
                    }
                },
                error: function () {
                    alert('Failed to fetch details. Please try again.');
                }
            });
        });
    });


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
        buttons: [
            { extend: 'copy', text: '<i class="bi bi-clipboard"></i> Copy', className: 'btn btn-secondary btn-sm' },
            { extend: 'csv', text: '<i class="bi bi-file-earmark-spreadsheet"></i> CSV', className: 'btn btn-success btn-sm' },
            { extend: 'excel', text: '<i class="bi bi-file-earmark-excel"></i> Excel', className: 'btn btn-success btn-sm' },
            { extend: 'pdf', text: '<i class="bi bi-file-earmark-pdf"></i> PDF', className: 'btn btn-info btn-sm' },
            { extend: 'print', text: '<i class="bi bi-printer"></i> Print', className: 'btn btn-secondary btn-sm' }
        ],
        ajax: "{{ route('active.police') }}",
        columns: [
            { data: 'id', name: 'id' },
            {
                data: null, 
                name: 'name', 
                render: function (data, type, row) {
                    return row.first_name + ' ' + row.last_name;
                }
            },
            { data: 'employee_id', name: 'employee_id' },
            { data: 'phone', name: 'phone' },
            { data: 'email', name: 'email' },
            { data: 'action', name: 'action', orderable: false, searchable: false }
        ],
        language: {
            paginate: {
                previous: " Previous ",
                next: " Next "
            }
        }
    });

    // DELETE BUTTON WITH SWEETALERT CONFIRMATION
    $(document).on('click', '.delete-btn', function () {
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
                    success: function (response) {
                        Swal.fire("Deleted!", response.message, "success");
                        table.ajax.reload(); // Refresh DataTable
                    },
                    error: function (xhr) {
                        Swal.fire("Error!", "Something went wrong.", "error");
                    }
                });
            }
        });
    });

});



</script>
@endsection
