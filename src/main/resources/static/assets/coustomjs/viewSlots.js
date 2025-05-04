var table;

function getSlotData() {
    $.ajax({
        url: "/getAllParking",
        method: "GET",
        success: function(response) {
            console.log("Fetched slots:", response);
            generateSlotTable(response);
        },
        error: function(xhr, status, error) {
            console.error("Error fetching slots:", error);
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
            '<td>' + item.slotNumber + '</td>' +
            '<td>' + item.location + '</td>' +
            '<td>' + item.vehicleCategory + '</td>' +
            '<td>' + item.price + '</td>' +
            '<td>' +
            '<button class="btn btn-primary btn-sm rounded-pill px-3 shadow-sm book_now_btn" data-price="' + item.price + '" data-id="' + item.slotId + '">' +
            '<i class="fa fa-car mr-1"></i> Book Now</button>' +
            '</td>' +
        '</tr>';
        sl++;
    });

    if (table) table.destroy();
    $("#slotList tbody").html(tableHTML);
    table = $('#slotList').DataTable();

    $(".book_now_btn").unbind("click").click(function () {
        bookSlot(this);
    });
}

function bookSlot(obj) {  
	
	var bookid = $(obj).attr("data-id");
	
    alert("Book slot ID: " + bookid );
    $(".modalSpace").load("/bookNow", function () {
        $('#bookNowModal').modal();
    	$('#hourlyrate').val($(obj).attr("data-price"));
        $("#btnslotbooking").click(function() {
			Bookingslot(obj);
		});
        
    });
}


function Bookingslot(obj) {
	
	const vehicleType = $('#vehicleType').val();
    const vehicleNumber = $('#vehicleNo').val();
    const checkInTime = $('#checkInTime').val();
    const checkOutTime = $('#checkOutTime').val();
    const paymentAmount = $('#paymentEstimate').val();    
	var reqData = {
			   userId: localStorage.getItem("userId"),
	            slotId: $(obj).attr("data-id"),  // ✅ using dynamic slotId
	            vehicleType: vehicleType,
	            vehicleNo: vehicleNumber,
	            checkInTime: checkInTime,
	            checkOutTime: checkOutTime,
	            paymentEstimate: paymentAmount,
	            paymentMode: "cash",
	            status: "Check In",
	            bookingTime: new Date().toLocaleTimeString()
			
		}
	
	console.log(reqData);
	 $.ajax({
         type: "POST",
         url: "/createBooking",
         data: JSON.stringify(reqData),
         contentType: 'application/json',
         success: function (response) {
             alert("Slot booked successfully!");
             $('#bookNowModal').modal('hide');
         },
         error: function (xhr, status, error) {
             alert("Failed to book slot. Please try again.");
         }
     });
}




