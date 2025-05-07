<div id="bookNowModal" class="modal fade" role="dialog">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <!-- Modal Header -->
            <div class="modal-header">
                <h4 class="modal-title">Book Parking Slot</h4>
                <button type="button" class="close" data-dismiss="modal">&times;</button>
            </div>

            <!-- Form -->
            <form class="form-horizontal" role="form" onsubmit="return false" autocomplete="off">
                <div class="modal-body">
                    
                    
                      <div class="row">
                       
                        <div class="col-sm-12">
                             <label for="hourlyrate">Hourly Rate</label>
                <input type="text" class="form-control" id="hourlyrate" readonly>
                        </div>
                    </div>
                    
               
                    <div class="row">
                        <div class="col-sm-6">
                            <label class="control-label required">Vehicle Type <span class="w3l-star">*</span></label>
                             <input type="text" class="form-control" id="vehicleType" readonly>
                        </div>
						
						<div class="col-sm-4">
						        <label class="control-label required">Vehicle Category <span class="w3l-star">*</span></label>
								<input type="text" class="form-control" id="Categoryvehicle" readonly>
						    </div>
												
                        <div class="col-sm-6">
                            <label class="control-label required">Vehicle Number: <span class="w3l-star">*</span></label>
                           <input type="text" class="form-control" id="vehicleNo" placeholder="Enter Vehicle Number" required>
                        </div>
                    </div>

             
                    <div class="row mt-3">
                        <div class="col-sm-6">
                             <label for="checkInTime">Check-in Time</label>
                <input type="datetime-local" class="form-control" id="checkInTime" required>
                        </div>
                        <div class="col-sm-6">
                            <label for="checkOutTime">Check-out Time</label>
                <input type="datetime-local" class="form-control" id="checkOutTime" required>
                        </div>
                    </div>

                    <!-- Row 3: Email & Password -->
                    <div class="row mt-3">
                        <div class="col-sm-6">
                            <label for="paymentEstimate">Payment Estimate</label>
                <input type="text" class="form-control" id="paymentEstimate" readonly>
                        </div>
                        <div class="col-sm-6">
                             <label for="paymentType">Payment Type</label>
                <input type="text" class="form-control" id="paymentType" value="Cash" readonly>
                        </div>
                    </div>

                </div>

                <!-- Modal Footer -->
                <div class="modal-footer">
                    <button type="submit" id="btnslotbooking" class="btn btn-primary">Submit</button>
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="<%=request.getContextPath()%>/assets/coustomjs/viewSlots.js"></script>
<script type="text/javascript">
function updatePaymentEstimate() {
    const price = parseFloat($("#hourlyrate").val()); // Get hourly rate
    const checkinVal = $('#checkInTime').val();
    const checkoutVal = $('#checkOutTime').val();

    if (checkinVal && checkoutVal) {
        const checkin = new Date(checkinVal);
        const checkout = new Date(checkoutVal);

        if (checkout > checkin) {
            const hours = Math.ceil((checkout - checkin) / (1000 * 60 * 60)); // Round up hours
            const total = hours * price;
            alert(hours);
            alert(total);
            $('#paymentEstimate').val(total);
            return;
        }
    }

    // Clear if invalid
    $('#paymentEstimate').val('');
}


//Run when Check-out Time is changed
$(document).on('change', '#checkOutTime', function () {
    updatePaymentEstimate();
});

</script>