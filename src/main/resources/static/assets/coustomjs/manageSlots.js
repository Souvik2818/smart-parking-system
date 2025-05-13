var table, selectedSlot;

$("#add_slot").click(function() {
    $(".modalSpace").load("/addSlot", function() {
        $("#addSlot").modal();
        $("#btnSaveSlot").click(function() {
            if (slotValidation()) {
                saveSlot();
            }
        });
    });
});

function getSlotData() {
    $.ajax({
        url: "/getAllParking",
        success: function(response) {
            console.log(JSON.stringify(response));
            generateSlotTable(response);
        }
    });
}

function generateSlotTable(slotJson) {
    loadSlotTable(slotJson);
}

function loadSlotTable(slotJson) {
    var tableHTML = "";
    var sl = 1;
    $.each(slotJson, function(i, item) {
        tableHTML += '<tr>' +
            '<td>' + sl + '</td>' +
            '<td>' + item.slotId + '</td>' +
            '<td>' + item.slotNumber + '</td>' +
            '<td>' + item.location + '</td>' +
            '<td>' + item.status + '</td>' +
            '<td>' + item.vehicleCategory + '</td>' +
            '<td>' + item.vehicleType + '</td>' +
            '<td>' + item.price + '</td>' +
            '<td><a href="javascript:" title="Edit" class="text-warning slot_edit_btn" data_id="' + item.slotId + '"><i class="fa fa-edit"></i></a> &nbsp;&nbsp;&nbsp;' +
            '<a href="javascript:" title="Delete" class="text-danger slot_delete_btn" data_id="' + item.slotId + '"><i class="fa fa-trash"></i></a>' +
            '</td>' +
			'<td>' + generateBookingButton(item) + '</td>' +
            '</tr>';
        sl++;
    });

    if (table)
        table.destroy();

    $("#slotList tbody").html(tableHTML);
    table = $('#slotList').DataTable();

    $(".slot_edit_btn").unbind("click").click(function() {
        openUpdateSlotModal(this);
    });

    $(".slot_delete_btn").unbind("click").click(function() {
        deleteSlot(this);
    });
}

function openUpdateSlotModal(obj) {
    $(".modalSpace").load("/updateSlot", function() {
        getSlotDetails($(obj).attr('data_id'));
        $("#updateSlot").modal();
        $("#btnUpdateSlot").click(function() {
            if (slotValidation()) {
                updateSlot();
            }
        });
    });
}
function generateBookingButton(item) {
    if (item.status === "Vacant") {
        return '<button class="btn btn-sm btn-success" onclick="openBookingModal(\'' + item.slotId + '\', \'' + item.vehicleType + '\',\'' + item.vehicleCategory + '\',\'' + item.price + '\')">Book</button>';
    } else {
        return `<button class="btn btn-sm btn-light" disabled title="Slot Not Available">
                    <i class="fas fa-ban"></i>
                </button>`;
    }
}

function openBookingModal(slotId, vehicleType, vehicleCategory, price) {
    $(".modalSpace").load("/addBooking", function () {
        $("#addBookingModal").modal();

        // Fill form values
        $("#slotId").val(slotId);
        $("#vehicleType").val(vehicleType);
        $("#vehiclecategory").val(vehicleCategory);
        $("#price").val(price);
        $("#bookingTime").val(new Date().toLocaleTimeString());

        const hourlyRate = parseFloat(price);

        // Function to calculate and set total price
        function calculateTotal() {
            const checkinVal = $('#checkInTime').val();
            const checkoutVal = $('#checkOutTime').val();

            if (checkinVal && checkoutVal) {
                const checkin = new Date(checkinVal);
                const checkout = new Date(checkoutVal);

                if (checkout > checkin) {
                    const hours = Math.ceil((checkout - checkin) / (1000 * 60 * 60));
                    const total = hours * hourlyRate;
                    $('#paymentAmount').val(total);
                } else {
                    $('#paymentAmount').val('');
                }
            }
        }

        // Attach event listeners
        $('#checkInTime, #checkOutTime').on('change', calculateTotal);

        // Save booking
        $("#Submit1").click(function (e) {
            e.preventDefault();
            saveBooking(slotId, vehicleType);
        });
    });
}

function deleteSlot(obj) {
    var slotId = $(obj).attr("data_id");
    if (!confirm("Are you sure to delete slot with ID: " + slotId + "?"))
        return false;

    $.ajax({
        url: "/deleteParking_Ajax",
        data: { id: slotId },
        contentType: 'application/json',
        success: function(response) {
            $(obj).closest('tr').remove();
            alert("Slot Deleted Successfully.");
            getSlotData();
        },
        error: function(xhr, status, error) {
            alert("Something went wrong, please try again.");
        }
    });
}

