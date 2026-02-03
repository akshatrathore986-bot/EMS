package com.ems.controller;

import com.ems.dao.*;
import com.ems.pojo.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/employee")
public class EmployeeController {
    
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
    public String dashboard(HttpSession session, Model model) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) {
            return "redirect:/login";
        }
        
        Employee employee = employeeDAO.findById(employeeId);
        model.addAttribute("employee", employee);
        
        // Get current month attendance
        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.DAY_OF_MONTH, 1);
        Date startDate = cal.getTime();
        cal.set(Calendar.DAY_OF_MONTH, cal.getActualMaximum(Calendar.DAY_OF_MONTH));
        Date endDate = cal.getTime();
        
        Long presentDays = attendanceDAO.countPresentDays(employeeId, startDate, endDate);
        Long absentDays = attendanceDAO.countAbsentDays(employeeId, startDate, endDate);
        
        model.addAttribute("presentDays", presentDays);
        model.addAttribute("absentDays", absentDays);
        
        // Get pending leaves
        List<LeaveRequest> pendingLeaves = leaveDAO.findByEmployeeIdAndStatus(employeeId, "Pending");
        model.addAttribute("pendingLeaves", pendingLeaves);
        
        // Get recent performance reviews
        List<Performance> performances = performanceDAO.findByEmployeeId(employeeId);
        if (!performances.isEmpty()) {
            model.addAttribute("latestPerformance", performances.get(0));
        }
        
        return "dashboard";
    }
    
    @GetMapping("/profile")
    public String viewProfile(HttpSession session, Model model) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) {
            return "redirect:/login";
        }
        
        Employee employee = employeeDAO.findById(employeeId);
        model.addAttribute("employee", employee);
        
        return "employee-profile";
    }
    
    @GetMapping("/edit-profile")
    public String showEditProfile(HttpSession session, Model model) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) {
            return "redirect:/login";
        }
        
        Employee employee = employeeDAO.findById(employeeId);
        model.addAttribute("employee", employee);
        
        return "edit-profile";
    }
    
    @PostMapping("/edit-profile")
    public String updateProfile(@ModelAttribute Employee employee,
                               @RequestParam(value = "profilePhoto", required = false) MultipartFile file,
                               HttpSession session,
                               Model model) {
        
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) {
            return "redirect:/login";
        }
        
        Employee existingEmployee = employeeDAO.findById(employeeId);
        
        // Update allowed fields
        existingEmployee.setPhone(employee.getPhone());
        existingEmployee.setEmergencyContactName(employee.getEmergencyContactName());
        existingEmployee.setEmergencyContactPhone(employee.getEmergencyContactPhone());
        existingEmployee.setBloodGroup(employee.getBloodGroup());
        existingEmployee.setAllergies(employee.getAllergies());
        
        // Handle file upload
        if (file != null && !file.isEmpty()) {
            try {
                String uploadDir = "/uploads/profiles/";
                String fileName = employeeId + "_" + file.getOriginalFilename();
                String filePath = uploadDir + fileName;
                
                File uploadPath = new File(uploadDir);
                if (!uploadPath.exists()) {
                    uploadPath.mkdirs();
                }
                
                file.transferTo(new File(filePath));
                existingEmployee.setProfilePhotoPath(filePath);
            } catch (IOException e) {
                model.addAttribute("error", "Failed to upload photo");
            }
        }
        
        employeeDAO.update(existingEmployee);
        model.addAttribute("success", "Profile updated successfully");
        model.addAttribute("employee", existingEmployee);
        
        return "edit-profile";
    }
}
