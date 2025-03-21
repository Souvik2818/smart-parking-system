<div class="container page-inner mt--5">
	<div class="row mt--2">
		<div class="col-md-12">
			<div class="card full-height">
				<div class="card-header">
					<div class="card-title">
						<button class="btn btn-success pull-right room">
							<i class="fa fa-plus"></i>&nbsp;Add Room
						</button>
					</div>
					<div class="card-body">
						<table id="roomList" class="table table-striped table-bordered"
							style="width: 100%">
							<thead>
								<tr>
									<th>Sl No</th>
									<th>Room No</th>
					<!-- 				<th>Room Name</th> -->
									<th>Accommodation</th>
									<th>On Floor</th>
									<th>No. Of Bed</th>
									<th>Status</th>
									<th>Room Charge</th>
									<th>Options</th>
								</tr>
							</thead>
							<tbody></tbody>
						</table>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
<div class="modalSpace"></div>
<script
	src="<%=request.getContextPath()%>/assets/coustomjs/manageRooms.js"></script>
