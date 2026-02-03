package com.ems.dao;

import com.ems.pojo.Employee;
import java.util.List;

public interface EmployeeDAO {

    void save(Employee employee);

    void update(Employee employee);

    void delete(Integer employeeId);

    long countAll();

    Employee findById(Integer employeeId);

    Employee findByEmployeeCode(String employeeCode);

    Employee findByEmail(String email);

    List<Employee> findAll();

    // Correct name
    List<Employee> findByDepartmentId(Integer departmentId);

    List<Employee> findByStatus(String status);

    List<Employee> searchEmployees(String searchTerm);

    Long countActiveEmployees();

    Long countEmployeesByDepartment(Integer departmentId);
}
