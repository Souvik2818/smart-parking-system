<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Manage Bookings</title>

  <!-- ✅ Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" rel="stylesheet">

  <!-- ✅ FontAwesome -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" rel="stylesheet">

  <!-- ✅ DataTables CSS -->
  <link rel="stylesheet" href="https://cdn.datatables.net/1.13.4/css/jquery.dataTables.min.css" />

  <style>
    .modal-dialog {
      max-width: 750px;
    }
    .modal-header {
      background-color: #007bff;
      color: white;
    }
    .card-header {
      background: linear-gradient(to right, #00c6ff, #0072ff);
      color: #ffffff;
    }
    .table thead {
      background-color: #343a40;
      color: white;
    }
  </style>
</head>
<body>

<div class="container page-inner mt-3">
  <div class="row mt--2">
    <div class="col-md-12">
      <div class="card full-height" style="align-items:end;">
        
        <!-- Header with Title and Button -->
        <div class="card-header d-flex justify-content-between align-items-center">
          <h4 class="card-title mb-0">Manage Bookings</h4>
          <button class="btn btn-success room" id="add_booking">
            <i class="fa fa-plus"></i>&nbsp;Add Booking
          </button>
        </div>

        <!-- Table Body -->
        <div class="card-body">
          <div class="table-responsive">
            <table id="bookingList" class="display table table-bordered table-hover text-center">
              <thead>
                <tr>
                  <th scope="col">Sl No</th>
                  <th scope="col">Vehicle Number</th>
				  <th scope="col">Slot Number</th>
                  <th scope="col">Vehicle Category</th>
                  <th scope="col">Vehicle Type</th>
                  <th scope="col">Check-in Time</th>
                  <th scope="col">Check-out Time</th>
                  <th scope="col">Booking Type</th>
                  <th scope="col">Status</th>
                  <th scope="col">Action</th>
                  <th scope="col">Book Now</th>
                </tr>
              </thead>
              <tbody id="bookingTableBody">
                <!-- Dynamic content populated by JS -->
              </tbody>
            </table>
          </div>
        </div>

      </div>
    </div>
  </div>
</div>

<!-- Placeholder for modal -->
<div class="modalSpace1"></div> <!-- Ensure this is in the HTML -->

<!-- ✅ jQuery -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>

<!-- ✅ DataTables JS -->
<script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>

<!-- ✅ Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/js/bootstrap.bundle.min.js"></script>

<!-- ✅ Your Custom JS -->
<script src="<%=request.getContextPath()%>/assets/coustomjs/manageBooking.js"></script>

</body>
</html>
