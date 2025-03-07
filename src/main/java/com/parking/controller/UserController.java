package com.parking.controller;

import java.util.Objects;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.parking.model.User;
import com.parking.request.UserPojo;
import com.parking.service.UserService;

@Controller
public class UserController {

	@Autowired
	private UserService userService;


	@RequestMapping(value = "/home")
	public String adminHome() {
		return "commons/home";
	}
	
	@RequestMapping("/dashboard")
	public String dashboard() {
		return "admin/dashboard";
	}


	@RequestMapping(value = "/createUser", method = RequestMethod.POST)
	public ResponseEntity<?> createUser(@RequestBody UserPojo user) {
		user.setEnabled(0);
		User userinstance = userService.saveUserData(user);
		if (Objects.nonNull(userinstance)) {
			return new ResponseEntity<User>(userinstance, HttpStatus.OK);
		} else {
			return new ResponseEntity<String>("Not save", HttpStatus.BAD_REQUEST);
		}
	}

	
}
