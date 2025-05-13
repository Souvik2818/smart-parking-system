<div id="updateBooking" class="modal fade" role="dialog">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">

            <!-- Modal Header -->
            <div class="modal-header">
                <h4 class="modal-title">Update Booking</h4>
                <button type="button" class="close" data-dismiss="modal">&times;</button>
            </div>

            <!-- Form -->
            <form class="form-horizontal" role="form" onsubmit="return false" autocomplete="off">
                <div class="modal-body">

                    <!-- Row 1: Vehicle Number -->
                    <div class="row">
                        <div class="col-sm-12">
                            <label class="control-label required">Vehicle Number: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="text" id="editVehicleNumber" placeholder="Enter Vehicle Number" />
                        </div>
                    </div>

                    <!-- Row 2: Vehicle Type & Vehicle Category -->
                    <div class="row mt-3">
                        <div class="col-sm-6">
                            <label class="control-label required">Vehicle Type: <span class="w3l-star">*</span></label>
                            <select class="form-control" id="editVehicleType">
                                <option value="">Select Type</option>
                                <option value="Two Wheeler">Two Wheeler</option>
                                <option value="Four Wheeler">Four Wheeler</option>
                            </select>
                        </div>
                        <div class="col-sm-6">
                            <label class="control-label required">Vehicle Category: <span class="w3l-star">*</span></label>
                            <select class="form-control" id="editVehicleCategory">
                                <option value="">Select Category</option>
                                <option value="EV">EV</option>
                                <option value="NON-EV">NON-EV</option>
                            </select>
                        </div>
                    </div>

                    <!-- Row 3: Status & Booking Type -->
                    <div class="row mt-3">
                        <div class="col-sm-6">
                            <label class="control-label required">Status: <span class="w3l-star">*</span></label>
                            <select class="form-control" id="editBookingStatus">
                                <option value="">Select Status</option>
								<option value="Check-In">Check-In</option>
                                <option value="Check-Out">Check-Out</option>
                                <option value="Cancelled">Cancelled</option>
                            </select>
                        </div>
                        <div class="col-sm-6">
                            <label class="control-label required">Booking Type: <span class="w3l-star">*</span></label>
                            <select class="form-control" id="editBookingType">
                                <option value="">Select Booking Type</option>
                                <option value="Online">Online</option>
                                <option value="Offline">Offline</option>
                            </select>
                        </div>
                    </div>

                    <!-- Row 4: Check-In & Check-Out -->
                    <div class="row mt-3">
                        <div class="col-sm-6">
                            <label class="control-label required">Check-In Time: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="datetime-local" id="editCheckInTime" readonly />
                        </div>
                        <div class="col-sm-6">
                            <label class="control-label required">Check-Out Time: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="datetime-local" id="editCheckOutTime" />
                        </div>
                    </div>

                    <!-- Row 5: Payment Amount -->
                    <div class="row mt-3">
                        <div class="col-sm-12">
                            <label class="control-label required">Payment Amount: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="number" id="editPaymentAmount" placeholder="Enter Payment Amount" min="0" readonly />
                        </div>
                    </div>

                </div>

                <!-- Modal Footer -->
                <div class="modal-footer">
                    <button type="submit" id="btnUpdateBooking" class="btn btn-primary">Update</button>
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>

            </form>

        </div>
    </div>
</div>
