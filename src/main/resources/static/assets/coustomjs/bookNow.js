let selectedSlotId = null;

$(document).ready(function () {

    // Book Now button click (from dynamically generated table)
    $(document).on('click', '.book_now_btn', function () {
        selectedSlotId = $(this).data('id');
        $('#bookNowModal').modal('show');
    });

    // [your existing code continues...]
    $('#bookNowForm').submit(function (e) {
        e.preventDefault();

        const vehicleType = $('#vehicleType').val();
        const vehicleNumber = $('#vehicleNo').val();
        const checkInTime = $('#checkInTime').val();
        const checkOutTime = $('#checkOutTime').val();
        const paymentAmount = calculatePaymentEstimate(vehicleType, checkInTime, checkOutTime);

        $('#paymentEstimate').val(paymentAmount);

        const bookingData = {
            userId: localStorage.getItem("userId"),
            slotId: selectedSlotId,  // ✅ using dynamic slotId
            vehicleType: vehicleType,
            vehicleNo: vehicleNumber,
            checkInTime: checkInTime,
            checkOutTime: checkOutTime,
            paymentEstimate: paymentAmount,
            paymentMode: "cash",
            status: "Check In",
            bookingTime: new Date().toLocaleTimeString()
        };

        $.ajax({
            type: "POST",
            url: "/createBooking",
            data: JSON.stringify(bookingData),
            contentType: 'application/json',
            success: function (response) {
                alert("Slot booked successfully!");
                $('#bookNowModal').modal('hide');
            },
            error: function (xhr, status, error) {
                alert("Failed to book slot. Please try again.");
            }
        });
    });

});
