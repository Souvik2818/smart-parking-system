package com.parking.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.parking.model.User;
@Repository
public interface UserRepository extends JpaRepository<User, String> {

	/*
	 * User findByEmailAndPassword(String email,String password);
	 * 
	 * User findByUserNameAndPasswordAndEnabled(String email,String password,Integer
	 * enabled);
	 */
	
}
