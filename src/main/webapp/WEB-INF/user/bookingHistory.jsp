<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Booking History</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" rel="stylesheet">
  <style>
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

<div class="container page-inner mt--5">
  <div class="row mt--2">
    <div class="col-md-12">
      <div class="card shadow-lg rounded-lg border-0">
        
        <!-- Header with Title -->
        <div class="card-header">
          <h4 class="card-title mb-0 font-weight-bold text-white">Booking History</h4>
        </div>

        <!-- Table Body -->
        <div class="card-body bg-light">
          <div class="table-responsive">
            <table id="bookingHistoryTable" class="table table-bordered table-hover text-center">
              <thead>
                <tr>
                  <th scope="col">Booking ID</th>
                  <th scope="col">Sl. No</th>
                  <th scope="col">Vehicle Number</th>
                  <th scope="col">Vehicle Type</th>
                  <th scope="col">Check-in Time</th>
                  <th scope="col">Check-out Time</th>
                  <th scope="col">Status</th>
                  <th scope="col">Price</th>
                  <th scope="col">Slot Number</th>
                </tr>
              </thead>
              <tbody id="bookingHistoryBody">
                <!-- Dynamic content populated by JS -->
              </tbody>
            </table>
          </div>
        </div>

      </div>
    </div>
  </div>
</div>

<!-- Custom JS -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/js/bootstrap.bundle.min.js"></script>
<script src="<%=request.getContextPath()%>/assets/coustomjs/bookingHistory.js"></script>

</body>
</html>
