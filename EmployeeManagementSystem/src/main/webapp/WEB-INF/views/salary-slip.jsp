<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Salary Slip - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Salary Slip</h1>
                    <button onclick="window.print()" class="btn btn-primary">Print Slip</button>
                </div>
                
                <div class="salary-slip">
                    <div class="slip-header">
                        <h2>Employee Management System</h2>
                        <p>Salary Slip for November 2024</p>
                    </div>
                    
                    <div class="slip-body">
                        <div class="employee-info">
                            <div class="info-row">
                                <span class="label">Employee Name:</span>
                                <span class="value">${employee.firstName} ${employee.lastName}</span>
                            </div>
                            <div class="info-row">
                                <span class="label">Employee ID:</span>
                                <span class="value">${employee.employeeCode}</span>
                            </div>
                            <div class="info-row">
                                <span class="label">Designation:</span>
                                <span class="value">${employee.designation}</span>
                            </div>
                            <div class="info-row">
                                <span class="label">Department:</span>
                                <span class="value">${employee.department.deptName}</span>
                            </div>
                            <div class="info-row">
                                <span class="label">Date of Joining:</span>
                                <span class="value"><fmt:formatDate value="${employee.dateOfJoining}" pattern="dd MMM yyyy"/></span>
                            </div>
                        </div>
                        
                        <div class="salary-details">
                            <table class="salary-table">
                                <thead>
                                    <tr>
                                        <th colspan="2">Earnings</th>
                                        <th colspan="2">Deductions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>Basic Salary</td>
                                        <td class="amount">
                                            <fmt:formatNumber value="${employee.annualSalary / 12}" pattern="#,##0.00"/>
                                        </td>
                                        <td>Provident Fund</td>
                                        <td class="amount">
                                            <fmt:formatNumber value="${(employee.annualSalary / 12) * 0.12}" pattern="#,##0.00"/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>HRA (40%)</td>
                                        <td class="amount">
                                            <fmt:formatNumber value="${(employee.annualSalary / 12) * 0.40}" pattern="#,##0.00"/>
                                        </td>
                                        <td>Income Tax</td>
                                        <td class="amount">
                                            <fmt:formatNumber value="${(employee.annualSalary / 12) * 0.10}" pattern="#,##0.00"/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>DA (10%)</td>
                                        <td class="amount">
                                            <fmt:formatNumber value="${(employee.annualSalary / 12) * 0.10}" pattern="#,##0.00"/>
                                        </td>
                                        <td>Professional Tax</td>
                                        <td class="amount">200.00</td>
                                    </tr>
                                    <tr>
                                        <td>Other Allowances</td>
                                        <td class="amount">5,000.00</td>
                                        <td>Other Deductions</td>
                                        <td class="amount">0.00</td>
                                    </tr>
                                    <tr class="total-row">
                                        <td><strong>Gross Earnings</strong></td>
                                        <td class="amount"><strong>
                                            <fmt:formatNumber value="${(employee.annualSalary / 12) * 1.50 + 5000}" pattern="#,##0.00"/>
                                        </strong></td>
                                        <td><strong>Total Deductions</strong></td>
                                        <td class="amount"><strong>
                                            <fmt:formatNumber value="${(employee.annualSalary / 12) * 0.22 + 200}" pattern="#,##0.00"/>
                                        </strong></td>
                                    </tr>
                                </tbody>
                            </table>
                            
                            <div class="net-salary">
                                <span class="label">Net Salary:</span>
                                <span class="value">₹ 
                                    <fmt:formatNumber value="${(employee.annualSalary / 12) * 1.28 + 4800}" pattern="#,##0.00"/>
                                </span>
                            </div>
                        </div>
                    </div>
                    
                    <div class="slip-footer">
                        <p>This is a computer-generated salary slip and does not require a signature.</p>
                        <p>Generated on: <fmt:formatDate value="<%= new java.util.Date() %>" pattern="dd MMM yyyy HH:mm"/></p>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
