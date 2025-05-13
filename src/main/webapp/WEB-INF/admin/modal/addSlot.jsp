<div id="addSlot" class="modal fade" role="dialog">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">

            <!-- Modal Header -->
            <div class="modal-header">
                <h4 class="modal-title">Add Slot</h4>
                <button type="button" class="close" data-dismiss="modal">&times;</button>
            </div>

            <!-- Form -->
            <form class="form-horizontal" role="form" onsubmit="return false" autocomplete="off">
                <div class="modal-body">

                    <!-- Row 1: Slot Number -->
                    <div class="row">
                        <div class="col-sm-12">
                            <label class="control-label required">Slot Number: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="text" id="slotNumber" placeholder="Enter Slot Number" />
                        </div>
                    </div>

                    <!-- Row 2: Location & Status -->
                    <div class="row mt-3">
                        <div class="col-sm-6">
                            <label class="control-label required">Location: <span class="w3l-star">*</span></label>
                            <select class="form-control" id="location" name="location">
                                <option value="">Select Location</option>
                                <option value="Basement">Basement</option>
                                <option value="First Floor">First Floor</option>
                                <option value="Second Floor">Second Floor</option>
                            </select>
                        </div>
                        <div class="col-sm-6">
                            <label class="control-label required">Status: <span class="w3l-star">*</span></label>
                            <select class="form-control" id="status">
                                <option value="">Select Status</option>
                                <option value="Vacant">Vacant</option>
                                <option value="Occupied">Occupied</option>
                                <option value="Maintenance">Maintenance</option>
                            </select>
                        </div>
                    </div>

					<!-- Row 3: Type -->
									                  <div class="row mt-3">
									                      <div class="col-sm-12">
									                          <label class="control-label required">Vehicle Category <span class="w3l-star">*</span></label>
									                          <select class="form-control" id="editCategory">
									                              <option value="">Select Category</option>
									                              <option value="EV">EV</option>
									                              <option value="NON-EV">NON-EV</option>
									                          </select>
									                      </div>
									                  </div>

					                <!-- Row 3: Type -->
					                <div class="row mt-3">
					                    <div class="col-sm-12">
					                        <label class="control-label required">Vehicle Type: <span class="w3l-star">*</span></label>
					                        <select class="form-control" id="editType">
					                            <option value="">Select Type</option>
					                            <option value="Two Wheeler">Two Wheeler</option>
					                            <option value="Four Wheeler">Four Wheeler</option>
					                        </select>
					                    </div>
					                </div>
									
									<div class="row">
									                        <div class="col-sm-12">
									                            <label class="control-label required">Slot Image: <span class="w3l-star">*</span></label>
									                            <input class="form-control" type="text" id="slotimage" placeholder="Enter Slot Image" />
									                        </div>
									                    </div>	
									
                    <!-- Row 4: Price in ₹ -->
                    <div class="row mt-3">
                        <div class="col-sm-12">
                            <label class="control-label required">Price<span class="w3l-star">*</span></label>
                            <input class="form-control" type="number" id="price" placeholder="Enter Price in ₹" min="0" />
                        </div>
                    </div>

                </div>

                <!-- Modal Footer -->
                <div class="modal-footer">
                    <button type="submit" id="btnSaveSlot" class="btn btn-primary">Submit</button>
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </form>

        </div>
    </div>
</div>