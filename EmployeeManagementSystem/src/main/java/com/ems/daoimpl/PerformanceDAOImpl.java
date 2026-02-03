package com.ems.daoimpl;

import com.ems.dao.PerformanceDAO;
import com.ems.pojo.Performance;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class PerformanceDAOImpl implements PerformanceDAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }
    
    @Override
    public void save(Performance performance) {
        getCurrentSession().save(performance);
    }
    
    @Override
    public void update(Performance performance) {
        getCurrentSession().update(performance);
    }
    
    @Override
    public void delete(Integer performanceId) {
        Performance performance = findById(performanceId);
        if (performance != null) {
            getCurrentSession().delete(performance);
        }
    }
    
    @Override
    public Performance findById(Integer performanceId) {
        return getCurrentSession().get(Performance.class, performanceId);
    }
    
    @Override
    public List<Performance> findByEmployeeId(Integer employeeId) {
        Query<Performance> query = getCurrentSession().createQuery(
            "FROM Performance WHERE employee.employeeId = :empId ORDER BY reviewDate DESC", 
            Performance.class);
        query.setParameter("empId", employeeId);
        return query.list();
    }
    
    @Override
    public List<Performance> findByReviewerId(Integer reviewerId) {
        Query<Performance> query = getCurrentSession().createQuery(
            "FROM Performance WHERE reviewer.userId = :revId ORDER BY reviewDate DESC", 
            Performance.class);
        query.setParameter("revId", reviewerId);
        return query.list();
    }
    
    @Override
    public List<Performance> findByStatus(String status) {
        Query<Performance> query = getCurrentSession().createQuery(
            "FROM Performance WHERE status = :status ORDER BY reviewDate DESC", 
            Performance.class);
        query.setParameter("status", status);
        return query.list();
    }
    
    @Override
    public List<Performance> findAll() {
        Query<Performance> query = getCurrentSession().createQuery(
            "FROM Performance ORDER BY reviewDate DESC", Performance.class);
        return query.list();
    }
    
    @Override
    public Performance findByEmployeeIdAndPeriod(Integer employeeId, String reviewPeriod) {
        Query<Performance> query = getCurrentSession().createQuery(
            "FROM Performance WHERE employee.employeeId = :empId AND reviewPeriod = :period", 
            Performance.class);
        query.setParameter("empId", employeeId);
        query.setParameter("period", reviewPeriod);
        return query.uniqueResult();
    }
    
    @Override
    public List<Performance> findPendingReviews() {
        return findByStatus("Pending");
    }
    
    @Override
    public List<Performance> findOverdueReviews() {
        return findByStatus("Overdue");
    }
    
    @Override
    public Double getAverageRating(Integer employeeId) {
        Query<Double> query = getCurrentSession().createQuery(
            "SELECT AVG(p.overallRating) FROM Performance p WHERE p.employee.employeeId = :empId " +
            "AND p.status = 'Completed'", Double.class);
        query.setParameter("empId", employeeId);
        Double result = query.uniqueResult();
        return result != null ? result : 0.0;
    }
}
