<%@ page import="java.sql.*, javax.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User 테이블</title>
<style type="text/css">
	table, th, td {
		border: 1px solid #ccc;
		border-collapse: collapse;
	}
	th, td {padding: 10px 20px;}
</style>
</head>
<body>

<form >
이름 검색
<input type="text" name="input" />
<input type="submit" value="이름 찾기" /> 
</form>
<br/>

<table>
<tr>
<th>이름</th><th>주소</th><th>e-mail</th><th>전화번호</th>
</tr>

<%
Connection conn = null;
Statement stmt = null;
ResultSet rs = null;
//String input = request.getParameter("input");
// String sql2 = "";
//if ("".equals(input) | input == null) {
// 	sql2 = "SELECT * FROM User";	
//} else {
// 	sql2 = "SELECT * FROM User where dname = " + input;
//}

try {
	String inputdname = request.getParameter("Id");
	String inputaddress = request.getParameter("Address");
	String inputemail = request.getParameter("Email");
	String inputphone = request.getParameter("Phone");
	String sql ="insert into User(dname, address, email, phone) values ('" + inputdname + "','" + inputaddress + "','" + inputemail + "','" + inputphone + "')";
    
	Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3305/spring5fs", "root", "1234");
    stmt = conn.createStatement();
    stmt.executeUpdate(sql);
    rs = stmt.executeQuery("SELECT * FROM User");
    
%>
<%    
    while (rs.next()) {
%> 
<tr>  	
	<td><%=rs.getString("dname") %></td>
	<td><%=rs.getString("address") %></td>
	<td><%=rs.getString("email") %></td>
	<td><%=rs.getString("phone") %></td>
</tr>
<%
    }
} catch (SQLException e) {
    out.println("데이터베이스 오류: " + e.getMessage());
} catch (ClassNotFoundException e) {
    out.println("드라이버를 찾을 수 없습니다: " + e.getMessage());
} finally {
    try {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    } catch (SQLException e) {
        out.println("리소스를 닫는 도중 오류 발생: " + e.getMessage());
    }
}
%>
</table>

</body>
</html>