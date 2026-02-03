package com.ems.daoimpl;

import com.ems.dao.LeaveDAO;
import com.ems.pojo.LeaveRequest;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Repository
@Transactional
public class LeaveDAOImpl implements LeaveDAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }
    
    @Override
    public void save(LeaveRequest leaveRequest) {
        getCurrentSession().save(leaveRequest);
    }
    
    @Override
    public void update(LeaveRequest leaveRequest) {
        getCurrentSession().update(leaveRequest);
    }
    
    @Override
    public void delete(Integer leaveId) {
        LeaveRequest leaveRequest = findById(leaveId);
        if (leaveRequest != null) {
            getCurrentSession().delete(leaveRequest);
        }
    }
    
    @Override
    public LeaveRequest findById(Integer leaveId) {
        return getCurrentSession().get(LeaveRequest.class, leaveId);
    }
    
    @Override
    public List<LeaveRequest> findByEmployeeId(Integer employeeId) {
        Query<LeaveRequest> query = getCurrentSession().createQuery(
            "FROM LeaveRequest WHERE employee.employeeId = :empId ORDER BY appliedAt DESC", 
            LeaveRequest.class);
        query.setParameter("empId", employeeId);
        return query.list();
    }
    
    @Override
    public List<LeaveRequest> findByStatus(String status) {
        Query<LeaveRequest> query = getCurrentSession().createQuery(
            "FROM LeaveRequest WHERE status = :status ORDER BY appliedAt DESC", 
            LeaveRequest.class);
        query.setParameter("status", status);
        return query.list();
    }
    
    @Override
    public List<LeaveRequest> findPendingLeaves() {
        return findByStatus("Pending");
    }
    
    @Override
    public List<LeaveRequest> findByEmployeeIdAndStatus(Integer employeeId, String status) {
        Query<LeaveRequest> query = getCurrentSession().createQuery(
            "FROM LeaveRequest WHERE employee.employeeId = :empId AND status = :status " +
            "ORDER BY appliedAt DESC", LeaveRequest.class);
        query.setParameter("empId", employeeId);
        query.setParameter("status", status);
        return query.list();
    }
    
    @Override
    public List<LeaveRequest> findByDateRange(Date startDate, Date endDate) {
        Query<LeaveRequest> query = getCurrentSession().createQuery(
            "FROM LeaveRequest WHERE (fromDate BETWEEN :start AND :end) " +
            "OR (toDate BETWEEN :start AND :end) ORDER BY fromDate", LeaveRequest.class);
        query.setParameter("start", startDate);
        query.setParameter("end", endDate);
        return query.list();
    }
    
    @Override
    public List<LeaveRequest> findAll() {
        Query<LeaveRequest> query = getCurrentSession().createQuery(
            "FROM LeaveRequest ORDER BY appliedAt DESC", LeaveRequest.class);
        return query.list();
    }
    
    @Override
    public Long countLeavesByType(Integer employeeId, String leaveType, Integer year) {
        Query<Long> query = getCurrentSession().createQuery(
            "SELECT SUM(l.totalDays) FROM LeaveRequest l WHERE l.employee.employeeId = :empId " +
            "AND l.leaveType = :type AND l.status = 'Approved' " +
            "AND YEAR(l.fromDate) = :year", Long.class);
        query.setParameter("empId", employeeId);
        query.setParameter("type", leaveType);
        query.setParameter("year", year);
        Long result = query.uniqueResult();
        return result != null ? result : 0L;
    }
    
    @Override
    public Long countPendingLeaves() {
        Query<Long> query = getCurrentSession().createQuery(
            "SELECT COUNT(l) FROM LeaveRequest l WHERE l.status = 'Pending'", Long.class);
        return query.uniqueResult();
    }
    
    @Override
    public List<LeaveRequest> findRecentLeaves(Integer limit) {
        Query<LeaveRequest> query = getCurrentSession().createQuery(
            "FROM LeaveRequest ORDER BY appliedAt DESC", LeaveRequest.class);
        query.setMaxResults(limit);
        return query.list();
    }
}
