package com.parking.service.impl;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.parking.model.User;
import com.parking.repository.UserRepository;
import com.parking.request.UserPojo;
import com.parking.service.UserService;
@Service
public class UserServiceImpl implements UserService{

	@Autowired
	private UserRepository userRepository;
	
	@Override
	public User saveUserData(UserPojo userPojo) {
		
		try {
			User userData = new User();
			BeanUtils.copyProperties(userPojo, userData);
			return userRepository.save(userData);
			
		}catch (Exception e) {

          return null;
		}
	}

}
