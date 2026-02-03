package com.ems.dao;

import com.ems.pojo.User;
import java.util.List;

public interface UserDAO {
    
    void save(User user);
    
    void update(User user);
    
    void delete(Integer userId);
    
    User findById(Integer userId);
    
    User findByUsername(String username);
    
    User findByEmail(String email);
    
    User findByEmployeeId(Integer employeeId);
    
    List<User> findAll();
    
    List<User> findByRole(String role);
    
    List<User> findActiveUsers();
    
    boolean validateCredentials(String username, String password);
    
    void updateLastLogin(Integer userId);
}
