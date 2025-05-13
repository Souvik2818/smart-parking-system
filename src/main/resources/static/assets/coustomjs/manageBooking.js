var selectedBooking;
var table;

$(document).ready(function () {
    getBookingData();

    $(document).on("click", ".book_now_btn", function () {
        openBookingModal();
    });
});

function getBookingData() {
    $.ajax({
        url: "/getAllBookings",
        type: "GET",
        dataType: "json",
        success: function (response) {
            generateBookingTable(response);
			console.log(response);
        },
        error: function (xhr) {
            console.error("Error:", xhr.responseText);
        }
    });
}

function generateBookingTable(data) {
    loadBookingTable(data);
}

function loadBookingTable(data) {
    var tableHTML = "";
    var sl = 1;
    $.each(data, function (i, item) {
        tableHTML += `<tr>
            <td>${sl}</td>
            <td>${item.vehicleNumber}</td>
            <td>${item.slotNumber}</td>
            <td>${item.vehicleCategory}</td>
            <td>${item.vehicleType}</td>
            <td>${item.checkInTime}</td>
            <td>${item.checkOutTime}</td>
            <td>${item.bookingType}</td>
			<td>${item.paymentAmount}</td>
            <td>${item.status}</td>
            <td>
			<a href="javascript:" class="text-warning booking_edit_btn" 
			   data_id="${item.bookingId}" data_userid="${item.user ? item.user.userId : ''}">
			   <i class="fa fa-edit"></i></a> &nbsp;&nbsp;
                <a href="javascript:" class="text-danger booking_delete_btn" 
                   data_id="${item.bookingId}">
                   <i class="fa fa-trash"></i></a>
            </td>
        </tr>`;
        sl++;
    });

    if (table) {
        table.destroy();
    }

    $("#bookinglists tbody").html(tableHTML);
    table = $('#bookinglists').DataTable();

    $(".booking_edit_btn").off("click").on("click", function () {
        openUpdateBookingModal(this);
    });

    $(".booking_delete_btn").off("click").on("click", function () {
        deleteBooking(this);
    });
}

function openUpdateBookingModal(obj) {
    const bookingId = $(obj).attr("data_id");
    const userId = $(obj).attr("data_userid");

    $(".modalSpace").load("/updateBooking", function () {
        getBookingDetails(bookingId);
        selectedBooking = selectedBooking || {};
        selectedBooking.userId = userId;

        $("#updateBooking").modal("show");

        // Attach update button event
        $("#btnUpdateBooking").off("click").on("click", function () {
            updateBooking();
        });

        // Calculate total amount dynamically
        function calculateUpdatedTotal() {
            const checkinVal = $('#editCheckInTime').val();
            const checkoutVal = $('#editCheckOutTime').val();
            const hourlyRate = parseFloat(selectedBooking.parkingSlot.price || 0);

            if (checkinVal && checkoutVal) {
                const checkin = new Date(checkinVal);
                const checkout = new Date(checkoutVal);

                if (checkout > checkin && !isNaN(hourlyRate)) {
                    const hours = Math.ceil((checkout - checkin) / (1000 * 60 * 60));
                    const total = hours * hourlyRate;
                    $('#editPaymentAmount').val(total);
                } else {
                    $('#editPaymentAmount').val('');
                }
            }
        }

        $('#editCheckInTime, #editCheckOutTime').on('change', calculateUpdatedTotal);
    });
}

function deleteBooking(obj) {
    const bookingId = $(obj).attr("data_id");
    if (!confirm("Are you sure to delete booking with ID: " + bookingId + "?")) return;

    $.ajax({
        url: "/deleteBooking_Ajax",
        data: { id: bookingId },
        contentType: "application/json",
        success: function () {
            alert("Booking Deleted Successfully.");
            getBookingData();
        },
        error: function () {
            alert("Something went wrong, please try again.");
        }
    });
}

function updateBooking() { 
    const reqData = {
		slotId:selectedBooking.parkingSlot.slotId,
		userId: selectedBooking.user?.id || selectedBooking.userId,
        id: selectedBooking.bookingId,
		 bookingTime: new Date().toLocaleTimeString(),
        vehicleNumber: $("#editVehicleNumber").val(),
		slotNumber:selectedBooking.slotNumber,
		paymentMode:selectedBooking.paymentMode,
		paymentAmount: $("#editPaymentAmount").val(),
        vehicleCategory: $("#editVehicleCategory").val(),
        vehicleType: $("#editVehicleType").val(),
        checkInTime: $("#editCheckInTime").val(),
        checkOutTime: $("#editCheckOutTime").val(),
        bookingType: $("#editBookingType").val(),
        status: $("#editBookingStatus").val(),
    };
console.log(reqData);
    $.ajax({
        type: "PUT",
        url: "/updateBooking_Ajax?id=" + selectedBooking.bookingId,
        data: JSON.stringify(reqData),
        contentType: "application/json",
        success: function () {
            alert("Booking Updated Successfully.");
            $("#updateBooking").modal("hide");
            getBookingData();
        },
        error: function (xhr) {
            if (xhr.status === 400) {
                let errors = xhr.responseJSON;
                $(".error-message").text("");
                $.each(errors, function (key, value) {
                    $("#" + key + "Error").text(value);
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
        contentType: "application/json",
        success: function (response) {
            selectedBooking = response;
            $("#editVehicleNumber").val(response.vehicleNumber);
            $("#editVehicleCategory").val(response.vehicleCategory);
            $("#editVehicleType").val(response.vehicleType);
            $("#editCheckInTime").val(response.checkInTime);
            $("#editCheckOutTime").val(response.checkOutTime);
            $("#editBookingType").val(response.bookingType);
            $("#editBookingStatus").val(response.status);
            $("#editPaymentAmount").val(response.paymentAmount);
        },
        error: function () {
            alert("No Booking Available with this ID");
        }
    });
}

function saveBooking(slotId) {
    $("#slotId").val(slotId);
    const reqData = {
        slotId: slotId,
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
        contentType: "application/json",
        success: function () {
            alert("Booking Added Successfully.");
            $("#addBookingModal").modal("hide");
            getBookingData();
        },
        error: function (xhr) {
            alert("Error: " + (xhr.responseJSON?.error || "An error occurred. Please try again."));
        }
    });
}
