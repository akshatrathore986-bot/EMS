package com.ems.dao;

import com.ems.pojo.Performance;
import java.util.List;

public interface PerformanceDAO {
    
    void save(Performance performance);
    
    void update(Performance performance);
    
    void delete(Integer performanceId);
    
    Performance findById(Integer performanceId);
    
    List<Performance> findByEmployeeId(Integer employeeId);
    
    List<Performance> findByReviewerId(Integer reviewerId);
    
    List<Performance> findByStatus(String status);
    
    List<Performance> findAll();
    
    Performance findByEmployeeIdAndPeriod(Integer employeeId, String reviewPeriod);
    
    List<Performance> findPendingReviews();
    
    List<Performance> findOverdueReviews();
    
    Double getAverageRating(Integer employeeId);
}
