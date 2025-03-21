<div id="updateRoom" class="modal fade" role="dialog">
	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button type="button" class="close" data-dismiss="modal">&times;</button>
				<h4 class="modal-title">
					Update Room [<span id="us_code" class="text-danger"></span>]
				</h4>
			</div>
			<div class="modal-body">
				<form class="form-horizontal" role="form" onsubmit="return false"
					autocomplete="off">
					<div class="modal-body">
						<div class=row>
							<div class="col-md-6">
									<label>Room No:</label> <input type="text" id="roomNo"
										name="roomNo" class="form-control" value="" required="">
							</div>
							
							<div class="col-md-6">
									<label>Accommodation:</label> <input type="text"
										id="accommodation" name="accommodation" class="form-control"
										value="" required="">
							</div>
						</div>
						<div class=row>
							<div class="col-md-6">
								<label>On Floor:</label>
								<div>
									<select class="form-control" name="onFloor" id="onFloor">
									</select>
								</div>
							</div>
							<div class="col-md-6">
									<label>No. Of Bed:</label> <input type="text" id="noOfBed"
										name="noOfBed" class="form-control" value="" required="">
							</div>
						</div>
						<div class=row>
							<div class="col-md-6">
									<label>Room Charge:</label> <input type="text" id="roomCharge"
										name="roomCharge" class="form-control" value="" required="">
							</div>
							<div class="col-md-6">
									<label>Status:</label> <input type="text" id="status"
										name="status" class="form-control" value="" required="">
							</div>
						</div>
					</div>
					<div class="modal-footer">
						<button type="submit" id="submit_upd_Btn" class="btn btn-primary">Submit</button>
						<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
					</div>
				</form>
			</div>
		</div>

	</div>
</div>