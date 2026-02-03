package com.ems.dao;

import com.ems.pojo.LeaveRequest;
import java.util.Date;
import java.util.List;

public interface LeaveDAO {
    
    void save(LeaveRequest leaveRequest);
    
    void update(LeaveRequest leaveRequest);
    
    void delete(Integer leaveId);
    
    LeaveRequest findById(Integer leaveId);
    
    List<LeaveRequest> findByEmployeeId(Integer employeeId);
    
    List<LeaveRequest> findByStatus(String status);
    
    List<LeaveRequest> findPendingLeaves();
    
    List<LeaveRequest> findByEmployeeIdAndStatus(Integer employeeId, String status);
    
    List<LeaveRequest> findByDateRange(Date startDate, Date endDate);
    
    List<LeaveRequest> findAll();
    
    Long countLeavesByType(Integer employeeId, String leaveType, Integer year);
    
    Long countPendingLeaves();
    
    List<LeaveRequest> findRecentLeaves(Integer limit);
}
