package com.ems.dao;

import com.ems.pojo.Attendance;
import java.util.Date;
import java.util.List;

public interface AttendanceDAO {
    
    void save(Attendance attendance);
    
    void update(Attendance attendance);
    
    void delete(Integer attendanceId);
    
    Attendance findById(Integer attendanceId);
    
    Attendance findByEmployeeAndDate(Integer employeeId, Date date);
    
    List<Attendance> findByEmployeeId(Integer employeeId);
    
    List<Attendance> findByEmployeeIdAndDateRange(Integer employeeId, Date startDate, Date endDate);
    
    List<Attendance> findByDate(Date date);
    
    List<Attendance> findByDateRange(Date startDate, Date endDate);
    
    List<Attendance> findByStatus(String status);
    
    Long countPresentDays(Integer employeeId, Date startDate, Date endDate);
    
    Long countAbsentDays(Integer employeeId, Date startDate, Date endDate);
    
    Double calculateAverageHours(Integer employeeId, Date startDate, Date endDate);
    Attendance findByEmployeeAndDateWithMethod(Integer employeeId, Date date, String method);
    
    List<Attendance> findByMethod(String method);

}
