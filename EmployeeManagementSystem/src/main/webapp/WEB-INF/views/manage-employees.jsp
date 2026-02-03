<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Employees - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Manage Employees</h1>
                    <a href="${pageContext.request.contextPath}/admin/add-employee" class="btn btn-primary">Add New Employee</a>
                </div>
                
                <div class="search-filter">
                    <input type="text" id="searchInput" class="form-control" placeholder="Search employees by name, email, or employee code...">
                </div>
                
                <div class="card">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="data-table" id="employeesTable">
                                <thead>
                                    <tr>
                                        <th>Emp Code</th>
                                        <th>Name</th>
                                        <th>Email</th>
                                        <th>Department</th>
                                        <th>Designation</th>
                                        <th>Join Date</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${employees}" var="emp">
                                        <tr>
                                            <td>${emp.employeeCode}</td>
                                            <td>${emp.firstName} ${emp.lastName}</td>
                                            <td>${emp.email}</td>
                                            <td>${emp.department.deptName}</td>
                                            <td>${emp.designation}</td>
                                            <td><fmt:formatDate value="${emp.dateOfJoining}" pattern="dd MMM yyyy"/></td>
                                            <td>
                                                <span class="badge badge-${emp.status == 'Active' ? 'success' : 'danger'}">
                                                    ${emp.status}
                                                </span>
                                            </td>
                                            <td>
                                                <div class="action-buttons">
                                                    <a href="${pageContext.request.contextPath}/admin/employee-details/${emp.employeeId}" 
                                                       class="btn btn-sm btn-info">View</a>
                                                    <a href="${pageContext.request.contextPath}/admin/edit-employee/${emp.employeeId}" 
                                                       class="btn btn-sm btn-warning">Edit</a>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
    <script>
        document.getElementById('searchInput').addEventListener('keyup', function() {
            var searchValue = this.value.toLowerCase();
            var table = document.getElementById('employeesTable');
            var rows = table.getElementsByTagName('tr');
            
            for (var i = 1; i < rows.length; i++) {
                var row = rows[i];
                var text = row.textContent.toLowerCase();
                row.style.display = text.includes(searchValue) ? '' : 'none';
            }
        });
    </script>
</body>
</html>
