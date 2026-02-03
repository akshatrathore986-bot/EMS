package com.ems.dao;

import com.ems.pojo.Department;
import java.util.List;

public interface DepartmentDAO {
    
    void save(Department department);
    
    void update(Department department);
    
    void delete(Integer departmentId);
    
    Department findById(Integer departmentId);
    
    Department findByCode(String deptCode);
    
    List<Department> findAll();
}
