@extends('layouts.app')

@section('content')
<div class="container">
    <div class="card mt-5">
        <h3 class="card-header p-3">All Incidents</h3>
        <div class="card-body">
            <table class="table table-bordered data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Title En</th>
                        <th>Title Bn </th>
                        <th>Incident Category </th>
                        <th>Incident Type </th>
                        <th>Tags</th>
                        <th width="100px">Action</th>
                    </tr>
                </thead>
                <tbody>

                </tbody>
            </table>
        </div>

        <!-- Edit Incident Modal -->
        <div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="editModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content shadow-lg border-0 rounded-3">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title fw-bold" id="editModalLabel">
                            <i class="bi bi-pencil-square me-2"></i> Edit Incident
                        </h5>
                        <button type="button" class="btn-close text-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>

                    <form id="editForm">
                        <div class="modal-body">
                            <input type="hidden" id="incident_id">

                            <div class="row">
                                <!-- Category Dropdown -->
                                <div class="col-md-6 mb-3">
                                    <label for="category_id" class="form-label fw-semibold">
                                        <i class="bi bi-list-ul"></i> Category
                                    </label>
                                    <select id="category_id" name="category_id" class="form-control">
                                        <!-- Options will be loaded dynamically via AJAX -->
                                    </select>
                                </div>

                                <!-- Tags -->
                                <div class="col-md-6 mb-3">
                                    <label for="tags" class="form-label fw-semibold">
                                        <i class="bi bi-tags"></i> Tags
                                    </label>
                                    <input type="text" id="tags" name="tags" class="form-control" placeholder="Enter tags">
                                </div>
                            </div>

                            <div class="row">
                                <!-- English Title -->
                                <div class="col-md-6 mb-3">
                                    <label for="title_en" class="form-label fw-semibold">
                                        <i class="bi bi-type"></i> Title (English)
                                    </label>
                                    <input type="text" id="title_en" name="title_en" class="form-control" placeholder="Enter English title">
                                </div>

                                <!-- Bengali Title -->
                                <div class="col-md-6 mb-3">
                                    <label for="title_bn" class="form-label fw-semibold">
                                        <i class="bi bi-type"></i> Title (Bangla)
                                    </label>
                                    <input type="text" id="title_bn" name="title_bn" class="form-control" placeholder="Enter Bangla title">
                                </div>
                            </div>
                        </div>

                        <div class="modal-footer bg-light">
                            <button type="button" class="btn btn-secondary fw-bold" data-bs-dismiss="modal">
                                <i class="bi bi-x-circle"></i> Close
                            </button>
                            <button type="submit" class="btn btn-success fw-bold">
                                <i class="bi bi-check-circle"></i> Save Changes
                            </button>
                        </div>
                    </form>
                </div>
            </div>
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
                '<"row"<"col-12"t>>' + // Table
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
            ajax: "{{ route('incident.index') }}",
            columns: [{
                    data: 'id',
                    name: 'id'
                },
                {
                    data: 'title_en',
                    name: 'title_en'
                },
                {
                    data: 'title_bn',
                    name: 'title_bn'
                },
                {
                    data: 'incident_category',
                    name: 'incident_category'
                },
                {
                    data: 'category_id',
                    name: 'category_id'
                },
                {
                    data: 'tags',
                    name: 'tags'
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

        // OPEN EDIT MODAL
        $(document).on('click', '.edit-btn', function() {
            var id = $(this).data('id');
            $.get("{{ url('incident') }}/" + id + "/edit", function(data) {
                $('#incident_id').val(data.incident.id);
                $('#title_en').val(data.incident.title_en);
                $('#title_bn').val(data.incident.title_bn);
                $('#tags').val(data.incident.tags);

                // Populate category dropdown dynamically
                var categoryDropdown = $('#category_id');
                categoryDropdown.empty(); // Clear existing options

                $.each(data.categories, function(key, category) {
                    var selected = (category.id == data.incident.category_id) ? 'selected' : '';
                    categoryDropdown.append(
                        `<option value="${category.id}" ${selected}>${category.name}</option>`
                    );
                });

                $('#editModal').modal('show');
            });
        });


        // SUBMIT EDIT FORM
        $('#editForm').submit(function(e) {
            e.preventDefault();
            var id = $('#incident_id').val();

            $.ajax({
                url: "{{ url('incident') }}/" + id,
                type: "PUT",
                data: {
                    _token: "{{ csrf_token() }}",
                    category_id: $('#category_id').val(),
                    title_en: $('#title_en').val(),
                    title_bn: $('#title_bn').val(),
                    tags: $('#tags').val(),

                },
                success: function(response) {
                    Swal.fire("Updated!", response.success, "success");
                    $('#editModal').modal('hide');
                    table.ajax.reload();
                },
                error: function() {
                    Swal.fire("Error!", "Something went wrong.", "error");
                }
            });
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