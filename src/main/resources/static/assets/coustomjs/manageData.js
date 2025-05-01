$(document).ready(function() {
	$("#manageDashboard").click(function() {
		$(".modalSpace1").load("/dashboard", function() {
			getFloorWithRooms();
		});
	});
	
	$("#manageUserData").click(function() {
		
		$(".modalSpace1").load("/manageusers", function() {
			getUserData();
		});
	});

	$("#manageSlotData").click(function () {
	    $(".modalSpace1").load("/manageSlot", function () {
	        getSlotData(); 
	    });
	});
	
	$("#navViewSlots").click(function () {
	    $(".modalSpace1").load("/viewSlots", function () {
	        $.getScript("/assets/coustomjs/viewSlot.js", function () {
	            getSlotData(); // Now safe to call
	        });
	    });
	});

	$("#managebooking").click(function () {
		alert("managebooking");
	    $(".modalSpace1").load("/manageBooking", function () {
	         getBookingData(); 
	    });
	});
	
	$("#navBooking").click(function () {
			alert("booking history");
		    $(".modalSpace1").load("/bookingHistory", function () {
		         loadBookingHistory(); 
		    });
		});
	
	

	


	

	$("#manageDashboard").click(function() {
		$(".modalSpace1").load("/dashboard", function() {
			getFloorWithRooms();
		});
	});
	
	$("#managelogout").click(function() {
		var surl = window.location.origin+'/';
		localStorage.removeItem("userId");
		localStorage.removeItem("tanentId");
		localStorage.removeItem("role");	
        window.location.replace(surl);
	});
});
