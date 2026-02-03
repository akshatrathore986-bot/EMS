package com.ems.daoimpl;

import com.ems.dao.UserDAO;
import com.ems.pojo.User;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Repository
@Transactional
public class UserDAOImpl implements UserDAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }
    
    @Override
    public void save(User user) {
        getCurrentSession().save(user);
    }
    
    @Override
    public void update(User user) {
        getCurrentSession().update(user);
    }
    
    @Override
    public void delete(Integer userId) {
        User user = findById(userId);
        if (user != null) {
            getCurrentSession().delete(user);
        }
    }
    
    @Override
    public User findById(Integer userId) {
        return getCurrentSession().get(User.class, userId);
    }
    
    @Override
    public User findByUsername(String username) {
        Query<User> query = getCurrentSession().createQuery(
            "FROM User WHERE username = :username", User.class);
        query.setParameter("username", username);
        return query.uniqueResult();
    }
    
    @Override
    public User findByEmail(String email) {
        Query<User> query = getCurrentSession().createQuery(
            "FROM User WHERE email = :email", User.class);
        query.setParameter("email", email);
        return query.uniqueResult();
    }
    
    @Override
    public User findByEmployeeId(Integer employeeId) {
        Query<User> query = getCurrentSession().createQuery(
            "FROM User WHERE employee.employeeId = :empId", User.class);
        query.setParameter("empId", employeeId);
        return query.uniqueResult();
    }
    
    @Override
    public List<User> findAll() {
        Query<User> query = getCurrentSession().createQuery(
            "FROM User ORDER BY userId", User.class);
        return query.list();
    }
    
    @Override
    public List<User> findByRole(String role) {
        Query<User> query = getCurrentSession().createQuery(
            "FROM User WHERE role = :role", User.class);
        query.setParameter("role", role);
        return query.list();
    }
    
    @Override
    public List<User> findActiveUsers() {
        Query<User> query = getCurrentSession().createQuery(
            "FROM User WHERE isActive = true", User.class);
        return query.list();
    }
    
    @Override
    public boolean validateCredentials(String username, String password) {
        User user = findByUsername(username);
        if (user != null && user.getIsActive()) {
            return BCrypt.checkpw(password, user.getPasswordHash());
        }
        return false;
    }
    
    @Override
    public void updateLastLogin(Integer userId) {
        User user = findById(userId);
        if (user != null) {
            user.setLastLogin(new Date());
            update(user);
        }
    }
}
