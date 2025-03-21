function getFloorWithRooms() {
	$.ajax({
		url : "/getFloorWithRooms",
		success : function(response) {
			console.log(JSON.stringify(response));
			addingValueToCart(response);
		}
	});
}

function getProperyOneData() {
	$("#reports").click(function() {
		$(".modalSpace1").load("/admin/manageReport", function() {
			getPaymentReports();
		});
	});
}

function addingValueToCart(data) {
	
	$("#PROPERTIE-1").unbind("click");
	$("#PROPERTIE-1").click(function() {
		$(".modalSpace1").load("/admin/manageReport", function() {
			$.ajax({
				url : "getTxnByproperty_Ajax",
				data : {
					id : 'PROPERTIE-1'
				},
				contentType : 'application/json',
				success : function(response) {
					console.log(JSON.stringify(response));
					loadPaymentTable(response);
				},
				error : function(xhr, status, error) {
					alert("Something went wrong, please try again!........");
				}
			})
		});
	});

	$("#PROPERTIE-2").unbind("click");
	$("#PROPERTIE-2").click(function() {
		$(".modalSpace1").load("/admin/manageReport", function() {
			$.ajax({
				url : "getTxnByproperty_Ajax",
				data : {
					id : 'PROPERTIE-2'
				},
				contentType : 'application/json',
				success : function(response) {
					console.log(JSON.stringify(response));
					loadPaymentTable(response);
				},
				error : function(xhr, status, error) {
					alert("Something went wrong, please try again!........");
				}
			})
		});
	});
	
	$("#PROPERTIE-3").unbind("click");
	$("#PROPERTIE-3").click(function() {
		$(".modalSpace1").load("/admin/manageReport", function() {
			$.ajax({
				url : "getTxnByproperty_Ajax",
				data : {
					id : 'PROPERTIE-3'
				},
				contentType : 'application/json',
				success : function(response) {
					console.log(JSON.stringify(response));
					loadPaymentTable(response);
				},
				error : function(xhr, status, error) {
					alert("Something went wrong, please try again!........");
				}
			})
		});
	});
	
	$("#PROPERTIE-4").unbind("click");
	$("#PROPERTIE-4").click(function() {
		$(".modalSpace1").load("/admin/manageReport", function() {
			$.ajax({
				url : "getTxnByproperty_Ajax",
				data : {
					id : 'PROPERTIE-4'
				},
				contentType : 'application/json',
				success : function(response) {
					console.log(JSON.stringify(response));
					loadPaymentTable(response);
				},
				error : function(xhr, status, error) {
					alert("Something went wrong, please try again!........");
				}
			})
		});
	});
	
	$("#PROPERTIE-5").unbind("click");
	$("#PROPERTIE-5").click(function() {
		$(".modalSpace1").load("/admin/manageReport", function() {
			$.ajax({
				url : "getTxnByproperty_Ajax",
				data : {
					id : 'PROPERTIE-5'
				},
				contentType : 'application/json',
				success : function(response) {
					console.log(JSON.stringify(response));
					loadPaymentTable(response);
				},
				error : function(xhr, status, error) {
					alert("Something went wrong, please try again!........");
				}
			})
		});
	});
	
	$("#PROPERTIE-6").unbind("click");
	$("#PROPERTIE-6").click(function() {
		$(".modalSpace1").load("/admin/manageReport", function() {
			$.ajax({
				url : "getTxnByproperty_Ajax",
				data : {
					id : 'PROPERTIE-6'
				},
				contentType : 'application/json',
				success : function(response) {
					console.log(JSON.stringify(response));
					loadPaymentTable(response);
				},
				error : function(xhr, status, error) {
					alert("Something went wrong, please try again!........");
				}
			})
		});
	});
	
	$("#PROPERTIE-7").unbind("click");
	$("#PROPERTIE-7").click(function() {
		$(".modalSpace1").load("/admin/manageReport", function() {
			$.ajax({
				url : "getTxnByproperty_Ajax",
				data : {
					id : 'PROPERTIE-7'
				},
				contentType : 'application/json',
				success : function(response) {
					console.log(JSON.stringify(response));
					loadPaymentTable(response);
				},
				error : function(xhr, status, error) {
					alert("Something went wrong, please try again!........");
				}
			})
		});
	});
	
	$("#PROPERTIE-8").unbind("click");
	$("#PROPERTIE-8").click(function() {
		$(".modalSpace1").load("/admin/manageReport", function() {
			$.ajax({
				url : "getTxnByproperty_Ajax",
				data : {
					id : 'PROPERTIE-8'
				},
				contentType : 'application/json',
				success : function(response) {
					console.log(JSON.stringify(response));
					loadPaymentTable(response);
				},
				error : function(xhr, status, error) {
					alert("Something went wrong, please try again!........");
				}
			})
		});
	});
	
	
	
	var total1,remaining1,booked1,total2,remaining2,booked2,total3,remaining3,booked3,total4,remaining4,booked4;
	var total5,remaining5,booked5,total6,remaining6,booked6,total7,remaining7,booked7,total8,remaining8,booked8;
	
	 total1=Number(0); remaining1=Number(0); booked1=Number(0);
	 total2=Number(0); remaining2=Number(0); booked2=Number(0);
	 total3=Number(0); remaining3=Number(0); booked3=Number(0);
	 total4=Number(0); remaining4=Number(0); booked4=Number(0);
	 total5=Number(0); remaining5=Number(0); booked5=Number(0);
	 total6=Number(0); remaining6=Number(0); booked6=Number(0);
	 total7=Number(0); remaining7=Number(0); booked7=Number(0);
	 total8=Number(0); remaining8=Number(0); booked8=Number(0);
	
	$.each(data, function(i, item){
		
		if(item.floorNo == 'PROPERTIE-1'){
			total1=total1+Number(parseInt(item.noOfBed));
			remaining1=remaining1+Number(parseInt(item.assignBedCount));
		}
		
		if(item.floorNo == 'PROPERTIE-2'){
			total2=total2+Number(parseInt(item.noOfBed));
			remaining2=remaining2+Number(parseInt(item.assignBedCount));
		}
		if(item.floorNo == 'PROPERTIE-3'){
			total3=total3+Number(parseInt(item.noOfBed));
			remaining3=remaining3+Number(parseInt(item.assignBedCount));
		}
		if(item.floorNo == 'PROPERTIE-4'){
			total4=total4+Number(parseInt(item.noOfBed));
			remaining4=remaining4+Number(parseInt(item.assignBedCount));
		}
		if(item.floorNo == 'PROPERTIE-5'){
			total5=total5+Number(parseInt(item.noOfBed));
			remaining5=remaining5+Number(parseInt(item.assignBedCount));
		}
		if(item.floorNo == 'PROPERTIE-6'){
			total6=total6+Number(parseInt(item.noOfBed));
			remaining6=remaining6+Number(parseInt(item.assignBedCount));
		}
		if(item.floorNo == 'PROPERTIE-7'){
			total7=total7+Number(parseInt(item.noOfBed));
			remaining7=remaining7+Number(parseInt(item.assignBedCount));
		}
		if(item.floorNo == 'PROPERTIE-8'){
			total8=total8+Number(parseInt(item.noOfBed));
			remaining8=remaining8+Number(parseInt(item.assignBedCount));
		}
		
		
	});
	$('#booked1').html(total1 - remaining1);
	$('#remaining1').html(remaining1);
	$('#booked2').html(total2 - remaining2);
	$('#remaining2').html(remaining2);
	$('#booked3').html(total3 - remaining3);
	$('#remaining3').html(remaining3);
	$('#booked4').html(total4 - remaining4);
	$('#remaining4').html(remaining4);
	$('#booked5').html(total5 - remaining5);
	$('#remaining5').html(remaining5);
	$('#booked6').html(total6 - remaining6);
	$('#remaining6').html(remaining6);
	$('#booked7').html(total7 - remaining7);
	$('#remaining7').html(remaining7);
	$('#booked8').html(total8 - remaining8);
	$('#remaining8').html(remaining8);
		
}