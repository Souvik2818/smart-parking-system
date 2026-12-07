var table;

function loadUserWiseBookingHistory() {
    const userId = localStorage.getItem('userId');
    if (!userId) {
        alert("User not logged in or userId missing in localStorage.");
        return;
    }

    $.ajax({
        type: "GET",
        url: "/getBookingByuserId_Ajax",
        data: { id: userId },
        contentType: "application/json",
        success: function (response) {
            populateBookingTable(response);
        },
        error: function (xhr, status, error) {
            console.error("Error fetching booking history:", error);
            alert("Failed to load booking history. Please try again.");
        }
    });
}

function populateBookingTable(data) {
    var tableHTML = "";
    var sl = 1;

    $.each(data, function (i, item) {
        tableHTML += '<tr>' +
            '<td>' + sl + '</td>' +
            '<td>' + item.bookingId + '</td>' +
            '<td>' + item.vehicleNumber + '</td>' +
            '<td>' + item.vehicleType + '</td>' +
            '<td>' + item.vehicleCategory + '</td>' +
            '<td>' + item.checkInTime + '</td>' +
            '<td>' + item.checkOutTime + '</td>' +
            '<td>' + item.slotNumber + '</td>' +
            '<td>' + generateCancelButton(item) + '</td>' +
            '</tr>';
        sl++;
    });

    if (table) table.destroy(); // if using DataTables
    $("#bookingHistoryTable tbody").html(tableHTML);
}

function generateCancelButton(item) {
    if (item.status === "Booked") {
        return `<a href="/admin/bookings/invoice/${item.bookingId}" class="btn btn-sm btn-success">
                    Download Invoice
                </a>`;
    } else {
        return ''; // No button for other statuses
    }
}
