package com.parking.controller;

import java.util.List;
import java.util.Objects;

import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;

import com.parking.model.User;
import com.parking.request.UserinfoClientPojo;
import com.parking.service.UserService;

@Controller
public class UserController {

	@Autowired
	private UserService userService;


	@RequestMapping(value = "/home")
	public String adminHome() {
		return "commons/home";
	}
	

	@RequestMapping("/adminDashboard")
	public String dashboard() {
		return "admin/dashboard";
	}

	@RequestMapping("/addUser")
	public String addUserModal() {
		return "admin/modal/addUser";
	}

	@RequestMapping("/manageusers")
	public String manageModal() {
		return "admin/Manageuser";
	}

	@RequestMapping("/updateUser")
	public String updateUser() {
		return "admin/modal/updateUser";
	}

	@RequestMapping(value = "/createUser_Ajax", method = RequestMethod.POST)
	public ResponseEntity<?> createUser(@Valid @RequestBody UserinfoClientPojo user) {
	    user.setEnabled(0);
	    
	    User userinstance = userService.saveUserData(user);
	    
	    if (Objects.nonNull(userinstance)) {
	        return new ResponseEntity<>(userinstance, HttpStatus.OK);
	    } else {
	        return new ResponseEntity<>("Not saved", HttpStatus.BAD_REQUEST);
	    }
	}
	
	@RequestMapping("/getAllUsers")
	public ResponseEntity<?> getAllUsers() {
		List<User> users = userService.findAllUsers();
		if (Objects.nonNull(users)) {
			return new ResponseEntity<List<User>>(users, HttpStatus.OK);
		} else {
			return new ResponseEntity<String>("Not save", HttpStatus.BAD_REQUEST);
		}
	}
	
	@RequestMapping(value = "/getUserById_Ajax", method = RequestMethod.GET)
	public ResponseEntity<?> getUser(@RequestParam("id") String id) {
		
		UserinfoClientPojo clientData = new UserinfoClientPojo();
		clientData.setIds(id);
		User userinstance = userService.getUserById(clientData);
		if (Objects.nonNull(userinstance)) {
			return new ResponseEntity<User>(userinstance, HttpStatus.OK);
		} else {
			return new ResponseEntity<String>("Not save", HttpStatus.BAD_REQUEST);
		}

	}
	
	@RequestMapping(value = "/updateuser_Ajax", method = RequestMethod.POST)
	public ResponseEntity<?> updateUser(@RequestBody UserinfoClientPojo clientData) throws Exception {

		
	    // Assuming the user ID comes with the data
	    String userId = clientData.getIds();
	    if (userId == null) {
	        return new ResponseEntity<String>("User ID is missing", HttpStatus.BAD_REQUEST);
	    }

	    User userInstance = userService.updateUser(clientData);

	    if (Objects.nonNull(userInstance)) {
	        return new ResponseEntity<User>(userInstance, HttpStatus.OK);
	    } else {
	        return new ResponseEntity<String>("Not saved", HttpStatus.BAD_REQUEST);
	    }
	}


	@RequestMapping(value = "/deleteUser_Ajax", method = RequestMethod.GET)
	public ResponseEntity<?> deleteUser(@RequestParam("id") String id) {

		UserinfoClientPojo clientData = new UserinfoClientPojo();
		clientData.setIds(id);
		if (userService.deleteUser(clientData)) {
			return new ResponseEntity<Boolean>(true, HttpStatus.OK);
		} else {
			throw new ResponseStatusException(HttpStatus.NOT_FOUND, "No User availabe in this ID");
		}
		
	}
	
}
