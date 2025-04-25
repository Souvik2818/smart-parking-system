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
	    $(".page-inner").load("/viewSlots", function () {
	        $.getScript("/assets/coustomjs/viewSlot.js", function () {
	            getSlotData(); // Now safe to call
	        });
	    });
	});

	


	$("#manageroom").click(function() {
		$(".modalSpace1").load("/admin/managerooms", function() {
			getRoomData();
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
