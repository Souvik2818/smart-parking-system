package com.parking.service;

import java.util.List;

import org.springframework.http.ResponseEntity;

import com.parking.model.User;
import com.parking.request.UserinfoClientPojo;

public interface UserService {

User saveUserData(UserinfoClientPojo userPojo);
	
	List<User> findAllUsers();
	
	User getUserById(UserinfoClientPojo userPojo);
	
	User updateUser(UserinfoClientPojo userPojo);
	
	boolean deleteUser(UserinfoClientPojo userPojo);
	
	ResponseEntity<?> validateUser(UserinfoClientPojo userPojo);
	
}
