<div class="container page-inner mt-3">
    <div class="row mt--2">
        <div class="col-md-12">
            <div class="card full-height">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h4 class="card-title mb-0">Manage Bookings</h4>
                    <button class="btn btn-success" id="add_booking">
                        <i class="fa fa-plus"></i>&nbsp;Add Booking
                    </button>
                </div>

                <div class="card-body">
                    <table id="bookinglists" class="table table-striped table-bordered" style="width: 100%;">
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
               
                            </tr>
                      </thead>
                        <tbody id="bookingTableBody">
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="<%=request.getContextPath()%>/assets/coustomjs/manageBooking.js"></script>
<div class="modalSpace"></div>