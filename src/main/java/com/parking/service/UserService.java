package com.parking.service;

import com.parking.model.User;
import com.parking.request.UserPojo;

public interface UserService {

	User saveUserData(UserPojo userPojo);
}
