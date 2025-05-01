$(document).ready(function () {
    const userId = localStorage.getItem('userId');
    if (!userId) {
        alert("User not logged in or userId missing in localStorage.");
        return;
    }

    loadBookingHistory(userId);
});

function loadBookingHistory(userId) {
    $.ajax({
        type: "GET",
        url: `/getBookingById_Ajax/${userId}`,  // assuming REST-style endpoint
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
    const tbody = $("#bookingHistoryTable");
    tbody.empty();

    if (data.length === 0) {
        tbody.append(`<tr><td colspan="9">No booking records found for this user.</td></tr>`);
        return;
    }

    data.forEach((item, index) => {
        const row = `
            <tr>
                <td>${item.Id}</td>
                <td>${index + 1}</td>
                <td>${item.vehicleNumber}</td>
                <td>${item.vehicleType}</td>
                <td>${item.checkInTime}</td>
                <td>${item.checkOutTime}</td>
                <td>${item.status}</td>
                <td>${item.paymentAmount}</td>
                <td>${item.slotNumber}</td>
            </tr>
        `;
        tbody.append(row);
    });
}
