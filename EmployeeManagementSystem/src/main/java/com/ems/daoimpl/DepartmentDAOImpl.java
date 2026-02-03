package com.ems.daoimpl;

import com.ems.dao.DepartmentDAO;
import com.ems.pojo.Department;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class DepartmentDAOImpl implements DepartmentDAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }
    
    @Override
    public void save(Department department) {
        getCurrentSession().save(department);
    }
    
    @Override
    public void update(Department department) {
        getCurrentSession().update(department);
    }
    
    @Override
    public void delete(Integer departmentId) {
        Department department = findById(departmentId);
        if (department != null) {
            getCurrentSession().delete(department);
        }
    }
    
    @Override
    public Department findById(Integer departmentId) {
        return getCurrentSession().get(Department.class, departmentId);
    }
    
    @Override
    public Department findByCode(String deptCode) {
        Query<Department> query = getCurrentSession().createQuery(
            "FROM Department WHERE deptCode = :code", Department.class);
        query.setParameter("code", deptCode);
        return query.uniqueResult();
    }
    
    @Override
    public List<Department> findAll() {
        Query<Department> query = getCurrentSession().createQuery(
            "FROM Department ORDER BY deptName", Department.class);
        return query.list();
    }
}
