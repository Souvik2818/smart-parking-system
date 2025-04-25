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
            '<td>' + item.type + '</td>' +
            '<td>' + item.price + '</td>' +
            '<td>' +
                '<button class="btn btn-primary btn-sm rounded-pill px-3 shadow-sm book_now_btn" data-id="' + item.slotId + '">' +
                '<i class="fa fa-car mr-1"></i> Book Now</button>' +
            '</td>' +
        '</tr>';
        sl++;
    });

    if (table) table.destroy();
    $("#slotList tbody").html(tableHTML);
    table = $('#slotList').DataTable();

    $(".book_now_btn").unbind("click").click(function () {
        let slotId = $(this).data("id");
        bookSlot(slotId);
    });
}

function bookSlot(slotId) {
    // You can show a modal or redirect to booking
    alert("Book slot ID: " + slotId);

    // Example: Load a booking modal dynamically
    $(".modalSpace").load("/bookSlotForm?id=" + slotId, function () {
        $("#bookSlotModal").modal();
    });
}

$(document).ready(function () {
    getSlotData();
});
