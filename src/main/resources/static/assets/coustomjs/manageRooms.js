var table ,selectedRoom;
$(".room").click(function(){
	$(".modalSpace").load("/admin/room", function(){
		$("#addroom").modal();
		getAllFloorData();
		$("#btnSave").click(function() {
			if(roomValidation()){
				saveRoom();
			}
				
		});
	});
});
function getRoomData() {
	$.ajax({
		url : "/getAllRooms",
		success : function(response) {
			console.log(JSON.stringify(response));
			generateRoomTable(response);
		}
	});
}

function generateRoomTable(roomJson) {
	loadRoomTable(roomJson);
}

function loadRoomTable(roomJson) {
	var tableHTML = "";
	var sl=1; 
	$.each(roomJson, function(i, item){
	
		tableHTML += '<tr>'+
						'<td>'+sl+'</td>'+
						'<td>'+item.roomNo+'</td>'+
						'<td>'+item.accommodation+'</td>'+
						'<td>'+item.floor.floorNo+'-'+item.floor.floorName+'</td>'+
						'<td>'+item.assignBedCount+'</td>';
		
								if (item.assignBedCount == 0) {

							tableHTML += '<td>'
									+'BOOKED'
									+ '</td>'
						} else {

							tableHTML += '<td>'
									+ 'FREE'
									+ '</td>'
						}
						
				tableHTML +='<td>'+item.roomCharge+'</td>'+
						/*'<td>'+item.type+'</td>'+	*/
						'<td><a href="javascript:" title="Edit" class="text-warning us_edit_btn" data_id="'+item.id+'"><i class="fa fa-edit"></i></a> &nbsp;&nbsp;&nbsp;'+		
						'<a href="javascript:" title="Delete" class="text-warning  us_delete_btn" data_id="'+item.id+'"><i class="fa fa-trash"></i></a>'+
						'</td>'+
					'</tr>';
		sl=sl+1;
	});
	
	if(table)
		table.destroy();
	$("#roomList tbody").html(tableHTML);
	table = $('#roomList').DataTable();
	
	$(".us_edit_btn").unbind("click");
	$(".us_edit_btn").click(function(){openUpdateRoomModal(this);});
	
	$(".us_delete_btn").unbind("click");
	$(".us_delete_btn").click(function(){deleteRoom(this);});
}

function openUpdateRoomModal(obj){
	$(".modalSpace").load("/updateRoom", function(){
		getRoomDetails($(obj).attr('data_id'));
		getAllFloorData();
		$("#updateRoom").modal();
		$("#submit_upd_Btn").click(function() {
			if(roomValidation()){
				updateRoom();
			}
		});
	});
}


function deleteRoom(obj) {
	var us_id = $(obj).attr("data_id");
	if(!confirm("Are you sure to delete room with code : "+us_id+"?"))
		return false;
		
	$.ajax({
		url : "deleteRoom_Ajax",
		data : {
			id : us_id
		},
		contentType : 'application/json',
		success : function(response) {
			alert("Room Deleted Successfully, Thank You...");
			getRoomData();
		},
		error : function(xhr, status, error) {
			alert("Something went wrong, please try again!........");
		}
	})
}

function getAllFloorData() {
	$.ajax({
		url : "/getAllFloors",
		success : function(response) {
			console.log(JSON.stringify(response));
			var dropDownHTML = "<option vlaue=''>Select Floor</option>";
			$.each(response, function(i, item){
				dropDownHTML += "<option value='"+item.id+"'>"+item.floorNo+'-'+item.floorName+"</option>";
			});
			$("#onFloor").html(dropDownHTML);
		}
	});
}
function updateRoom() {

	var reqData = {
			roomNo : $("#roomNo").val(),//
			accommodation : $("#accommodation").val(),//
			onFloor : $("#onFloor").val(),//
			noOfBed : $("#noOfBed").val(),//
			status : $("#status").val(),//
			roomCharge : $("#roomCharge").val(),//
			type : $("#type").val(),//
			facility : $("#facility").val()
			
		}
		$.ajax({
			type : "PUT",
			url : "/updateroom_Ajax?id="+ selectedRoom.id,
			cache : false,
			dataType : "json",
			data : JSON.stringify(reqData),
			contentType : 'application/json',
			success : function(response) {
				alert("Room Update Successfully, Thank You...");
				$("#updateRoom").modal("hide");
				getRoomData();
			},
			error : function(xhr, status, error) {
				alert('Room Not update Sucessfully');
				$("#updateRoom").modal("hide");
			}
		})
}
function getRoomDetails(roomId){
	$.ajax({
		type : "GET",
		url : "getRoomById_Ajax",
		data : {
			id : roomId
		},
		contentType : 'application/json',
		success : function(response) {
			console.log(JSON.stringify(response));
		selectedRoom = response;
			$('#roomNo').val(response.roomNo);
			$('#roomName').val(response.roomName);
			$('#accommodation').val(response.accommodation);
			$('#onFloor').val(response.floor.floorName);
			$('#noOfBed').val(response.noOfBed);
			$('#status').val(response.status);
			$('#roomCharge').val(response.roomCharge);
			$('#type').val(response.type);
			$('#facility').val(response.facility);
			
		},
		error : function(xhr, status, error) {
			alert("No Room Available in this id");
		}
	})
}


function saveRoom() {
	var reqData = {
			roomNo : $("#roomNo").val(),//
			roomName : $("#roomName").val(),//
			accommodation : $("#accommodation").val(),//
			onFloor : $("#onFloor").val(),//
			noOfBed : $("#noOfBed").val(),//
			status : $("#status").val(),//
			roomCharge : $("#roomCharge").val(),//
			type : $("#type").val(),//
			facility : $("#facility").val(),//
		}
		$.ajax({
			type : "POST",
			url : "/createRoom_Ajax",
			cache : false,
			dataType : "json",
			data : JSON.stringify(reqData),
			contentType : 'application/json',
			success : function(response) {
				if(JSON.stringify(response).indexOf("error") > 0) {
					alert(response.error, "error");
					$("#addroom").modal("hide");
				} else {
					alert("Room Added Successfully.");
					console.log(JSON.stringify(response));
					$("#addroom").modal("hide");
				}
				getRoomData();
			},
			error : function(xhr, status, error) {
				alert('Room Not Add Sucessfully');
				$("#addroom").modal("hide");
				getRoomData()
			}
		})
}

function roomValidation() {
	
	if ($("#roomNo").val() == "") {
	    alert("Please Provide Room Number");
	    return false;
	  }

	if ($("#accommodation").val() == "") {
	    alert("Please Provide Accommodation");
	    return false;
	  }
	
	if ($("#onFloor").val() == "") {
	    alert("Please Select On Properties");
	    return false;
	  }
	
	if ($("#noOfBed").val() == "") {
	    alert("Please Provide Beds");
	    return false;
	  }
	
	if ($("#status").val() == "") {
	    alert("Please Select Status");
	    return false;
	  }

	  return true;
}
