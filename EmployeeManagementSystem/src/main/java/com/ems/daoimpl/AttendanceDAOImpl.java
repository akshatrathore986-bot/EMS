package com.ems.daoimpl;

import com.ems.dao.AttendanceDAO;
import com.ems.pojo.Attendance;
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
public class AttendanceDAOImpl implements AttendanceDAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }
    
    @Override
    public void save(Attendance attendance) {
        getCurrentSession().save(attendance);
    }
    
    @Override
    public void update(Attendance attendance) {
        getCurrentSession().update(attendance);
    }
    
    @Override
    public void delete(Integer attendanceId) {
        Attendance attendance = findById(attendanceId);
        if (attendance != null) {
            getCurrentSession().delete(attendance);
        }
    }
    
    @Override
    public Attendance findById(Integer attendanceId) {
        return getCurrentSession().get(Attendance.class, attendanceId);
    }
    
    @Override
    public Attendance findByEmployeeAndDate(Integer employeeId, Date date) {
        Query<Attendance> query = getCurrentSession().createQuery(
            "FROM Attendance WHERE employee.employeeId = :empId AND date = :date", Attendance.class);
        query.setParameter("empId", employeeId);
        query.setParameter("date", date);
        return query.uniqueResult();
    }
    
    @Override
    public List<Attendance> findByEmployeeId(Integer employeeId) {
        Query<Attendance> query = getCurrentSession().createQuery(
            "FROM Attendance WHERE employee.employeeId = :empId ORDER BY date DESC", Attendance.class);
        query.setParameter("empId", employeeId);
        return query.list();
    }
    
    @Override
    public List<Attendance> findByEmployeeIdAndDateRange(Integer employeeId, Date startDate, Date endDate) {
        Query<Attendance> query = getCurrentSession().createQuery(
            "FROM Attendance WHERE employee.employeeId = :empId AND date BETWEEN :start AND :end " +
            "ORDER BY date DESC", Attendance.class);
        query.setParameter("empId", employeeId);
        query.setParameter("start", startDate);
        query.setParameter("end", endDate);
        return query.list();
    }
    
    @Override
    public List<Attendance> findByDate(Date date) {
        Query<Attendance> query = getCurrentSession().createQuery(
            "FROM Attendance WHERE date = :date", Attendance.class);
        query.setParameter("date", date);
        return query.list();
    }
    
    @Override
    public List<Attendance> findByDateRange(Date startDate, Date endDate) {
        Query<Attendance> query = getCurrentSession().createQuery(
            "FROM Attendance WHERE date BETWEEN :start AND :end ORDER BY date DESC", Attendance.class);
        query.setParameter("start", startDate);
        query.setParameter("end", endDate);
        return query.list();
    }
    
    @Override
    public List<Attendance> findByStatus(String status) {
        Query<Attendance> query = getCurrentSession().createQuery(
            "FROM Attendance WHERE status = :status ORDER BY date DESC", Attendance.class);
        query.setParameter("status", status);
        return query.list();
    }
    
    @Override
    public Long countPresentDays(Integer employeeId, Date startDate, Date endDate) {
        Query<Long> query = getCurrentSession().createQuery(
            "SELECT COUNT(a) FROM Attendance a WHERE a.employee.employeeId = :empId " +
            "AND a.date BETWEEN :start AND :end AND a.status = 'Present'", Long.class);
        query.setParameter("empId", employeeId);
        query.setParameter("start", startDate);
        query.setParameter("end", endDate);
        return query.uniqueResult();
    }
    
    @Override
    public Long countAbsentDays(Integer employeeId, Date startDate, Date endDate) {
        Query<Long> query = getCurrentSession().createQuery(
            "SELECT COUNT(a) FROM Attendance a WHERE a.employee.employeeId = :empId " +
            "AND a.date BETWEEN :start AND :end AND a.status = 'Absent'", Long.class);
        query.setParameter("empId", employeeId);
        query.setParameter("start", startDate);
        query.setParameter("end", endDate);
        return query.uniqueResult();
    }
    
    @Override
    public Double calculateAverageHours(Integer employeeId, Date startDate, Date endDate) {
        Query<Double> query = getCurrentSession().createQuery(
            "SELECT AVG(a.totalHours) FROM Attendance a WHERE a.employee.employeeId = :empId " +
            "AND a.date BETWEEN :start AND :end AND a.status = 'Present'", Double.class);
        query.setParameter("empId", employeeId);
        query.setParameter("start", startDate);
        query.setParameter("end", endDate);
        Double result = query.uniqueResult();
        return result != null ? result : 0.0;
    }
    @Override
    public Attendance findByEmployeeAndDateWithMethod(Integer employeeId, Date date, String method) {
        Query<Attendance> query = getCurrentSession().createQuery(
            "FROM Attendance WHERE employee.employeeId = :empId AND date = :date AND method = :method", Attendance.class);
        query.setParameter("empId", employeeId);
        query.setParameter("date", date);
        query.setParameter("method", method);
        return query.uniqueResult();
    }
    
    @Override
    public List<Attendance> findByMethod(String method) {
        Query<Attendance> query = getCurrentSession().createQuery(
            "FROM Attendance WHERE method = :method ORDER BY date DESC", Attendance.class);
        query.setParameter("method", method);
        return query.list();
    }

}
