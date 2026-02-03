package com.ems.controller;

import com.ems.dao.*;
import com.ems.pojo.*;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.sql.Time;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {
    
    @Autowired
    private EmployeeDAO employeeDAO;
    
    @Autowired
    private UserDAO userDAO;
    
    @Autowired
    private AttendanceDAO attendanceDAO;
    
    @Autowired
    private LeaveDAO leaveDAO;
    
    @Autowired
    private PerformanceDAO performanceDAO;
    
    @GetMapping("/dashboard")
    public String adminDashboard(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        Long totalEmployees = employeeDAO.countActiveEmployees();
        Long pendingLeaves = leaveDAO.countPendingLeaves();
        
        model.addAttribute("totalEmployees", totalEmployees);
        model.addAttribute("pendingLeaves", pendingLeaves);
        
        List<LeaveRequest> recentLeaves = leaveDAO.findRecentLeaves(5);
        model.addAttribute("recentLeaves", recentLeaves);
        
        return "admin-dashboard";
    }
    
    @GetMapping("/manage-employees")
    public String manageEmployees(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        List<Employee> employees = employeeDAO.findAll();
        model.addAttribute("employees", employees);
        
        return "manage-employees";
    }
    
    @GetMapping("/add-employee")
    public String showAddEmployeeForm(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        return "add-employee";
    }
    
    @PostMapping("/add-employee")
    public String addEmployee(@ModelAttribute Employee employee,
                             @RequestParam("username") String username,
                             @RequestParam("password") String password,
                             @RequestParam("userRole") String userRole,
                             HttpSession session,
                             Model model) {
        
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        employee.setStatus("Active");
        employeeDAO.save(employee);
        
        // Create user account
        User user = new User();
        user.setUsername(username);
        user.setEmail(employee.getEmail());
        user.setPasswordHash(BCrypt.hashpw(password, BCrypt.gensalt(10)));
        user.setRole(userRole);
        user.setEmployee(employee);
        user.setIsActive(true);
        
        userDAO.save(user);
        
        model.addAttribute("success", "Employee added successfully");
        return "add-employee";
    }
    
    @GetMapping("/edit-employee/{id}")
    public String showEditEmployeeForm(@PathVariable("id") Integer employeeId,
                                      HttpSession session,
                                      Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        Employee employee = employeeDAO.findById(employeeId);
        model.addAttribute("employee", employee);
        
        return "edit-employee";
    }
    
    @PostMapping("/edit-employee")
    public String updateEmployee(@ModelAttribute Employee employee,
                                HttpSession session,
                                Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        employeeDAO.update(employee);
        model.addAttribute("success", "Employee updated successfully");
        model.addAttribute("employee", employee);
        
        return "edit-employee";
    }
    
    @GetMapping("/employee-details/{id}")
    public String viewEmployeeDetails(@PathVariable("id") Integer employeeId,
                                     HttpSession session,
                                     Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        Employee employee = employeeDAO.findById(employeeId);
        model.addAttribute("employee", employee);
        
        return "employee-details";
    }
    
    @GetMapping("/manage-attendance")
    public String manageAttendance(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        List<Attendance> attendanceList = attendanceDAO.findByDate(new Date());
        model.addAttribute("attendanceList", attendanceList);
        
        return "manage-attendance";
    }
    
    @GetMapping("/attendance-report")
    public String attendanceReport(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        return "attendance-report";
    }
    
    @GetMapping("/manage-leaves")
    public String manageLeaves(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        List<LeaveRequest> pendingLeaves = leaveDAO.findPendingLeaves();
        model.addAttribute("pendingLeaves", pendingLeaves);
        
        return "manage-leaves";
    }
    
    @PostMapping("/approve-leave/{id}")
    public String approveLeave(@PathVariable("id") Integer leaveId,
                              HttpSession session,
                              Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        Integer userId = (Integer) session.getAttribute("userId");
        LeaveRequest leave = leaveDAO.findById(leaveId);
        
        if (leave != null) {
            leave.setStatus("Approved");
            leave.setApprovedBy(userDAO.findById(userId));
            leave.setApprovedAt(new Date());
            leaveDAO.update(leave);
        }
        
        return "redirect:/admin/manage-leaves";
    }
    
    @PostMapping("/reject-leave/{id}")
    public String rejectLeave(@PathVariable("id") Integer leaveId,
                             @RequestParam("rejectionReason") String reason,
                             HttpSession session,
                             Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        Integer userId = (Integer) session.getAttribute("userId");
        LeaveRequest leave = leaveDAO.findById(leaveId);
        
        if (leave != null) {
            leave.setStatus("Rejected");
            leave.setRejectionReason(reason);
            leave.setApprovedBy(userDAO.findById(userId));
            leave.setApprovedAt(new Date());
            leaveDAO.update(leave);
        }
        
        return "redirect:/admin/manage-leaves";
    }
    
    @GetMapping("/leave-policy")
    public String leavePolicy(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        return "leave-policy";
    }
    
    @GetMapping("/manage-performance")
    public String managePerformance(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        List<Performance> performances = performanceDAO.findAll();
        model.addAttribute("performances", performances);
        
        return "manage-performance";
    }
    
    @GetMapping("/performance-review/{id}")
    public String showPerformanceReviewForm(@PathVariable("id") Integer employeeId,
                                           HttpSession session,
                                           Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        Employee employee = employeeDAO.findById(employeeId);
        model.addAttribute("employee", employee);
        
        return "performance-review";
    }
    
    @PostMapping("/performance-review")
    public String submitPerformanceReview(@ModelAttribute Performance performance,
                                         @RequestParam("employeeId") Integer employeeId,
                                         HttpSession session,
                                         Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role) && !"HR".equals(role)) {
            return "redirect:/login";
        }
        
        Integer userId = (Integer) session.getAttribute("userId");
        Employee employee = employeeDAO.findById(employeeId);
        User reviewer = userDAO.findById(userId);
        
        performance.setEmployee(employee);
        performance.setReviewer(reviewer);
        performance.setStatus("Completed");
        performance.setReviewDate(new Date());
        
        performanceDAO.save(performance);
        
        model.addAttribute("success", "Performance review submitted successfully");
        return "redirect:/admin/manage-performance";
    }
    
    @GetMapping("/system-settings")
    public String systemSettings(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (!"Admin".equals(role)) {
            return "redirect:/login";
        }
        
        return "system-settings";
    }
}
