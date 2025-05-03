<div class="container page-inner mt-3">
    <div class="row mt--2">
        <div class="col-md-12">
            <div class="card full-height">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h4 class="card-title mb-0">Parking Slot Management</h4>
                    <button class="btn btn-success" id="add_slot">
                        <i class="fa fa-plus"></i>&nbsp;Add Slot
                    </button>
                </div>

                <div class="card-body">
                    <table id="slotList" class="table table-striped table-bordered" style="width: 100%;">
                        <thead>
                            <tr>
                                <th>Sl No</th>
                                <th>Slot ID</th>
                                <th>Slot Number</th>
                                <th>Location</th>
                                <th>Status</th>
                                <th>Vehicle Category</th>
                                <th>Vehicle Type</th>
                                <th>Price</th>
                                <th>Options</th>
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

<!-- Placeholder for modal -->
<div class="modalSpace"></div>

<!-- JS to manage slot functionality -->
<script src="<%= request.getContextPath() %>/assets/coustomjs/manageSlots.js"></script>
