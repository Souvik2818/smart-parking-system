var selectedSlotId;



    // Book Now button click (from dynamically generated table)
    $(document).on('click', '.book_now_btn', function () {
        selectedSlotId = $(this).data('id');
        $('#bookNowModal').modal('show');
    });

    // [your existing code continues...]
    $('#bookNowForm').submit(function (e) {
        e.preventDefault();

        const vehicleType = $('#vehicleType').val(response.vehicleType);
		const Categoryvehicle = $("#Categoryvehicle").val();
        const vehicleNumber = $('#vehicleNo').val();
        const checkInTime = $('#checkInTime').val();
        const checkOutTime = $('#checkOutTime').val();
        const paymentAmount = calculatePaymentEstimate(vehicleType, checkInTime, checkOutTime);

        $('#paymentEstimate').val(paymentAmount);

        const bookingData = {
            userId: localStorage.getItem("userId"),
            slotId: selectedSlotId,  // ✅ using dynamic slotId
            vehicleType: vehicleType,
			vehicleCategory: Categoryvehicle,
            vehicleNumber: vehicleNumber,
            checkInTime: checkInTime,
            checkOutTime: checkOutTime,
            paymentAmount: paymentAmount,
            paymentMode: "cash",
            status: "Booked",
			bookingType: "Online",
            bookingTime: new Date().toLocaleTimeString()
        };

		console.log(bookingData);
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

