<div class="container mt-4">
    <div class="card shadow-lg rounded p-4 bg-light">
        <div class="row align-items-center">
            <div class="col-md-1 text-center">
                <img src="/assets/img/profile.jpg" class="img-fluid rounded-circle" alt="Admin" width="60">
            </div>
            <div class="col-md-11">
                <h4 class="mb-0">Welcome, <span class="text-primary">Souvik</span> </h4>
                <p class="text-muted mb-0">You have full access to Manage Slots, bookings, and users.</p>
				
            </div>
        </div>
    </div>
</div>
<div class="container mt-4">
    <div class="row">
  
      <!-- Users Card -->
      <div class="col-md-4">
        <div class="card text-white bg-primary mb-3">
          <div class="card-body d-flex align-items-center justify-content-between">
            <div>
              <h5 class="card-title text-white ">Total Users</h5>
              <h3 id="userCount">0</h3>
            </div>
            <i class="fas fa-users fa-3x"></i>
          </div>
        </div>
      </div>
  
      <!-- Rooms Card -->
      <div class="col-md-4">
        <div class="card text-white bg-success mb-3">
          <div class="card-body d-flex align-items-center justify-content-between">
            <div>
              <h5 class="card-title">Total Parking Slots</h5>
              <h3 id="roomCount">0</h3>
            </div>
           <i class="fas fa-parking fa-3x"></i>
          </div>
        </div>
      </div>
  
      <!-- Bookings Card -->
      <div class="col-md-4">
        <div class="card text-white bg-warning mb-3">
          <div class="card-body d-flex align-items-center justify-content-between">
            <div>
              <h5 class="card-title">Total Bookings</h5>
              <h3 id="bookingCount">0</h3>
            </div>
            <i class="fas fa-calendar-check fa-3x"></i>
          </div>
        </div>
      </div>
  
    </div>
  </div>
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>

<script>
$(document).ready(function() {
    $.get("/getAllUsers", function(users) {
        $("#userCount").text(users.length);
    });

    $.get("/getAllParking", function(rooms) {
        $("#roomCount").text(rooms.length);
    });

    $.get("/getAllBookings", function(bookings) {
        $("#bookingCount").text(bookings.length);
    });
});

</script>

<!-- Add styles for seats -->
<style>
.seat {
    display: inline-block;
    width: 60px;
    height: 60px;
    margin: 10px;
    text-align: center;
    line-height: 60px;
    border-radius: 10px;
    cursor: pointer;
    font-size: 30px;
}

.seat.available {
    background-color: #28a745;  /* Green for available rooms */
    color: white;
}

.seat.booked {
    background-color: #6c757d;  /* Grey for booked rooms */
    color: white;
}

.seat.selected {
    background-color: rgb(27, 27, 30);
    color: white;
}
</style>