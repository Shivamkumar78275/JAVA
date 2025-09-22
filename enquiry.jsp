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
  if(btnval.equalsIgnoreCase("save"))//to save the record
  {
	  String t1=request.getParameter("t1");
	  String t2=request.getParameter("t2");
	  String t3=request.getParameter("t3");
	  String t4=request.getParameter("t4");
	  String t5=request.getParameter("t5");
	  String t6=request.getParameter("t6");
	  String t7=request.getParameter("t7");
	  String t8=request.getParameter("t8");
	  String t9=request.getParameter("t9");
	  String t10=request.getParameter("t10");
	  String t11=request.getParameter("t11");
	  String t12=request.getParameter("t12");
	  String t13=request.getParameter("t13");
	  try
	  {
		  Class.forName("oracle.jdbc.driver.OracleDriver");
		  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
		  PreparedStatement psmt=conn.prepareStatement("insert into enquiry values(?,?,?,?,?,?,?,?,?,?,?,?,?)");
		  psmt.setString(1,t1);
		  psmt.setString(2,t2);
		  psmt.setString(3,t3);
		  psmt.setString(4,t4);
		  psmt.setString(5,t5);
		  psmt.setString(6,t6);
		  psmt.setString(7,t7);
		  psmt.setString(8,t8);
		  psmt.setString(9,t9);
		  psmt.setString(10,t10);
		  psmt.setString(11,t11);
		  psmt.setString(12,t12);
		  psmt.setString(13,t13);
		  psmt.executeQuery();
		  JOptionPane.showMessageDialog(null,"your data is succesgully saved...");
	  }
	  catch(Exception e)
	  {
		  JOptionPane.showMessageDialog(null,e.toString());
	  }
  } 
//end of save
//start of allsearch
if(btnval.equalsIgnoreCase("allsearch"))
{
	  try
{
	   Class.forName("oracle.jdbc.driver.OracleDriver");
		  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
		  Statement smt=conn.createStatement();
		  ResultSet rs=smt.executeQuery("select * from enquiry");
		  %>
		  <cennter>
		  <table border=2>
		  <tr>
		  <th>Name</th>
		  <th>Dob</th>
		  <th>Gender</th>
		  <th>Father_Name</th>
		  <th>Correspondenceaddress</th>
		  <th>Contact number</th>
		  <th>Email_id</th>
		  <th>Education_Qualification</th>
		  <th>School</th>
		  <th>CourseInterested</th>
		  <th>Date</th>
		  <th>Counseled_By</th>
		  <th>Signo Of Student</th>
		  </tr>
		  <%
		  while(rs.next())
		  {
		 %>
		  <tr>
		  <th><%=rs.getString(1)%></th>
		  <th><%=rs.getString(2)%></th>
		  <th><%=rs.getString(3)%></th>
		  <th><%=rs.getString(4)%></th>
		  <th><%=rs.getString(5)%></th>
		  <th><%=rs.getString(6)%></th>
		  <th><%=rs.getString(7)%></th>
		  <th><%=rs.getString(8)%></th>
		  <th><%=rs.getString(9)%></th>
		  <th><%=rs.getString(10)%></th>
		  <th><%=rs.getString(11)%></th>
		  <th><%=rs.getString(12)%></th>
		  <th><%=rs.getString(13)%></th>
		  </tr>
		  <%}%>
		  <input type=button value="print" onclick="window.print()">
		 </table>
		 <%}
	     catch(Exception e)
	    {
	    	 out.println(e.toString());
	    }//end of allsearch
}
%>
