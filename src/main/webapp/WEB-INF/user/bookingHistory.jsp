<div class="container page-inner mt-3">
    <div class="row mt--2">
        <div class="col-md-12">
            <div class="card full-height">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h4 class="card-title mb-0">Booking History</h4>
                </div>

                <div class="card-body">
                    <table id="bookingHistoryTable" class="table table-striped table-bordered" style="width: 100%;">
                        <thead>
                <tr>
                   <th scope="col">Sl. No</th>
                  <th scope="col">Booking ID</th>
                  <th scope="col">Vehicle Number</th>
                  <th scope="col">Vehicle Type</th>
				  <th scope="col">Vehicle Category</th>
                  <th scope="col">Check-in Time</th>
                  <th scope="col">Check-out Time</th>
                  <th scope="col">Slot Number</th>
				  <th scope="col">Invoice</th>
                </tr>
              </thead>
                        <tbody>
                            <!-- Dynamic content to be inserted via JS -->
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="<%=request.getContextPath()%>/assets/coustomjs/bookingHistory.js"></script>
<div class="modalSpace"></div>