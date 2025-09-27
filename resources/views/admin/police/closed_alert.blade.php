@extends('layouts.policeapp')

@section('content')
<div class="container">
    <div class="card mt-5">
        <h3 class="card-header p-3">Closed Alert</h3>
        <div class="card-body">
            <table class="table table-bordered data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User Name</th>
                        <th>Incident</th>
                        <th>IP Address</th>
                        <th>Description</th>
                        <th>Latitude</th>
                        <th>Longitude</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>

                </tbody>
            </table>
        </div>
    </div>
</div>


<!-- Alert Details Modal -->
<div class="modal fade" id="alertDetailsModal" tabindex="-1" aria-labelledby="alertModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="alertModalLabel">Closed Alert Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <table class="table table-bordered">
                    <tbody>
                        <tr>
                            <th>Incident Name</th>
                            <td id="alert_incident_name"></td>
                        </tr>
                        <tr>
                            <th>Category ID</th>
                            <td id="alert_category_id"></td>
                        </tr>
                        <tr>
                            <th>Description</th>
                            <td id="alert_description"></td>
                        </tr>
                        <tr>
                            <th>Latitude</th>
                            <td id="alert_latitude"></td>
                        </tr>

                        <tr>
                            <th>Longitude</th>
                            <td id="alert_longitude"></td>
                        </tr>
                        
                        <tr>
                            <th>Created At</th>
                            <td id="alert_created_at"></td>
                        </tr>
                        <tr>
                            <th>Updated At</th>
                            <td id="alert_updated_at"></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">

$(document).ready(function () {
        $(document).on('click', '.view-btn', function () {
            var alertId = $(this).data('id');
            $.ajax({
                url: "{{ route('alert.details', '') }}/" + alertId,
                type: "GET",
                success: function (response) {
                    if (response) {
                        $('#alert_incident_name').text(response.incident ? response.incident.title_en : response.custom_incident + ' - custom');
                        $('#alert_category_id').text(response.category_ids);
                        $('#alert_description').text(response.description ? response.description : 'N/A');
                        $('#alert_latitude').text(response.latitude);
                        $('#alert_longitude').text(response.longitude);
                        $('#alert_created_at').text(response.created_at);
                        $('#alert_updated_at').text(response.updated_at);

                        // Show modal
                        $('#alertDetailsModal').modal('show');
                    }
                },
                error: function () {
                    alert('Failed to fetch alert details. Please try again.');
                }
            });
        });
    });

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
            ajax: "{{ route('closed.alert') }}",
            columns: [{
                    data: 'id',
                    name: 'id'
                },
                {
                    data: 'user_id',
                    name: 'user_id'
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