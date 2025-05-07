<div class="container page-inner mt--5">
    <div class="row mt--2">
        <div class="col-md-12">
            <div class="card shadow-lg rounded-lg border-0">
                
                <!-- Header with Title -->
                <div class="card-header" style="background: linear-gradient(to right, #00c6ff, #0072ff); color: #ffffff;">
                    <div class="d-flex justify-content-between align-items-center flex-wrap">
                        <h4 class="card-title mb-0 font-weight-bold text-white">Available Parking Slots</h4>
                    </div>
                </div>

                <!-- Table Body -->
                <div class="card-body bg-light">
                    <div class="table-responsive">
                        <table id="slotList" class="table table-bordered table-hover text-center">
                            <thead style="background-color: #343a40; color: #ffffff;">
                                <tr>
                                    <th scope="col">Sl. No</th>
                                    <th scope="col">Slot Number</th>
                                    <th scope="col">Location</th>
									<th scope="col">status</th>
									<th scope="col">Vehicle Category</th>
                                    <th scope="col">Vehicle Type</th>
                                    <th scope="col">Price</th>
                                    <th scope="col">Action</th>									
                            </thead>
                            <tbody style="background-color: #ffffff;">
                              
                            </tbody>
                        </table>
                    </div>
                </div>
                
            </div>
        </div>
    </div>
</div>

<script src="<%=request.getContextPath()%>/assets/coustomjs/viewSlots.js"></script>
<div class="modalSpace"></div>
