package com.ems.daoimpl;

import com.ems.dao.EmployeeDAO;
import com.ems.pojo.Employee;
import org.hibernate.Hibernate;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class EmployeeDAOImpl implements EmployeeDAO {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }

    @Override
    public void save(Employee employee) {
        getCurrentSession().save(employee);
    }

    @Override
    public void update(Employee employee) {
        getCurrentSession().update(employee);
    }

    @Override
    public void delete(Integer employeeId) {
        Employee employee = findById(employeeId);
        if (employee != null) {
            getCurrentSession().delete(employee);
        }
    }

    @Override
    public Employee findById(Integer employeeId) {
        Employee employee = getCurrentSession().get(Employee.class, employeeId);
        if (employee != null && employee.getDepartment() != null) {
            Hibernate.initialize(employee.getDepartment());
        }
        if (employee != null && employee.getReportingManager() != null) {
            Hibernate.initialize(employee.getReportingManager());
        }
        return employee;
    }

    @Override
    public Employee findByEmployeeCode(String employeeCode) {
        Query<Employee> query = getCurrentSession().createQuery(
                "FROM Employee WHERE employeeCode = :code", Employee.class);
        query.setParameter("code", employeeCode);

        Employee employee = query.uniqueResult();

        if (employee != null && employee.getDepartment() != null) {
            Hibernate.initialize(employee.getDepartment());
        }
        return employee;
    }

    @Override
    public Employee findByEmail(String email) {
        Query<Employee> query = getCurrentSession().createQuery(
                "FROM Employee WHERE email = :email", Employee.class);
        query.setParameter("email", email);

        Employee employee = query.uniqueResult();

        if (employee != null && employee.getDepartment() != null) {
            Hibernate.initialize(employee.getDepartment());
        }
        return employee;
    }

    @Override
    public List<Employee> findAll() {
        Query<Employee> query = getCurrentSession().createQuery(
                "FROM Employee ORDER BY employeeId DESC", Employee.class);
        List<Employee> list = query.list();

        for (Employee emp : list) {
            if (emp.getDepartment() != null) {
                Hibernate.initialize(emp.getDepartment());
            }
        }
        return list;
    }

    // ✔ Correct method name as per interface
    @Override
    public List<Employee> findByDepartmentId(Integer departmentId) {
        Query<Employee> query = getCurrentSession().createQuery(
                "FROM Employee WHERE department.departmentId = :deptId", Employee.class);
        query.setParameter("deptId", departmentId);

        List<Employee> list = query.list();
        for (Employee emp : list) {
            if (emp.getDepartment() != null) {
                Hibernate.initialize(emp.getDepartment());
            }
        }
        return list;
    }

    @Override
    public List<Employee> findByStatus(String status) {
        Query<Employee> query = getCurrentSession().createQuery(
                "FROM Employee WHERE status = :status", Employee.class);
        query.setParameter("status", status);

        List<Employee> list = query.list();

        for (Employee emp : list) {
            if (emp.getDepartment() != null) {
                Hibernate.initialize(emp.getDepartment());
            }
        }
        return list;
    }

    @Override
    public long countAll() {
        Query<Long> query = getCurrentSession().createQuery(
                "SELECT COUNT(e) FROM Employee e", Long.class);
        return query.uniqueResult();
    }

    @Override
    public List<Employee> searchEmployees(String searchTerm) {
        Query<Employee> query = getCurrentSession().createQuery(
                "FROM Employee e WHERE "
                        + "e.name LIKE :search OR "
                        + "e.email LIKE :search OR "
                        + "e.employeeCode LIKE :search",
                Employee.class);

        query.setParameter("search", "%" + searchTerm + "%");

        return query.list();
    }

    @Override
    public Long countActiveEmployees() {
        Query<Long> query = getCurrentSession().createQuery(
                "SELECT COUNT(e) FROM Employee e WHERE e.status = 'Active'", Long.class);
        return query.uniqueResult();
    }

    @Override
    public Long countEmployeesByDepartment(Integer departmentId) {
        Query<Long> query = getCurrentSession().createQuery(
                "SELECT COUNT(e) FROM Employee e WHERE e.department.departmentId = :deptId",
                Long.class);
        query.setParameter("deptId", departmentId);
        return query.uniqueResult();
    }
}
