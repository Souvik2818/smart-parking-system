package com.parkingservice;

import java.util.List;

import com.parking.model.User;
import com.parking.request.UserinfoClientPojo;

public interface UserService {

	User saveUserData(UserinfoClientPojo userPojo);
	
	List<User> findAllUsers();
	
	User getUserById(UserinfoClientPojo userPojo);
	
	User updateUser(UserinfoClientPojo userPojo);
	
	boolean deleteUser(UserinfoClientPojo userPojo);
	
	
}
