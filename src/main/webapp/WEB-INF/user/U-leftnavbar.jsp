<div class="sidebar sidebar-style-2">
	<div class="sidebar-wrapper scrollbar scrollbar-inner">
		<div class="sidebar-content">
			<div class="user">
				<div class="avatar-sm float-left mr-2">
					<img src="../assets/img/profile.jpg" alt="..."
						class="avatar-img rounded-circle">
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
			<ul class="nav nav-primary">
				<li class="nav-item active"><a href="/home"> <i
						class="fas fa-home"></i>
						<p>Dashboard</p>
				</a></li>
				
				<li class="nav-item"><a href=""> <i class="fas fa-boxes"></i>
						<p>BOOKING</p>
				</a></li>
			
			</ul>
		</div>
	</div>
</div>

<script>
			$(document).ready(function () {
				let userName = localStorage.getItem("userName");
				let userRole = localStorage.getItem("role");

				if (userName) {
					$("#profileUserName").text(userName);
				}
				if (userRole) {
					$("#profileUserRole").text(userRole);
				}
			});
		</script>