function updateSlot() {
    var reqData = {
        slotNumber: $("#editSlotNumber").val(),
        location: $("#editLocation").val(),
        status: $("#editStatus").val(),
        vehicleCategory: $("#editCategory").val(),
        vehicleType: $("#editType").val(),
        price: $("#editPrice").val()
    };

    $.ajax({
        type: "PUT",
        url: "/updateParking_Ajax?id=" + selectedSlot.slotId,
        data: JSON.stringify(reqData),
        contentType: 'application/json',
        success: function(response) {
            alert("Slot Updated Successfully.");
            $("#updateSlot").modal("hide");
            getSlotData();
        },
        error: function(xhr, status, error) {
            alert("Error: " + (xhr.responseJSON?.error || "An error occurred. Please try again."));
        }
    });
}

function getSlotDetails(slotId) {
    $.ajax({
        type: "GET",
        url: "/getParkingById_Ajax",
        data: { id: slotId },
        contentType: 'application/json',
        success: function(response) {
            selectedSlot = response;
            $('#editSlotNumber').val(response.slotNumber);
            $('#editLocation').val(response.location);
            $('#editStatus').val(response.status);
            $('#editCategory').val(response.vehicleCategory);
            $('#editType').val(response.vehicleType);
            $('#editPrice').val(response.price);
        },
        error: function(xhr, status, error) {
            alert("No Slot Available with this ID");
        }
    });
}

function saveSlot() {
    var reqData = {
        slotNumber: $("#slotNumber").val(),
        location: $("#location").val(),
        status: $("#status").val(),
        vehicleCategory: $("#editCategory").val(),
        vehicleType: $("#editType").val(),
        price: $("#price").val(),
		slotImage: $("#slotimage").val()
    };

    if (!reqData.slotNumber || !reqData.location || !reqData.status || !reqData.vehicleCategory || !reqData.vehicleType || !reqData.price) {
        alert("Please fill all required fields.");
        return;
    }

    $.ajax({
        type: "POST",
        url: "/createParking",
        data: JSON.stringify(reqData),
        contentType: 'application/json',
        success: function(response) {
            alert("Slot Added Successfully.");
            $("#addSlot").modal("hide");
            getSlotData();
        },
        error: function(xhr, status, error) {
            alert("Error: " + (xhr.responseJSON?.error || "An error occurred. Please try again."));
        }
    });
}

function slotValidation() {
    if ($("#slotNumber").val() == "") {
        alert("Please Provide Slot Number");
        return false;
    }

    if ($("#location").val() == "") {
        alert("Please Provide Location");
        return false;
    }

    if ($("#status").val() == "") {
        alert("Please Select Status");
        return false;
    }

    if ($("#editCategory").val() == "") {
        alert("Please Select Vehicle Category");
        return false;
    }

    if ($("#editType").val() == "") {
        alert("Please Select Vehicle Type");
        return false;
    }

    if ($("#price").val() == "") {
        alert("Please Provide Price");
        return false;
    }

    return true;
}

$(document).ready(function() {
    getSlotData();
});
function saveBooking(slotId, vehicleType) {
    // Set vehicleType field with the passed value
    $("#vehicleType").val(vehicleType);
	$("#slotId").val(slotId);

    var reqData = {
        slotId: slotId,
        vehicleNumber: $("#vehicleNumber").val(),
        vehicleCategory: $("#vehiclecategory").val(),
        vehicleType: $("#vehicleType").val(), // Now fetched from the input (already set above)
        checkInTime: $("#checkInTime").val(),
        checkOutTime: $("#checkOutTime").val(),
        bookingType: "Offline",
        status: "Check-In",
        paymentAmount: $("#paymentAmount").val(),
        paymentMode: $("#paymentMode").val(),
        bookingTime: new Date().toLocaleTimeString()
    };

    console.log(reqData);

    $.ajax({
        type: "POST",
        url: "/createBooking",
        data: JSON.stringify(reqData),
        contentType: 'application/json',
        success: function (response) {
            alert("Booking Added Successfully.");
            $("#addBookingModal").modal('hide');
            getBookingData(); // ensure this function exists
        },
        error: function (xhr, status, error) {
            alert("Error: " + (xhr.responseJSON?.error || "An error occurred. Please try again."));
        }
    });
}
