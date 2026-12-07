
<div class="sidebar sidebar-style-2">
	<div class="sidebar-wrapper scrollbar scrollbar-inner">
		<div class="sidebar-content">

			<!-- User Profile Section -->
			<div class="user">
				<div class="avatar-sm float-left mr-2">
					<img src="../assets/img/profile.jpg" id="profilephoto3" alt="Profile Picture" class="avatar-img rounded-circle">
				</div>
				<div class="info">
					<a data-toggle="collapse" href="#" aria-expanded="true">
						<span>
							<span id="profileUserName">Guest</span>
							<span class="user-level" id="profileUserRole">User</span>
						</span>
					</a>
				</div>
			</div>

			<!-- Navigation Menu -->
			<ul class="nav nav-primary">

				

				<!-- View Slots -->
				<li class="nav-item" id="navViewSlots">
					<a href="#">
						<i class="fas fa-th-list"></i>
						<p>View Slots</p>
					</a>
				</li>
				
				<!-- Booking -->
				<li class="nav-item" id="navBooking">
					<a href="#">
						<i class="fas fa-boxes"></i>
						<p>Booking History</p>
					</a>
				</li>

				

			</ul>

		</div>
	</div>
</div>


<script>
			$(document).ready(function () {
				let userName = localStorage.getItem("userName");
				let userRole = localStorage.getItem("role");
				let profile=localStorage.getItem("profilePicture");

				if (userName) {
					$("#profileUserName").text(userName);
				}
				if (userRole) {
					$("#profileUserRole").text(userRole);
				}
				if (profile) {
									$("#profilephoto3").attr("src",profile);
								}
			});
		</script>
