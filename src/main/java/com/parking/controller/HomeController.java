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
	
	@RequestMapping("/index")
	public String showHomePage() {
	    return "home/index";  
	}
	
	@RequestMapping("/about")
	public String showAboutPage() {
	    return "home/aboutus"; // Resolves to /WEB-INF/home/aboutus.jsp
	}

	@RequestMapping("/services")
	public String showServicesPage() {
	    return "home/services"; // maps to /WEB-INF/home/services.jsp
	}

	@RequestMapping("/contact")
	public String contactPage() {
	    return "home/contactus"; // maps to /WEB-INF/home/contactus.jsp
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
	
	@RequestMapping("/editProfile")
	public String profile() {
		return "user/editProfile";
	}
	

}
