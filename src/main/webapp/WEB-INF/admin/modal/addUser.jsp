<div id="addUser" class="modal fade" role="dialog">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <!-- Modal Header -->
            <div class="modal-header">
                <h4 class="modal-title">Add User</h4>
                <button type="button" class="close" data-dismiss="modal">&times;</button>
            </div>

            <!-- Form -->
            <form class="form-horizontal" role="form" onsubmit="return false" autocomplete="off">
                <div class="modal-body">
                    
                    <!-- Row 1: Username & First Name -->
                    <div class="row">
                        <div class="col-sm-6">
                            <label class="control-label required">User Name: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="text" id="userName" />
                        </div>
                        <div class="col-sm-6">
                            <label class="control-label required">First Name: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="text" id="fname" />
                        </div>
                    </div>

                    <!-- Row 2: Middle Name & Last Name -->
                    <div class="row mt-3">
                        <div class="col-sm-6">
                            <label class="control-label">Middle Name:</label>
                            <input class="form-control" type="text" id="middleName" />
                        </div>
                        <div class="col-sm-6">
                            <label class="control-label required">Last Name: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="text" id="lname" />
                        </div>
                    </div>

                    <!-- Row 3: Email & Password -->
                    <div class="row mt-3">
                        <div class="col-sm-6">
                            <label class="control-label required">Email: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="email" id="email" />
                        </div>
                        <div class="col-sm-6">
                            <label class="control-label required">Password: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="password" id="passworddata" />
                        </div>
                    </div>

                    <!-- Row 4: Role & Date of Birth -->
                    <div class="row mt-3">
                        <div class="col-sm-6">
                            <label class="control-label required">Role: <span class="w3l-star">*</span></label>
                            <select class="form-control"  disabled>
                                <option value="USER" id="role1" selected>USER</option>
                            </select>
                        </div>
                        <div class="col-sm-6">
                            <label class="control-label">Date of Birth:</label>
                            <input class="form-control" type="date" id="dob" />
                        </div>
                    </div>

                    <!-- Row 5: Mobile & Gender -->
                    <div class="row mt-3">
                        <div class="col-sm-6">
                            <label class="control-label required">Mobile: <span class="w3l-star">*</span></label>
                            <input class="form-control" type="number" id="mobile" />
                        </div>
                        <div class="col-sm-6">
                            <label class="control-label required">Gender: <span class="w3l-star">*</span></label>
                            <select class="form-control" id="gender">
                                <option value="">Select Gender</option>
                                <option value="MALE">MALE</option>
                                <option value="FEMALE">FEMALE</option>
                            </select>
                        </div>
                    </div>

                </div>

                <!-- Modal Footer -->
                <div class="modal-footer">
                    <button type="submit" id="btnSave" class="btn btn-primary">Submit</button>
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                </div>
            </form>
        </div>
    </div>
</div>
<script type="text/javascript">

function addUserValidation() {
	if ($("#userName").val() == "") {
	    alert("Please Provide Your User Name");
	    return false;
	  }

	if ($("#fname ").val() == "") {
	    alert("Please Provide Your First Name");
	    return false;
	  }
	  
    if ($("#middleName ").val() == "") {
	    alert("Please Provide Your Middle Name");
	    return false;
	  }

	if ($("#lname").val() == "") {
	    alert("Please Provide Your Last Name");
	    return false;
	  }
	  
    if ($("#email").val() == "" || validateEmail(email)) {
	    alert("Please Provide Your E-Mail");
	   return false;
	  }
	  

     if ($("#passworddata").val() == "") {
	    alert("Please Provide Your Password ");
	   return false;
	 }
	 
	 if ($("#role1").val() == "") {
	    return false;
	  }
	
	 
	 if ($("#dob").val() == "") {
	     alert("Please Provide Your Date Of Birth ");
	    return false;
	  }
	  
	  if ($("#mobile").val() == "") {
	       alert("Please Provide Your Mobile No. ");
	      return false;
	  }
     
	  if ($("#gender").val() == "Select Gender") {
	      alert("Please Select Gender");
	     return false;
	   }
	  return true;
}

//Email validation
function validateEmail(email) {
    var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/; 
    return emailRegex.test(email);
}

      
</script>