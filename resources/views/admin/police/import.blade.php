@extends('layouts.policeapp')

@section('content')
<div class="container mt-5">
    <h2>Bulk Import Police Officers</h2>
    <form id="csvUploadForm" action="{{ route('police.import') }}" method="POST" enctype="multipart/form-data">
        @csrf

        <div class="mb-3">
            <label for="csv_file" class="form-label">Select CSV file</label>
            <input type="file" name="csv_file" class="form-control" id="csv_file" required>
        </div>

     <div class="progress" style="height: 30px;">
        <div id="progressBar" class="progress-bar" role="progressbar" style="width: 0%;" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100"></div>
     </div>

        <button id="uploadBtn" type="submit" class="btn btn-primary">Import</button>
    </form>
</div>

<script>
    $(document).ready(function() {
    $('#csvUploadForm').submit(function(e) {
        e.preventDefault();
        var formData = new FormData(this);

        // Disable the submit button to prevent multiple uploads
        $('#uploadBtn').prop('disabled', true);

        // Start the AJAX request
        $.ajax({
            url: "{{ route('police.import') }}",  // Your route for handling file upload
            type: 'POST',
            data: formData,
            contentType: false,
            processData: false,
            xhr: function() {
                var xhr = new window.XMLHttpRequest();
                xhr.upload.addEventListener("progress", function(e) {
                    if (e.lengthComputable) {
                        var percent = (e.loaded / e.total) * 100;
                        $('#progressBar').css('width', percent + '%').attr('aria-valuenow', percent);
                    }
                }, false);
                return xhr;
            },
            success: function(response) {
                // Handle success (redirect or message)
                alert(response.message);
                $('#uploadBtn').prop('disabled', false);
            },
            error: function(xhr, status, error) {
                // Handle error
                alert("There was an error uploading the file.");
                $('#uploadBtn').prop('disabled', false);
            }
        });
    });
});

function checkProgress() {
    $.ajax({
        url: "{{ route('police.progress') }}",
        type: 'GET',
        success: function(response) {
            $('#progressBar').css('width', response.progress + '%').attr('aria-valuenow', response.progress);
            if (response.progress < 100) {
                setTimeout(checkProgress, 1000);
            } else {
                alert('Upload complete!');
            }
        },
        error: function(xhr, status, error) {
            alert('Error retrieving progress');
        }
    });
}

$(document).ready(function() {
    checkProgress();
});

 <script/>   
@endsection