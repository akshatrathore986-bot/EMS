package com.ems.controller;

import com.ems.dao.LeaveDAO;
import com.ems.dao.EmployeeDAO;
import com.ems.pojo.LeaveRequest;
import com.ems.pojo.Employee;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.Date;
import java.util.List;
import java.util.concurrent.TimeUnit;

@Controller
public class LeaveController {
    
    @Autowired
    private LeaveDAO leaveDAO;
    
    @Autowired
    private EmployeeDAO employeeDAO;
    
    @GetMapping("/employee/leave-request")
    public String showLeaveRequestForm(HttpSession session, Model model) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) {
            return "redirect:/login";
        }
        
        return "leave-request";
    }
    
    @PostMapping("/employee/leave-request")
    public String submitLeaveRequest(@RequestParam("leaveType") String leaveType,
                                    @RequestParam("fromDate") @DateTimeFormat(pattern = "yyyy-MM-dd") Date fromDate,
                                    @RequestParam("toDate") @DateTimeFormat(pattern = "yyyy-MM-dd") Date toDate,
                                    @RequestParam("reason") String reason,
                                    @RequestParam(value = "supportingFile", required = false) MultipartFile file,
                                    HttpSession session,
                                    Model model) {
        
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) {
            return "redirect:/login";
        }
        
        Employee employee = employeeDAO.findById(employeeId);
        
        // Calculate total days
        long diffInMillies = Math.abs(toDate.getTime() - fromDate.getTime());
        int totalDays = (int) TimeUnit.DAYS.convert(diffInMillies, TimeUnit.MILLISECONDS) + 1;
        
        LeaveRequest leaveRequest = new LeaveRequest();
        leaveRequest.setEmployee(employee);
        leaveRequest.setLeaveType(leaveType);
        leaveRequest.setFromDate(fromDate);
        leaveRequest.setToDate(toDate);
        leaveRequest.setTotalDays(totalDays);
        leaveRequest.setReason(reason);
        leaveRequest.setStatus("Pending");
        
        // Handle file upload
        if (file != null && !file.isEmpty()) {
            try {
                String uploadDir = "/uploads/leaves/";
                String fileName = employeeId + "_" + System.currentTimeMillis() + "_" + file.getOriginalFilename();
                String filePath = uploadDir + fileName;
                
                File uploadPath = new File(uploadDir);
                if (!uploadPath.exists()) {
                    uploadPath.mkdirs();
                }
                
                file.transferTo(new File(filePath));
                leaveRequest.setSupportingFilePath(filePath);
            } catch (IOException e) {
                model.addAttribute("error", "Failed to upload file");
            }
        }
        
        leaveDAO.save(leaveRequest);
        model.addAttribute("success", "Leave request submitted successfully");
        
        return "leave-request";
    }
    
    @GetMapping("/employee/leave-list")
    public String viewLeaveList(HttpSession session, Model model) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) {
            return "redirect:/login";
        }
        
        List<LeaveRequest> leaveList = leaveDAO.findByEmployeeId(employeeId);
        model.addAttribute("leaveList", leaveList);
        
        return "leave-list";
    }
}
