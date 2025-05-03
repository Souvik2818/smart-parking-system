var selectedBooking;
var table;

function getBookingData() {
    $.ajax({
        url: "/getAllBookings",
        success: function(response) {
            generateBookingTable(response);
			console.log(response);
        }
    });
}

function generateBookingTable(bookingJson) {
    loadBookingTable(bookingJson);
}

function loadBookingTable(bookingJson) {
    var tableHTML = "";
    var sl = 1;
    $.each(bookingJson, function(i, item) {
        tableHTML += '<tr>' +
            '<td>' + sl + '</td>' +
            '<td>' + item.vehicleNumber + '</td>' +
            '<td>' + item.slotNumber + '</td>' +
            '<td>' + item.vehicleCategory + '</td>' +
            '<td>' + item.vehicleType + '</td>' +
            '<td>' + item.checkInTime + '</td>' +
            '<td>' + item.checkOutTime + '</td>' +
            '<td>' + item.bookingType + '</td>' +
            '<td>' + item.status + '</td>' +
            '<td>' +
                '<a href="javascript:" title="Edit" class="text-warning booking_edit_btn" data_id="' + item.bookingId + '"><i class="fa fa-edit"></i></a> &nbsp;&nbsp;&nbsp;' +
                '<a href="javascript:" title="Delete" class="text-danger booking_delete_btn" data_id="' + item.bookingId + '"><i class="fa fa-trash"></i></a>' +
            '</td>';

        // ✅ Conditionally show the Book Now button
		if (item.parkingSlot && item.parkingSlot.status === "Vacant") {
		    tableHTML += '<td>' +
		        '<button class="btn btn-primary btn-sm book_now_btn" data_id="' + item.bookingId + '">Book</button>' +
		    '</td>';
		} else {
		    tableHTML += '<td>-</td>';
		}

        tableHTML += '</tr>';
        sl++;
    });

    if (table) table.destroy(); // Reset DataTable if already initialized
    $("#bookingList tbody").html(tableHTML);

    table = $('#bookingList').DataTable({
        destroy: true,
        retrieve: true,
        paging: true,
        searching: true
    });

    $(".booking_edit_btn").unbind("click").click(function() {
        openUpdateBookingModal(this);
    });

    $(".booking_delete_btn").unbind("click").click(function() {
        deleteBooking(this);
    });
}
function openBookingModal() {
    $(".modalSpace1").load("/addBooking", function() {
        $("#addBookingModal").modal("show");
        $("#submit_add_Btn").click(function() {
            saveBooking();
        });
    });
}
$(document).on("click", ".book_now_btn", function() {
	alert("booking.........");
    openBookingModal();
});

function openUpdateBookingModal(obj) {
    const bookingId = $(obj).attr('data_id');
    $(".modalSpace").load("/updateBooking", function() {
        getBookingDetails(bookingId);
        $("#updateBooking").modal("show");
        $("#submit_upd_Btn").click(function() {
            updateBooking();
        });
    });
}

function deleteBooking(obj) {
    const bookingId = $(obj).attr("data_id");
    if (!confirm("Are you sure to delete booking with ID: " + bookingId + "?"))
        return false;

    $.ajax({
        url: "/deleteBooking_Ajax",
        data: { id: bookingId },
        contentType: 'application/json',
        success: function(response) {
            alert("Booking Deleted Successfully.");
            getBookingData();
        },
        error: function(xhr, status, error) {
            alert("Something went wrong, please try again.");
        }
    });
}

function updateBooking() {
    var reqData = {
        bookingId: selectedBooking.bookingId,
        vehicleNumber: $("#editVehicleNumber").val(),
        vehicleCategory: $("#vehicleCategory").val(),
        vehicleType: $("#editVehicleType").val(),
        checkInTime: $("#editCheckInTime").val(),
        checkOutTime: $("#editCheckOutTime").val(),
        status: $("#editStatus").val()
    };

    $.ajax({
        type: "PUT",
        url: "/updateBooking_Ajax?id=" + selectedBooking.bookingId,
        data: JSON.stringify(reqData),
        contentType: 'application/json',
        success: function(response) {
            alert("Booking Updated Successfully.");
            $("#updateBooking").modal("hide");
            getBookingData();
        },
        error: function(xhr, status, error) {
            if (xhr.status === 400) { // Validation errors
                let errors = xhr.responseJSON;
                console.log("Validation Errors:", errors); 
                $(".error-message").text(""); // Clear previous errors
                $.each(errors, function (key, value) {
                    $("#" + key + "Error").text(value); // Show errors next to fields
                });
            } else {
                alert(xhr.responseJSON.error || "An error occurred. Please try again.");
            }
        }
    });
}

function getBookingDetails(bookingId) {
    $.ajax({
        type: "GET",
        url: "/getBookingById_Ajax",
        data: { id: bookingId },
        contentType: 'application/json',
        success: function(response) {
            selectedBooking = response;
            $('#editVehicleNumber').val(response.vehicleNumber);
            $('#vehicleCategory').val(response.vehicleCategory);
            $('#vehicleType').val(response.vehicleType);
            $('#checkInTime').val(response.checkInTime);
            $('#checkOutTime').val(response.checkOutTime);
            $('#status').val(response.status);
        },
        error: function(xhr, status, error) {
            alert("No Booking Available with this ID");
        }
    });
}

function saveBooking() {
    var reqData = {
        vehicleNumber: $("#vehicleNumber").val(),
        vehicleCategory: $("#vehicleCategory").val(),
        vehicleType: $("#vehicleType").val(),
        checkInTime: $("#checkInTime").val(),
        checkOutTime: $("#checkOutTime").val(),
        bookingType: $("#bookingType").val(),
        status: $("#status").val(),
        paymentAmount: $("#paymentAmount").val(),
        paymentMode: $("#paymentMode").val(),
        bookingTime: $("#bookingTime").val()
    };

    $.ajax({
        type: "POST",
        url: "/createBooking",
        data: JSON.stringify(reqData),
        contentType: 'application/json',
        success: function(response) {
            alert("Booking Added Successfully.");
            $("#addBookingModal").modal("hide");
            getBookingData();
        },
        error: function(xhr, status, error) {
            alert("Error: " + (xhr.responseJSON?.error || "An error occurred. Please try again."));
        }
    });
}

$(document).ready(function() {
    getBookingData();

    // Event delegation for Edit and Delete buttons
    $(document).on('click', '.booking_edit_btn', function() {
        openUpdateBookingModal(this);
    });

    $(document).on('click', '.booking_delete_btn', function() {
        deleteBooking(this);
    });

    $(document).on("click", ".book_now_btn", function() {
        openBookingModal();
    });
});
