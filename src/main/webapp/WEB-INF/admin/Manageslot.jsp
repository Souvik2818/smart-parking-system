<div class="container page-inner mt--5">
	<div class="row mt--2">
		<div class="col-md-12">
			<div class="card shadow-lg rounded-lg border-0">
				
				<!-- Header with Title and Button -->
				<div class="card-header" style="background: linear-gradient(to right, #00c6ff, #0072ff); color: #ffffff;">
					<div class="d-flex justify-content-between align-items-center flex-wrap">
						<h4 class="card-title mb-0 font-weight-bold text-white">Manage Parking Slots</h4>
						<div class="mt-2 mt-md-0">
							<button class="btn btn-success btn-sm px-4 py-2 rounded-pill font-weight-semibold shadow-sm" id="add_slot" onclick="addSlot()">
								<i class="fa fa-plus mr-1"></i> Add Slot
							</button>
						</div>
					</div>
				</div>

				<!-- Table Body -->
				<div class="card-body bg-light">
					<div class="table-responsive">
						<table id="slotList" class="table table-bordered table-hover text-center">
							<thead style="background-color: #343a40; color: #ffffff;">
								<tr>
									<th scope="col">Sl. No</th>
									<th scope="col">Slot id</th>
									<th scope="col">Slot Number</th>
									<th scope="col">Location</th>
									<th scope="col">Status</th>
									<th scope="col">Vehicle Category</th>
									<th scope="col"> Vehicle Type</th>
									<th scope="col">Price</th>
									<th scope="col">Action</th>
								</tr>
							</thead>
							<tbody style="background-color: #ffffff;">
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
<script src="<%=request.getContextPath()%>/assets/coustomjs/manageSlots.js"></script>

<!-- Modal container -->
<div class="modalSpace"></div>
