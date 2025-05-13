
function getSlotData() {
    $.ajax({
        url: "/getAllParking", // Backend endpoint for fetching slots
        type: 'GET',
        success: function (response) {
            console.log("Slots fetched successfully", response);
            
            // Filter only slots with status 'vacant'
            var vacantSlots = response.filter(function (slot) {
                return slot.status && slot.status.toLowerCase() === "vacant";
            });

            generateRoomCards(vacantSlots);
        },
        error: function (xhr, status, error) {
            console.log("Error fetching slots", error);
            alert("Error fetching available slots.");
        }
    });
}

// Function to generate room cards with images
function generateRoomCards(roomJson1) {
    loadRoomCards(roomJson1);
}



// Function to load room cards with images
function loadRoomCards(roomJson1) {
    var cardsHTML = "";

    $.each(roomJson1, function (i, item1) {
        // Use a default or room-specific image (You can store room images URLs in the room data)
        var slotImage = item1.slotImage || "/assets/img/BASEMENT/B1.jpg";  // If no image exists, use a default image

        cardsHTML += '<div class="col-md-4 mb-4">' +
            '<div class="card shadow-sm">' +
            '<img src="' + slotImage + '" class="card-img-top" alt="Room Image">' +
            '<div class="card-body">' +
            '<h5 class="card-title" style="margin-bottom: 0px;">Slot No: ' + item1.slotNumber + '</h5>' +
            '<p class="card-text" style="margin-bottom: 0px;"><strong>Vehicle-Type:</strong> ' + item1.vehicleType + '</p>' +
            '<p class="card-text" style="margin-bottom: 0px;"><strong>Vehicle-Type:</strong> ' + item1.vehicleCategory + '</p>' +
            '<p class="card-text" style="margin-bottom: 0px;"><strong>Location:</strong> ' + item1.location + '</p>' +
            '<p class="card-text" ><strong>Price:</strong> ' + item1.price + ' per Hour</p>' +
			'<button class="btn btn-primary btn-sm rounded-pill px-3 shadow-sm book_now_btn" ' +
			    'data-price="' + item1.price + '" ' +
			    'data-id="' + item1.slotId + '" ' +
			    'data-vehicletype="' + item1.vehicleType + '" ' +
			    'data-vehiclecategory="' + item1.vehicleCategory + '">' +
			    '<i class="fa fa-car mr-1"></i> Book Now</button>' +
            '</div>' +
            '</div>' +
            '</div>';
    });

    // Insert the generated cards HTML into the roomContainer
    $("#roomContainer").html(cardsHTML);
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