package com.parking.service.impl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.parking.model.User;
import com.parking.repository.UserRepository;
import com.parking.request.UserinfoClientPojo;
import com.parking.service.UserService;
@Service
public class UserServiceImpl implements UserService{

	@Autowired
	private UserRepository userRepository;
	
	@Override
	public User saveUserData(UserinfoClientPojo userPojo) {
		
		try {
			User userData = new User();
			BeanUtils.copyProperties(userPojo, userData);
			return userRepository.save(userData);
			
		}catch (Exception e) {
        e.printStackTrace();
          return null;
		}
	}

	@Override
	public List<User> findAllUsers() {
		try {
			return userRepository.findAll();
			
		}catch (Exception e) {

          return null;
		}

	}

	@Override
	public User getUserById(UserinfoClientPojo userPojo) {
		
		try {
			
			Optional<User> userOpt = userRepository.findById(userPojo.getIds());
			if (userOpt.isPresent()) {
				
				return userOpt.get();
				
			} else {
				
				return null ;
			}
			
		}catch (Exception e) {
			
			return null ;
		}
		
	}

	@Override
	public User updateUser(UserinfoClientPojo userPojo) {
		try {
			Optional<User> userOpt = userRepository.findById(userPojo.getIds());
			if (userOpt.isPresent()) {
				User userInstance = userOpt.get();
				userInstance.setEmail(userPojo.getEmail());
				userInstance.setFirstName(userPojo.getFirstName());
				userInstance.setLastName(userPojo.getLastName());
				userInstance.setMiddleName(userPojo.getMiddleName());
				userInstance.setGender(userPojo.getGender());
				userInstance.setMobile(userPojo.getMobile());
				userInstance.setDob(userPojo.getDob());
				userInstance.setMobile(userPojo.getMobile());
				userInstance.setRole(userPojo.getRole());
				userInstance	= userRepository.save(userInstance);
				return userInstance;
			} else {
			return null;
			}
			
		}catch (Exception e) {

          return null;
		}
	}

	@Override
	public boolean deleteUser(UserinfoClientPojo userPojo) {
		
		try {
			Optional<User> userOpt = userRepository.findById(userPojo.getIds());
			
			if (userOpt.isPresent()) {
				User userInstance = userOpt.get();
				userRepository.delete(userInstance);
				return true;
			} else {
				return false ;
			}
			
		}catch (Exception e) {

			return false ;		}
	}

}
