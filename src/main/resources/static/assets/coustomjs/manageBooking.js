var table, selectedBooking;

$("#add_booking").unbind("click").click(function() {
	alert("add booking");
	    addBooking();
	});
	  
	function addBooking() {
	    $(".modalSpace1").load("/addBooking", function () {
	        $("#addBookingModal").modal("show");

	        // Important: prevent default form submission
	        $("#Submit1").off("click").on("click", function (e) {
	            e.preventDefault();
	            saveBooking();
	        });
	    });
	}


function getBookingData() {
    $.ajax({
        url: "/getAllBookings",
        success: function(response) {
            console.log(JSON.stringify(response));
            generateBookingTable(response);
        }
    });
}

function generateBookingTable(bookingJson) {
    loadBookingTable(bookingJson);
    console.log(bookingJson);
}

function loadBookingTable(bookingJson) {
    var tableHTML = "";
    var sl = 1;
    $.each(bookingJson, function(i, item) {
        tableHTML += '<tr>' +
            '<td>' + sl + '</td>' +
            '<td>' + item.vehicleNumber + '</td>' +
            '<td>' + item.vehicleType + '</td>' +
            '<td>' + item.checkInTime + '</td>' +
            '<td>' + item.checkOutTime + '</td>' +
            '<td>' + item.status + '</td>' +
            '<td><a href="javascript:" title="Edit" class="text-warning booking_edit_btn" id="editbooking1" data_id="' + item.bookingId + '"><i class="fa fa-edit"></i></a> &nbsp;&nbsp;&nbsp;' +
            '<a href="javascript:" title="Delete" class="text-danger booking_delete_btn" data_id="' + item.bookingId + '"><i class="fa fa-trash"></i></a>' +
            '</td>' +
            '</tr>';
        sl++;
    });

    if (table)
        table.destroy();

    $("#bookingList tbody").html(tableHTML);
    table = $('#bookingList').DataTable();
	
	$("#editbooking1").unbind("click").click(function() {
	    openUpdateBookingModal(this);
	});
	
	
}

function openUpdateBookingModal(obj) {
	alert("edit..........");
    const bookingId = $(obj).attr('data_id');

    $(".modalSpace1").load("/updateBooking", function() {
        // Ensure modal loads fully before accessing its elements
      $("#updateBooking").modal("show");
});
}


function deleteBooking(obj) {
    var bookingId = $(obj).attr("data_id");
    if (!confirm("Are you sure to delete booking with ID: " + bookingId + "?"))
        return false;

    $.ajax({
        url: "/deleteBooking_Ajax",
        data: { id: bookingId },
        contentType: 'application/json',
        success: function(response) {
            $(obj).closest('tr').remove();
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
        booking_id: selectedBooking.bookingId,
        vehicleNo: $("#editVehicleNo").val(),
        vehicleType: $("#editVehicleType").val(),
        checkInTime: $("#editCheckInTime").val(),
        checkOutTime: $("#editCheckOutTime").val(),
        status: $("#editStatus").val()
    };
    console.log(reqData);
    $.ajax({
        type: "PUT",
        url: "/updateBooking_Ajax?id=" + selectedBooking.bookingId,
        data: JSON.stringify(reqData),
        contentType: 'application/json',
        success: function(response) {
            alert("Booking Updated Successfully.");
			$("#bookingModal").modal("hide"); // ✅ Matches actual modal ID
            getBookingData();
        },
        error: function(xhr, status, error) {
            alert("Error: " + (xhr.responseJSON?.error || "An error occurred. Please try again."));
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
            $('#vehicleNumber').val(response.vehicleNumber);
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
	console.log("savebooking.........");
    var reqData = {
		userId: $("#userId").val(),
		slotId: $("#slotId").val(),
        vehicleNumber: $("#vehicleNumber").val(),
        vehicleType: $("#vehicleType").val(),
        checkInTime: $("#checkInTime").val(),
        checkOutTime: $("#checkOutTime").val(),
        status: $("#status").val(),
		paymentAmount: $("#paymentAmount").val(),
		paymentMode: $("#paymentMode").val(),
		bookingTime: $("#bookingTime").val()
    };

    console.log("Payload being sent to backend:", JSON.stringify(reqData));
    console.log("Sending data to backend:", reqData); // Debug log

    $.ajax({
        type: "POST",
        url: "/createBooking",
        data: JSON.stringify(reqData),
        contentType: 'application/json',
        success: function(response) {
            alert("Booking Added Successfully.");
			$("#addBookingModal").modal("hide");  // ✅ hide modal
            getBookingData();
        },
        error: function(xhr, status, error) {
            alert("Error: " + (xhr.responseJSON?.error || "An error occurred. Please try again."));
        }
    });
}

$(document).ready(function() {
    getBookingData();

    // Event delegation for edit and delete buttons
    $(document).on('click', '.booking_edit_btn', function() {
        openUpdateBookingModal(this);
    });

    $(document).on('click', '.booking_delete_btn', function() {
        deleteBooking(this);
    });
});


   
