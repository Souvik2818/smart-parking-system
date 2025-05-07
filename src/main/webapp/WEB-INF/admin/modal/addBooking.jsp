<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Booking</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/bootstrap.min.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        .modal-dialog {
            max-width: 90%; /* Make it more landscape */
        }

        .modal-body {
            padding: 1.5rem;
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
            justify-content: flex-start;
        }

        .modal-body .form-group {
            flex: 1 1 calc(33.333% - 1rem); /* 3 per row */
            min-width: 250px;
        }

        .form-control, .form-select {
            padding: 0.6rem 0.85rem;
            font-size: 0.95rem;
            height: auto;
        }
    </style>
</head>
<body>

<!-- Modal -->
<div class="modal fade" id="addBookingModal" tabindex="-1" role="dialog" aria-labelledby="addBookingModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-xl" role="document">
        <form class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="addBookingModalLabel">Add Booking</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>

            <div class="modal-body">

             

                <div class="form-group">
                    <label for="slotId">SlotId</label>
                    <input type="text" class="form-control" id="slotId" name="slotId" required readonly>
                </div>

                <div class="form-group">
                    <label for="bookingTime">Booking Time</label>
                    <input type="datetime-local" class="form-control" id="bookingTime" name="bookingTime" required>
                </div>

                <div class="form-group">
                    <label for="checkInTime">Check-In Time</label>
                    <input type="datetime-local" class="form-control" id="checkInTime" name="checkInTime" required>
                </div>

                <div class="form-group">
                    <label for="checkOutTime">Check-Out Time</label>
                    <input type="datetime-local" class="form-control" id="checkOutTime" name="checkOutTime" required>
                </div>
				
				<div class="form-group">
				    <label for="bookingType">Booking Type</label>
				    <select class="form-control" id="bookingType" name="bookingType" required>
				        <option value="">-- Select Booking Type --</option>
				        <option value="Online">Online</option>
				        <option value="Offline">Offline</option>
				    </select>
				</div>


                <div class="form-group">
                    <label for="status">Status</label>
                    <select class="form-control" id="status" name="status" required>
                        <option value="">-- Select Status --</option>
                        <option value="Check-In">Check-In</option>
                        <option value="Check-Out">Check-Out</option>
                        <option value="Cancelled">Cancelled</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="vehicleNumber">Vehicle Number</label>
                    <input type="text" class="form-control" id="vehicleNumber" name="vehicleNumber" required>
                </div>
				
				<div class="form-group">
				                   <label for="vehicleCategory">Vehicle Category</label>
				                   <select class="form-control" id="vehicleCategory" name="vehicleCategory" required>
				                       <option value="">-- Select Type --</option>
				                       <option value="EV">EV</option>
				                       <option value="NON-EV">NON-EV</option>
				                   </select>
				               </div>

                <div class="form-group">
                    <label for="vehicleType">Vehicle Type</label>
                    <select class="form-control" id="vehicleType" name="vehicleType" required>
                        <option value="">-- Select Type --</option>
                        <option value="2-Wheeler">Two Wheeler</option>
                        <option value="4-Wheeler">Four Wheeler</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="paymentAmount">Payment Amount</label>
                    <input type="number" step="0.01" class="form-control" id="paymentAmount" name="paymentAmount" required>
                </div>

                <div class="form-group">
                    <label for="paymentMode">Payment Mode</label>
                    <select class="form-control" id="paymentMode" name="paymentMode" required>
                        <option value="">-- Select Payment Mode --</option>
                        <option value="Cash">Cash</option>
                        <option value="Card">Card</option>
                        <option value="UPI">UPI</option>
                    </select>
                </div>

            </div>

            <div class="modal-footer">
                <button type="submit" class="btn btn-success" id="Submit1">Submit Booking</button>
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
            </div>
        </form>
    </div>
</div>
<div class="modalSpace1"></div>

</body>
</html>
