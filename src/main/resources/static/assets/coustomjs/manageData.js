$(document).ready(function() {
	
	$("#manageUserData").click(function() {
		$(".modalSpace1").load("/manageusers", function() {
			getUserData();
		});
	});

	$("#managebooking").click(function () {
	    $(".modalSpace1").load("/manageBooking", function () {
	    	getBookingData(); 
	    });
	});
	
	$("#manageSlotData").click(function () {
	    $(".modalSpace1").load("/manageSlot", function () {
	        getSlotData(); 
	    });
	});
	
	$("#navViewSlots").click(function () {
	    $(".modalSpace1").load("/viewSlots", function () {
	            getSlotData(); // Now safe to call
	    });
	});
	
	$("#navBooking").click(function () {
	    $(".modalSpace1").load("/bookingHistory", function () {
	    	loadUserWiseBookingHistory(); 
	    });
	});
	
	$("#profile").click(function () {
		    $(".modalSpace1").load("/editProfile", function () {
		    	
		    });
		});
		
	$("#manageDashboard").click(function () {
			 $(".modalSpace1").load("/adminDashboard", function () {
			    	
			  });
		});

    		

	$("#managelogout").click(function() {
		var surl = window.location.origin+'/';
		localStorage.removeItem("userId");
		localStorage.removeItem("role");	
        window.location.replace(surl);
	});
});
