var table, selectedSlot;

function addSlot() {
    $(".modalSpace").load("/addSlot", function() {
        $("#addSlot").modal();
        $("#btnSaveSlot").click(function() {
            saveSlot();
        });
    });
}

function getSlotData() {
    $.ajax({
        url: "/getAllParking",
        success: function(response) {
            console.log(JSON.stringify(response));
            generateSlotTable(response);
        }
    });
}

function generateSlotTable(slotJson) {
    loadSlotTable(slotJson);
    console.log(slotJson);
}

function loadSlotTable(slotJson) {
    var tableHTML = "";
    var sl = 1;
    $.each(slotJson, function(i, item) {
        tableHTML += '<tr>' +
            '<td>' + sl + '</td>' +
			'<td>' + item.slotId + '</td>' +
            '<td>' + item.slotNumber + '</td>' +
            '<td>' + item.location + '</td>' +
            '<td>' + item.status + '</td>' +
			'<td>' + item.vehicleType + '</td>' +
			'<td>' + item.vehicleCategory + '</td>' +
			'<td>' + item.price + '</td>' +
            '<td><a href="javascript:" title="Edit" class="text-warning slot_edit_btn" data_id="' + item.slotId + '"><i class="fa fa-edit"></i></a> &nbsp;&nbsp;&nbsp;' +
            '<a href="javascript:" title="Delete" class="text-danger slot_delete_btn" data_id="' + item.slotId + '"><i class="fa fa-trash"></i></a>' +
            '</td>' +
            '</tr>';
        sl++;
    });

    if (table)
        table.destroy();

    $("#slotList tbody").html(tableHTML);
    table = $('#slotList').DataTable();

    $(".slot_edit_btn").unbind("click").click(function() {
        openUpdateSlotModal(this);
    });

    $(".slot_delete_btn").unbind("click").click(function() {
        deleteSlot(this);
    });
}

function openUpdateSlotModal(obj) {
    $(".modalSpace").load("/updateSlot", function() {
        getSlotDetails($(obj).attr('data_id'));
        $("#updateSlot").modal();
        $("#btnUpdateSlot").click(function() {
            alert("you clicked update...");
            updateSlot();
        });
    });
}

function deleteSlot(obj) {
    var slotId = $(obj).attr("data_id");
    if (!confirm("Are you sure to delete slot with ID: " + slotId + "?"))
        return false;

    $.ajax({
        url: "/deleteParking_Ajax",
        data: { id: slotId },
        contentType: 'application/json',
        success: function(response) {
            $(obj).closest('tr').remove();
            alert("Slot Deleted Successfully.");
            getSlotData();
        },
        error: function(xhr, status, error) {
            alert("Something went wrong, please try again.");
        }
    });
}

function updateSlot() {
    var reqData = {
		slot_ids: selectedSlot.slotId, 
        slotNumber: $("#editSlotNumber").val(),
		location: $("#editLocation").val(),
		status: $("#editStatus").val(),
		vehicleCategory: $("#editCategory").val(),
		vehicleType: $("#editType").val(),
		price: $("#editPrice").val()
        
    };
        console.log(reqData);
    $.ajax({
        type: "PUT",
        url: "/updateParking_Ajax?id=" + selectedSlot.slotId,
        data: JSON.stringify(reqData),
        contentType: 'application/json',
        success: function(response) {
            alert("Slot Updated Successfully.");
            $("#updateSlot").modal("hide");
            getSlotData();
        },
        error: function(xhr, status, error) {
            alert("Error: " + (xhr.responseJSON?.error || "An error occurred. Please try again."));
        }
    });
}

function getSlotDetails(slotId) {
    $.ajax({
        type: "GET",
        url: "/getParkingById_Ajax",
        data: { id: slotId },
        contentType: 'application/json',
        success: function(response) {
            selectedSlot = response;
            $('#slotNumber').val(response.slotNumber);
			$('#location').val(response.location);
			$('#status').val(response.status);
			$('#vehicleCategory').val(response.vehicleCategory);
			$('#vehicleType').val(response.vehicleType);
			$('#price').val(response.price);

        },
        error: function(xhr, status, error) {
            alert("No Slot Available with this ID");
        }
    });
}

function saveSlot() {
	var reqData = {
	    slotNumber: $("#slotNumber").val(),
	    location: $("#location").val(), 
	    status: $("#status").val(),
	    vehicleCategory: $("#editCategory").val(),   // <-- FIXED
	    vehicleType: $("#editType").val(),           // <-- FIXED
	    price: $("#price").val()         
	};


	console.log("Payload being sent to backend:", JSON.stringify(reqData));

   
    if (!reqData.slotNumber || !reqData.location || !reqData.status || !reqData.vehicleCategory || !reqData.vehicleType || !reqData.price) {
        alert("Please fill all required fields.");
        return;
    }

    console.log("Sending data to backend:", reqData); // Debug log

    $.ajax({
        type: "POST",
        url: "/createParking",
        data: JSON.stringify(reqData),
        contentType: 'application/json',
        success: function(response) {
            alert("Slot Added Successfully.");
            $("#addSlot").modal("hide");
            getSlotData();
        },
        error: function(xhr, status, error) {
            alert("Error: " + (xhr.responseJSON?.error || "An error occurred. Please try again."));
        }
    });
}


$(document).ready(function() {
    getSlotData();
});
