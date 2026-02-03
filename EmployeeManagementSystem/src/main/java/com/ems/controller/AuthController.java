package com.ems.controller;

import com.ems.dao.*;
import com.ems.pojo.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.Date;

@Controller
public class AuthController {

    @Autowired
    private UserDAO userDAO;

    @Autowired
    private EmployeeDAO employeeDAO;

    @Autowired
    private DepartmentDAO departmentDAO;

    /* ================= HOME ================= */

    @GetMapping("/")
    public String home() {
        return "index";
    }

    @PostMapping("/contact")
    public String handleContact(Model model) {
        model.addAttribute("success", "Message sent successfully");
        return "index";
    }

    /* ================= ADMIN LOGIN ================= */

    @GetMapping("/admin/login")
    public String showAdminLoginPage() {
        return "admin-login";
    }

    @PostMapping("/admin/login")
    public String adminLogin(
            @RequestParam String username,
            @RequestParam String password,
            HttpSession session,
            Model model) {

        username = username.trim().toLowerCase();
        User user = userDAO.findByUsername(username);
     // 1. Check if user is null
        System.out.println("User object is null? : " + (user == null));

        if (user != null) {
            // 2. Active Status Check
            System.out.println("User Active Status (DB): " + user.getIsActive());
            System.out.println("Is Active Logic Result (!True): " + !Boolean.TRUE.equals(user.getIsActive()));

            // 3. Password Check
            System.out.println("Input Password: " + password);
            System.out.println("Stored Password Hash: " + user.getPasswordHash());
            boolean passMatch = password.equals(user.getPasswordHash());
            System.out.println("Password Matches?: " + passMatch);
            
            // 4. Role Check
            System.out.println("User Role (DB): " + user.getRole());
            boolean isRoleAdminOrHR = user.getRole().equalsIgnoreCase("Admin") || user.getRole().equalsIgnoreCase("HR");
            System.out.println("Is Role Admin or HR?: " + isRoleAdminOrHR);
            
        } else {
            System.out.println("User DB se fetch nahi hua (User is NULL).");
        }

        System.out.println("---------------- Debugging End ----------------");

        if (user == null ||
            !Boolean.TRUE.equals(user.getIsActive()) ||
            !password.equals(user.getPasswordHash()) ||
            !(user.getRole().equalsIgnoreCase("Admin") || user.getRole().equalsIgnoreCase("HR"))) {

            model.addAttribute("error", "Invalid admin credentials");
           
     
            return "admin-login";
        }

        session.setAttribute("userId", user.getUserId());
        session.setAttribute("username", user.getUsername());
        session.setAttribute("role", user.getRole());

        userDAO.updateLastLogin(user.getUserId());
        return "redirect:/admin/dashboard";
    }

    /* ================= ADMIN REGISTER ================= */

    @GetMapping("/admin/register")
    public String showAdminRegisterPage() {
        return "admin-register";
    }

    @PostMapping("/admin/register")
    public String registerAdmin(
            @RequestParam String username,
            @RequestParam String email,
            @RequestParam String role,
            @RequestParam String password,
            @RequestParam String confirmPassword,
            Model model) {

        username = username.trim().toLowerCase();
        email = email.trim().toLowerCase();

        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match");
            return "admin-register";
        }

        if (!(role.equalsIgnoreCase("ADMIN") || role.equalsIgnoreCase("HR"))) {
            model.addAttribute("error", "Invalid role selected");
            return "admin-register";
        }

        if (userDAO.findByUsername(username) != null) {
            model.addAttribute("error", "Username already exists");
            return "admin-register";
        }

        User admin = new User();
        admin.setUsername(username);
        admin.setEmail(email);
        admin.setPasswordHash(password); // 🔴 NO HASH
        admin.setRole(role.toUpperCase());
        admin.setIsActive(true);

        userDAO.save(admin);

        model.addAttribute("success", "Admin registered successfully. Please login.");
        return "admin-login";
    }

    /* ================= EMPLOYEE LOGIN ================= */

    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String employeeLogin(
            @RequestParam String username,
            @RequestParam String password,
            HttpSession session,
            Model model) {

        username = username.trim().toLowerCase();
        User user = userDAO.findByUsername(username);

        if (user == null ||
            !Boolean.TRUE.equals(user.getIsActive()) ||
            !password.equals(user.getPasswordHash()) ||
            !"EMPLOYEE".equalsIgnoreCase(user.getRole()) ||
            user.getEmployee() == null) {

            model.addAttribute("error", "Invalid username or password");
            return "login";
        }

        session.setAttribute("userId", user.getUserId());
        session.setAttribute("username", user.getUsername());
        session.setAttribute("role", user.getRole());
        session.setAttribute("employeeId", user.getEmployee().getEmployeeId());

        userDAO.updateLastLogin(user.getUserId());
        return "redirect:/employee/dashboard";
    }

    /* ================= EMPLOYEE REGISTER ================= */

    @GetMapping("/register")
    public String showRegisterPage(Model model) {
        model.addAttribute("departments", departmentDAO.findAll());
        return "register";
    }

    @PostMapping("/register")
    public String registerEmployee(
            @RequestParam String firstName,
            @RequestParam String lastName,
            @RequestParam String email,
            @RequestParam String phone,
            @RequestParam @DateTimeFormat(pattern = "yyyy-MM-dd") Date dateOfBirth,
            @RequestParam String gender,
            @RequestParam String employeeCode,
            @RequestParam String designation,
            @RequestParam Integer departmentId,
            @RequestParam @DateTimeFormat(pattern = "yyyy-MM-dd") Date dateOfJoining,
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam String confirmPassword,
            Model model) {

        username = username.trim().toLowerCase();
        email = email.trim().toLowerCase();

        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match");
            return "register";
        }

        if (employeeDAO.findByEmployeeCode(employeeCode) != null) {
            model.addAttribute("error", "Employee code already exists");
            return "register";
        }

        if (employeeDAO.findByEmail(email) != null) {
            model.addAttribute("error", "Email already registered");
            return "register";
        }

        if (userDAO.findByUsername(username) != null) {
            model.addAttribute("error", "Username already taken");
            return "register";
        }

        Department department = departmentDAO.findById(departmentId);
        System.out.println(department);
        if (department == null) {
            model.addAttribute("error", "Invalid department");
            return "register";
        }

        Employee employee = new Employee();
        employee.setEmployeeCode(employeeCode);
        employee.setFirstName(firstName);
        employee.setLastName(lastName);
        employee.setEmail(email);
        employee.setPhone(phone);
        employee.setDateOfBirth(dateOfBirth);
        employee.setGender(gender);
        employee.setDesignation(designation);
        employee.setDateOfJoining(dateOfJoining);
        employee.setEmploymentType("Full-Time");
        employee.setStatus("Active");
        employee.setDepartment(department);

        employeeDAO.save(employee);

        User user = new User();
        user.setUsername(username);
        user.setEmail(email);
        user.setPasswordHash(password); // 🔴 NO HASH
        user.setRole("EMPLOYEE");
        user.setEmployee(employee);
        user.setIsActive(true);

        userDAO.save(user);

        model.addAttribute("success", "Registration successful! Please login.");
        return "login";
    }

    /* ================= LOGOUT ================= */

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
