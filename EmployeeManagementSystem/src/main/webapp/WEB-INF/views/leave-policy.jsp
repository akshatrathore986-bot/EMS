<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Leave Policy - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Leave Policy</h1>
                    <a href="${pageContext.request.contextPath}/admin/manage-leaves" class="btn btn-outline">Back to Leaves</a>
                </div>
                
                <div class="policy-container">
                    <div class="policy-card">
                        <h2>Company Leave Policy</h2>
                        
                        <div class="policy-section">
                            <h3>1. Casual Leave (CL)</h3>
                            <ul>
                                <li><strong>Entitlement:</strong> 12 days per year</li>
                                <li><strong>Carry Forward:</strong> Not allowed</li>
                                <li><strong>Encashment:</strong> Not allowed</li>
                                <li><strong>Application:</strong> Can be applied for a minimum of half day</li>
                                <li><strong>Notice Period:</strong> Should be applied at least 2 days in advance</li>
                            </ul>
                        </div>
                        
                        <div class="policy-section">
                            <h3>2. Sick Leave (SL)</h3>
                            <ul>
                                <li><strong>Entitlement:</strong> 10 days per year</li>
                                <li><strong>Carry Forward:</strong> Maximum 5 days to next year</li>
                                <li><strong>Encashment:</strong> Not allowed</li>
                                <li><strong>Medical Certificate:</strong> Required for continuous absence of 3 or more days</li>
                                <li><strong>Notice Period:</strong> Should be informed on the same day</li>
                            </ul>
                        </div>
                        
                        <div class="policy-section">
                            <h3>3. Privilege Leave (PL)</h3>
                            <ul>
                                <li><strong>Entitlement:</strong> 15 days per year</li>
                                <li><strong>Carry Forward:</strong> Maximum 30 days cumulative</li>
                                <li><strong>Encashment:</strong> Allowed at year end</li>
                                <li><strong>Application:</strong> Minimum 3 consecutive days</li>
                                <li><strong>Notice Period:</strong> Should be applied at least 15 days in advance</li>
                            </ul>
                        </div>
                        
                        <div class="policy-section">
                            <h3>4. Leave Without Pay (LWP)</h3>
                            <ul>
                                <li><strong>Applicability:</strong> When all paid leaves are exhausted</li>
                                <li><strong>Approval:</strong> Requires management approval</li>
                                <li><strong>Impact:</strong> Salary deduction applicable</li>
                            </ul>
                        </div>
                        
                        <div class="policy-section">
                            <h3>5. Public Holidays</h3>
                            <ul>
                                <li><strong>National Holidays:</strong> As per government calendar</li>
                                <li><strong>Festival Holidays:</strong> 3 optional holidays can be chosen</li>
                            </ul>
                        </div>
                        
                        <div class="policy-section">
                            <h3>6. Maternity/Paternity Leave</h3>
                            <ul>
                                <li><strong>Maternity Leave:</strong> 26 weeks as per law</li>
                                <li><strong>Paternity Leave:</strong> 15 days</li>
                            </ul>
                        </div>
                        
                        <div class="policy-section">
                            <h3>7. General Guidelines</h3>
                            <ul>
                                <li>All leaves must be applied through the EMS portal</li>
                                <li>Approval is subject to work requirements</li>
                                <li>Unauthorized absence will be treated as LWP</li>
                                <li>Leave balances reset on January 1st each year</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
