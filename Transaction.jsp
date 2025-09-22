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
	 
	  try
	  {
		  Class.forName("oracle.jdbc.driver.OracleDriver");
		  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
		  PreparedStatement psmt=conn.prepareStatement("insert into Transaction values(?,?,?,?,?,?,?)");
		  psmt.setString(1,t1);
		  psmt.setString(2,t2);
		  psmt.setString(3,t3);
		  psmt.setString(4,t4);
		  psmt.setString(5,t5);
		  psmt.setString(6,t6);
		  psmt.setString(7,t7);
		  psmt.executeQuery();
		  JOptionPane.showMessageDialog(null,"your data is successfully saved...");
		  out.println("<script>window.open('transaction.html','_self') </script>");
	  }
	  catch(Exception e)
	  {
		  JOptionPane.showMessageDialog(null,e.toString());
	  }
  } 
//end of save
  //to delete a record
  if(btnval.equalsIgnoreCase("Delete"))
  {
	   String t1=request.getParameter("t1");
	   try
	   {
		   Class.forName("oracle.jdbc.driver.OracleDriver");
			  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
			  //out.println("Connected");
			  PreparedStatement psmt=conn.prepareStatement("delete from transaction where tran_id=?");
			  psmt.setString(1,t1);
			  psmt.executeQuery();
			  JOptionPane.showMessageDialog(null,"your data is successfully delete...");
			  out.println("<script>window.open('Deletetransaction.html','_self') </script>");
	   }
	   catch(Exception e)
	   {
		   JOptionPane.showMessageDialog(null,e.toString());
	   }
  }
//end of delete
//start of update
if(btnval.equalsIgnoreCase("Update"))
  {
	   String t1=request.getParameter("t1");
	   String t2=request.getParameter("t2");
	   String t3=request.getParameter("t3");
	   String t4=request.getParameter("t4");
	   String t5=request.getParameter("t5");
	   String t6=request.getParameter("t6");
	   String t7=request.getParameter("t7");
	   try
	   {
		   Class.forName("oracle.jdbc.driver.OracleDriver");
			  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
			  PreparedStatement psmt=conn.prepareStatement("update transaction set name=?,cust_id=?,payment_id=?,emp_id=?,reser_id=?,tran_date=? where tran_id=?");
			  psmt.setString(1,t2);
			  psmt.setString(2,t3);
			  psmt.setString(3,t4);
			  psmt.setString(4,t5);
			  psmt.setString(5,t6);
			  psmt.setString(6,t7);
			  psmt.setString(7,t1);
			  psmt.executeQuery();
			  JOptionPane.showMessageDialog(null,"your data is successfully updated...");
			  out.println("<script>window.open('Updatetransaction.html','_self') </script>");
	   }
	   catch(Exception e)
	   {
		   JOptionPane.showMessageDialog(null,e.toString());
	   }
  }
//end of update
//start of allsearch
if(btnval.equalsIgnoreCase("allsearch"))
{
	  try
{
	   Class.forName("oracle.jdbc.driver.OracleDriver");
		  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
		  Statement smt=conn.createStatement();
		  ResultSet rs=smt.executeQuery("select * from transaction");
		  %>
		  <cennter>
		  <table border=2>
		  <tr>
		  <th>Transaction ID</th>
		  <th>Name</th>
		  <th>Customer ID</th>
		  <th>Payment ID</th>
		  <th>Employee ID</th>
		  <th>Reservation ID</th>
		  <th>Transaction Date</th>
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
		  </tr>
		  <%}%>
		  <input type=button value="Print" onclick="window.print()">
		 </table>
		 <%}
	     catch(Exception e)
	    {
	    	 out.println(e.toString());
	    }//end of allsearch

}
//start of psearch
if(btnval.equalsIgnoreCase("psearch"))
{
	  try
{
		  String t1=request.getParameter("t1");
	   Class.forName("oracle.jdbc.driver.OracleDriver");
		  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
		  Statement smt=conn.createStatement();
		  ResultSet rs=smt.executeQuery("select * from transaction where tran_id='"+t1+"'");
		  %>
		  <cennter>
		  <table border=2>
		  <tr>
		  <th>Transaction ID</th>
		  <th>Name</th>
		  <th>Customer ID</th>
		  <th>Payment ID</th>
		  <th>Employee ID</th>
		  <th>Reservation ID</th>
		  <th>Transaction Date</th>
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
		  </tr>
		  <%}%>
		  <input type=button value="Print" onclick="window.print()">
		 </table>
		 <%}
	     catch(Exception e)
	    {
	    	 out.println(e.toString());
	    }//end of psearch

}
//starting of Special Search
if(btnval.equalsIgnoreCase("Special_Search"))
{
	
	  try
	    {
		    String col=request.getParameter("s");
			String t1=request.getParameter("t1");
		   Class.forName("oracle.jdbc.driver.OracleDriver");
			  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
			  Statement smt=conn.createStatement();
			  ResultSet rs=smt.executeQuery("select * from transaction where"+" "+col+"="+"'"+t1+"'");
			  %>
			  <center>
			  <table border=2>
			  <tr>
			  <th>Transaction ID</th>
		  	<th>Name</th>
		  	<th>Customer ID</th>
		  	<th>Payment ID</th>
		  	<th>Employee ID</th>
		  	<th>Reservation ID</th>
		  	<th>Transaction Date</th>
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
			  </tr>
			  <%}%>
			  <input type=button value="Print" onclick="window.print()">
			 </table>
			 <%}
		     catch(Exception e)
	        {
		    	 out.println(e.toString());
		    }
	}
%>
</body>
</html>