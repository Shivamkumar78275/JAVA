<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ page import="javax.swing.*"%>
<%@ page import="java.sql.*" %>
<%
String btnval=request.getParameter("b1");
if(btnval.equalsIgnoreCase("Login"))// for login
{
	String t1=request.getParameter("t1");
	String t2=request.getParameter("t2");
	try
	{
		Class.forName("oracle.jdbc.driver.OracleDriver");
		Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
		Statement smt=conn.createStatement();
		ResultSet rs=smt.executeQuery("select * from login");
		
		
		int f=0;
		while(rs.next())
		{
	
	      if(rs.getString(1).equals("admin") && t1.equals("admin"))
	        {
		      if(rs.getString(2).equals("admin") && t2.equals("admin"))
		       {
			      f=1;
		    	  break;
		       }
	        }
		}
		if(f==1)
			out.println("<script>window.open('register.html')</script>");
		
		else
			out.println("Incorrect ID or Password");
		
	}
	catch(Exception e)
	{
		out.println(e.toString());
	}
		
}
%>

</body>
</html>