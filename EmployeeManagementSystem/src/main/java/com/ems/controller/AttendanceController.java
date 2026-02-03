package com.ems.controller;

import com.ems.dao.AttendanceDAO;
import com.ems.dao.EmployeeDAO;
import com.ems.pojo.Attendance;
import com.ems.pojo.Employee;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.sql.Time;
import java.text.SimpleDateFormat;
import java.util.*;

@Controller
public class AttendanceController {

    @Autowired
    private AttendanceDAO attendanceDAO;

    @Autowired
    private EmployeeDAO employeeDAO;

    // ============================
    // VIEW MONTHLY ATTENDANCE
    // ============================
    @GetMapping("/employee/attendance")
    public String viewAttendance(HttpSession session, Model model) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) return "redirect:/login";

        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.DAY_OF_MONTH, 1);
        Date startDate = cal.getTime();
        cal.set(Calendar.DAY_OF_MONTH, cal.getActualMaximum(Calendar.DAY_OF_MONTH));
        Date endDate = cal.getTime();

        List<Attendance> attendanceList =
                attendanceDAO.findByEmployeeIdAndDateRange(employeeId, startDate, endDate);

        model.addAttribute("attendanceList", attendanceList);
        model.addAttribute("currentMonth", new SimpleDateFormat("MMMM yyyy").format(new Date()));

        return "attendance";
    }

    // ============================
    // VIEW ATTENDANCE ANALYTICS
    // ============================
    @GetMapping("/employee/attendance-analytics")
    public String viewAttendanceAnalytics(HttpSession session, Model model) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null) return "redirect:/login";

        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.DAY_OF_MONTH, 1);
        Date startDate = cal.getTime();
        cal.set(Calendar.DAY_OF_MONTH, cal.getActualMaximum(Calendar.DAY_OF_MONTH));
        Date endDate = cal.getTime();

        Long presentDays = attendanceDAO.countPresentDays(employeeId, startDate, endDate);
        Long absentDays = attendanceDAO.countAbsentDays(employeeId, startDate, endDate);
        Double avgHours = attendanceDAO.calculateAverageHours(employeeId, startDate, endDate);

        model.addAttribute("presentDays", presentDays);
        model.addAttribute("absentDays", absentDays);
        model.addAttribute("avgHours", avgHours);

        List<Attendance> recentAttendance =
                attendanceDAO.findByEmployeeIdAndDateRange(employeeId, startDate, endDate);

        model.addAttribute("attendanceList", recentAttendance);

        return "attendance-analytics";
    }

    // ============================
    // CHECK-IN (MANUAL)
    // ============================
    @PostMapping("/employee/attendance/check-in")
    @ResponseBody
    public String checkIn(HttpSession session) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null)
            return "{\"success\": false, \"message\": \"Not logged in\"}";

        Employee employee = employeeDAO.findById(employeeId);
        Date today = new Date();

        Attendance existing = attendanceDAO.findByEmployeeAndDate(employeeId, today);

        if (existing != null && existing.getCheckInTime() != null)
            return "{\"success\": false, \"message\": \"Already checked in today\"}";

        Attendance attendance = (existing != null) ? existing : new Attendance();
        attendance.setEmployee(employee);
        attendance.setDate(today);
        attendance.setCheckInTime(new Time(System.currentTimeMillis()));
        attendance.setStatus("Present");
        attendance.setMethod("MANUAL");

        if (existing == null) attendanceDAO.save(attendance);
        else attendanceDAO.update(attendance);

        return "{\"success\": true, \"message\": \"Checked in successfully\"}";
    }

    // ============================
    // CHECK-OUT (MANUAL)
    // ============================
    @PostMapping("/employee/attendance/check-out")
    @ResponseBody
    public String checkOut(HttpSession session) {
        Integer employeeId = (Integer) session.getAttribute("employeeId");
        if (employeeId == null)
            return "{\"success\": false, \"message\": \"Not logged in\"}";

        Date today = new Date();
        Attendance attendance = attendanceDAO.findByEmployeeAndDate(employeeId, today);

        if (attendance == null || attendance.getCheckInTime() == null)
            return "{\"success\": false, \"message\": \"Please check in first\"}";

        if (attendance.getCheckOutTime() != null)
            return "{\"success\": false, \"message\": \"Already checked out\"}";

        Time checkOut = new Time(System.currentTimeMillis());
        attendance.setCheckOutTime(checkOut);

        long diff = checkOut.getTime() - attendance.getCheckInTime().getTime();
        double hours = diff / (1000.0 * 60 * 60);
        attendance.setTotalHours(BigDecimal.valueOf(hours));

        attendanceDAO.update(attendance);

        return "{\"success\": true, \"message\": \"Checked out successfully\"}";
    }
}
