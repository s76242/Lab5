<%-- 
    Document   : jstl_database
    Created on : 12 May 2026, 8:26:38 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<!DOCTYPE html>
<html>
<body>
    <sql:setDataSource var="dbConnection" driver="com.mysql.cj.jdbc.Driver" 
        url="jdbc:mysql://localhost:3306/webappdevlab5" user="root" password=""/>
    <sql:query dataSource="${dbConnection}" var="result">
        SELECT * FROM users;
    </sql:query>
    <table border="1">
        <c:forEach items="${result.rows}" var="row">
            <tr>
                <td>${row.id}</td>
                <td>${row.username}</td>
                <td>${row.roles}</td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>