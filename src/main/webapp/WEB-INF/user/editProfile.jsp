<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title>Edit Profile</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0, shrink-to-fit=no" />

    <style>
        .profile-picture {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 50%;
        }

        .form-group {
            margin-bottom: 1rem;
        }
    </style>
</head>

<body>
    <div class="container-xl px-4 mt-4">
        <hr class="mt-0 mb-4">
        <div class="row">
            <div class="col-xl-4">
                <!-- Profile picture card-->
                <div class="card mb-4 mb-xl-0">
                    <div class="toast-container position-fixed bottom-0 end-0 p-3">
                        <div id="successToast" class="toast align-items-center text-white bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true">
                            <div class="d-flex">
                                <div class="toast-body">Profile updated successfully!</div>
                                <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                            </div>
                        </div>
                    </div>
                    <div class="card-header">Profile Picture</div>
                    <div class="card-body text-center">
                        <img id="userProfileImage" src="" alt="Profile Picture" class="profile-picture mb-3">
                        <div class="small font-italic text-muted mb-4">JPG or PNG no larger than 5 MB</div>
                        <input type="file" id="profilePicture" class="form-control" name="profilePicture" accept="image/*">
                    </div>
                </div>
            </div>

            <div class="col-xl-8">
                <!-- Account details card-->
                <div class="card mb-4">
                    <div class="card-header">Account Details</div>
                    <div class="card-body">
                        <form>
                            <!-- Username -->
                            <div class="mb-3">
                                <label class="small mb-1" for="inputUsername">Username (how your name will appear to other users)</label>
                                <input class="form-control" id="userName" type="text" placeholder="Enter your username" value="username">
                            </div>

                            <!-- Name Row -->
                            <div class="row gx-3 mb-3">
                                <div class="col-md-4">
                                    <label class="small mb-1" for="inputFirstName">First name</label>
                                    <input class="form-control" id="inputFirstName" type="text" placeholder="Enter your first name" value="Valerie">
                                </div>
                                <div class="col-md-4">
                                    <label class="small mb-1" for="inputMiddleName">Middle name</label>
                                    <input class="form-control" id="inputMiddleName" type="text" placeholder="Enter your middle name">
                                </div>
                                <div class="col-md-4">
                                    <label class="small mb-1" for="inputLastName">Last name</label>
                                    <input class="form-control" id="inputLastName" type="text" placeholder="Enter your last name" value="Luna">
                                </div>
                            </div>

                            <!-- Email -->
                            <div class="mb-3">
                                <label class="small mb-1" for="inputEmailAddress">Email address</label>
                                <input class="form-control" id="userEmail" type="email" placeholder="Enter your email address" value="name@example.com">
                            </div>

                            <!-- Other Details -->
                            <div class="row gx-3 mb-3">
                                <div class="col-md-6">
                                    <label class="small mb-1" for="inputPhone">Mobile Number</label>
                                    <input class="form-control" id="mobileno" type="tel" placeholder="Enter your phone number" value="555-123-4567">
                                </div>
                                <div class="col-md-6">
                                    <label class="small mb-1" for="dateofbirth">Date Of Birth</label>
                                    <input class="form-control" id="dob" type="text" name="birthday" placeholder="Enter your DOB" value="06/10/1988">
                                </div>
                            </div>

                            <!-- Gender and Role -->
                            <div class="row gx-3 mb-3">
                                <div class="col-md-6">
                                    <label class="small mb-1" for="gender">Gender</label>
                                    <select class="form-control" id="gender">
                                        <option selected disabled>Select your gender</option>
                                        <option value="male">Male</option>
                                        <option value="female">Female</option>
                                        <option value="other">Other</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="small mb-1" for="userRole">Role</label>
                                    <input class="form-control" id="userRole" type="text" value="User" disabled>
                                </div>
                            </div>

                            <!-- Submit Button -->
                            <button class="btn btn-primary" id="ProfileSubmit" type="button">Save changes</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
		
    </div>


</body>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>

    $(document).ready(function () {
        $("#ProfileSubmit").click(function () {
            alert("Button clicked");

            const userId = localStorage.getItem("userId");
            if (!userId) {
                alert("User ID not found.");
                return;
            }

            const profilePath = "/assets/img/" + $("#profilePicture").val().split("\\").pop();

            var reqData = {
                ids: userId,
                userName: $("#userName").val(),
                email: $("#userEmail").val(),
                mobile: $("#mobileno").val(),
				firstName: $("#inputFirstName").val(),
				lastName: $("#inputLastName").val(),
				dob: $("#dob").val(),
				middleName: $("#inputMiddleName").val(),
				role:"USER",
				gender: $("#gender").val(),
                profilePicturePath: profilePath
            };
            console.log(reqData);
            $.ajax({
                type: "POST",
                url: "/updateuser_Ajax",
                cache: false,
                dataType: "text",
                data: JSON.stringify(reqData),
                contentType: 'application/json',
                success: function (response) {
                    const toast = new bootstrap.Toast(document.getElementById("successToast"));
                    toast.show();
                    if (profilePath) {
                        $("#userProfileImage").attr("src", profilePath);
                    }

                    alert("Profile updated successfully!");
                },
                error: function (xhr, status, error) {
                    alert("Error updating profile: " + error);
                }
            });
        });
    });

</script>

</html>