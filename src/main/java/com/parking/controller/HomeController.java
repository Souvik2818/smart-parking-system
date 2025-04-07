package com.parking.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.parking.request.UserinfoClientPojo;
import com.parking.service.UserService;


@Controller
public class HomeController {
	
	@Autowired
	private UserService userService;

	@RequestMapping("/")
	public String login() {
		return "commons/login";
	}
	
	
	@RequestMapping("/user/home")
	public String userDashboard() {
		return "user/U-home";
	}
	
	@RequestMapping(value = "/login", method = RequestMethod.POST)
	public ResponseEntity<?> login(@RequestBody UserinfoClientPojo user) {
		
		return userService.validateUser(user);
	}
	@RequestMapping("/user/logout")
	public String logout() {
		return "commons/login";
	}

}
