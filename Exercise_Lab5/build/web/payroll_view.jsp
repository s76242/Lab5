<%-- 
    Document   : payroll_view
    Created on : 12 May 2026, 9:10:38 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Import JSTL core taglib --%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Payroll System</title>
</head>
<body>
    <h2>Employee Payroll List</h2>
    <table border="1" cellpadding="10">
        <thead>
            <tr style="background-color: #f2f2f2;">
                <th>ID</th>
                <th>Name</th>
                <th>Department</th>
                <th>Basic Salary (RM)</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <%-- Iterate through the list [cite: 139] --%>
            <c:forEach items="${employeeList}" var="emp">
                <tr>
                    <td>${emp.empId}</td>
                    <td>${emp.name}</td>
                    <td>${emp.department}</td>
                    <td>${emp.basicSalary}</td>
                    <td>
                        <%-- Logic Challenge: Salary Status [cite: 140, 141] --%>
                        <c:choose>
                            <c:when test="${emp.basicSalary >= 3000}">
                                <span style="color: blue; font-weight: bold;">Senior</span>
                            </c:when>
                            <c:otherwise>
                                <span style="color: orange;">Junior</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
