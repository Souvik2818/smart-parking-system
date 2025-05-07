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
        if (item.status !== "Vacant") return;

        tableHTML += '<tr>' +
            '<td>' + sl + '</td>' +
            '<td>' + item.slotNumber + '</td>' +
            '<td>' + item.location + '</td>' +
            '<td>' + item.status + '</td>' +
            '<td>' + item.vehicleCategory + '</td>' +
            '<td>' + item.vehicleType + '</td>' +
            '<td>' + item.price + '</td>' +
            '<td>' +
			'<button class="btn btn-primary btn-sm rounded-pill px-3 shadow-sm book_now_btn" ' +
			'data-price="' + item.price + '" ' +
			'data-id="' + item.slotId + '" ' +
			'data-vehicletype="' + item.vehicleType + '" ' +
			'data-vehiclecategory="' + item.vehicleCategory + '">' +
			'<i class="fa fa-car mr-1"></i> Book Now</button>'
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
    var vehicleType = $(obj).attr("data-vehicletype");
    var vehicleCategory = $(obj).attr("data-vehiclecategory");
    var price = $(obj).attr("data-price");

    alert("Book slot ID: " + bookid);
    
    $(".modalSpace").load("/bookNow", function () {
        $('#bookNowModal').modal();
        
        $('#hourlyrate').val(price);
        $('#vehicleType').val(vehicleType);
        $('#Categoryvehicle').val(vehicleCategory);

        $("#btnslotbooking").click(function () {
            Bookingslot(obj);
        });
    });
}



function Bookingslot(obj) {
 
	var reqData = {
			   userId: localStorage.getItem("userId"),
	            slotId: $(obj).attr("data-id"),  // ✅ using dynamic slotId
				vehicleCategory:$('#Categoryvehicle').val(),
	            vehicleType: $('#vehicleType').val(),
	            vehicleNumber: $('#vehicleNo').val(),
	            checkInTime: $('#checkInTime').val(),
	            checkOutTime: $('#checkOutTime').val(),
	            paymentAmount: $('#paymentEstimate').val(),
				bookingType: "Online",
	            paymentMode: "cash",
	            status: "Booked",
	            bookingTime: new Date().toLocaleTimeString()
			
		}
	
	console.log(reqData);
	alert(JSON.stringify(reqData));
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






