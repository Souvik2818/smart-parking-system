<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Book Parking Slot</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .modal-dialog {
      max-width: 750px;
    }
    .modal-header {
      background-color: #007bff;
      color: white;
    }
    #confirmBookingBtn {
      background-color: #28a745;
      color: white;
      font-weight: bold;
    }
    .form-group label {
      font-weight: 600;
      margin-bottom: 5px;
    }
    .form-control {
      padding: 8px 10px;
      font-size: 14px;
    }
    .form-row {
      margin-bottom: 15px;
    }
  </style>
</head>

<body>

  <!-- Booking Modal -->
  <div class="modal fade" id="bookNowModal" tabindex="-1" role="dialog" aria-labelledby="bookNowModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
      <div class="modal-content shadow-lg rounded">
        <div class="modal-header">
          <h5 class="modal-title" id="bookNowModalLabel">Book Parking Slot</h5>
          <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>

        <div class="modal-body">
          <form id="bookNowForm">

            <div class="form-row">
              <div class="form-group col-md-6">
                <label for="vehicleType">Vehicle Type</label>
                <select class="form-control" id="vehicleType" required>
                  <option value="" disabled selected>Select Vehicle Type</option>
                  <option value="Four Wheeler">Four Wheeler</option>
                  <option value="Two Wheeler">Two Wheeler</option>
                  <option value="EV">EV</option>
                </select>
              </div>

              <div class="form-group col-md-6">
                <label for="vehicleNo">Vehicle Number</label>
                <input type="text" class="form-control" id="vehicleNo" placeholder="Enter Vehicle Number" required>
              </div>
            </div>

            <div class="form-row">
              <div class="form-group col-md-6">
                <label for="checkInTime">Check-in Time</label>
                <input type="datetime-local" class="form-control" id="checkInTime" required>
              </div>

              <div class="form-group col-md-6">
                <label for="checkOutTime">Check-out Time</label>
                <input type="datetime-local" class="form-control" id="checkOutTime" required>
              </div>
            </div>

            <div class="form-row">
              <div class="form-group col-md-6">
                <label for="paymentEstimate">Payment Estimate</label>
                <input type="text" class="form-control" id="paymentEstimate" readonly>
              </div>

              <div class="form-group col-md-6">
                <label for="paymentType">Payment Type</label>
                <input type="text" class="form-control" id="paymentType" value="Cash" readonly>
              </div>
            </div>

            <!-- Status Dropdown -->
            <div class="form-row">
              <div class="form-group col-md-12">
                <label for="status">Status</label>
                <select class="form-control" id="status" required>
                  <option value="" disabled selected>Select Status</option>
                  <option value="Check In">Check In</option>
                  <option value="Check Out">Check Out</option>
                  <option value="Cancel">Cancel</option>
                </select>
              </div>
            </div>

            <div class="text-center mt-4">
              <button type="submit" id="confirmBookingBtn" class="btn btn-success btn-block">Confirm Booking</button>
            </div>

          </form>
        </div>
      </div>
    </div>
  </div>

  <!-- JS links -->
  <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/js/bootstrap.bundle.min.js"></script>
  <script src="../assets/coustomjs/bookNow.js"></script>
  <script>
    $(document).ready(function() {
      $('#openBookNowModalBtn').click(function() {
        $('#bookNowModal').modal('show');
      });
    });
  </script>

</body>
</html>
