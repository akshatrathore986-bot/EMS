package com.ems.controller;

import com.ems.dao.PerformanceDAO;
import com.ems.dao.EmployeeDAO;
import com.ems.pojo.Performance;
import com.ems.pojo.Employee;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class PerformanceController {
    
    @Autowired
    private PerformanceDAO performanceDAO;
    
    @Autowired
    private EmployeeDAO employeeDAO;
    
    @GetMapping("/employee/performance")
    public String viewPerformance(HttpSession session, Model model) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) {
            return "redirect:/login";
        }
        
        List<Performance> performanceList = performanceDAO.findByEmployeeId(employeeId);
        Double avgRating = performanceDAO.getAverageRating(employeeId);
        
        model.addAttribute("performanceList", performanceList);
        model.addAttribute("avgRating", avgRating);
        
        return "performance";
    }
    
    @GetMapping("/employee/salary-slip")
    public String viewSalarySlip(HttpSession session, Model model) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) {
            return "redirect:/login";
        }
        
        Employee employee = employeeDAO.findById(employeeId);
        model.addAttribute("employee", employee);
        
        // In a real application, fetch salary slips from database
        // For now, passing employee data for display
        
        return "salary-slip";
    }
    
    @GetMapping("/employee/notifications")
    public String viewNotifications(HttpSession session, Model model) {
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            return "redirect:/login";
        }
        
        // In a real application, fetch notifications from database
        // For now, return the view
        
        return "notifications";
    }
}
