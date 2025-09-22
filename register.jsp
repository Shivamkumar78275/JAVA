<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ page import="javax.swing.*" %>
<%@ page import="java.sql.*" %>
<% 
String btnval=request.getParameter("b1");
if(btnval.equalsIgnoreCase("save"))//To Register the record
{
	String t1=request.getParameter("t1");
	String t2=request.getParameter("t2");
	String t3=request.getParameter("t3");
	try
	{
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
	Statement smt=conn.createStatement();
	ResultSet rs=smt.executeQuery("select * from login");

	int f=0;
	while(rs.next())
	{
	
		if(rs.getString(1).equals(t1))
		{
		 
				f=1;
		        break;
		  
		}
     }
		if(f==1)
		   out.println("Id already exist");
		else
		{
	    PreparedStatement psmt=conn.prepareStatement("insert into login values(?,?,?)");
		psmt.setString(1,t1);
		psmt.setString(2,t2);
		psmt.setString(3,t3);
		psmt.executeQuery();
		JOptionPane.showMessageDialog(null,"Your data is successfully saved...");
		out.println("<script>window.open('register.html','_self') </script>");
		}
	}
	catch(Exception e)
    {
	    JOptionPane.showMessageDialog(null,e.toString());
   }
}

%>
</body>
</html>