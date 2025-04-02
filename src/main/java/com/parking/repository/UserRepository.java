package com.parking.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.parking.model.User;

@Repository
public interface UserRepository extends JpaRepository<User, String> {

	User findByEmailAndPasswordAndRole(String email, String passworda, String role);

	User findByUserNameAndPasswordAndEnabled(String email, String password, Integer enabled);

}
