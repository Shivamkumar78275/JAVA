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
	  try
	  {
		  Class.forName("oracle.jdbc.driver.OracleDriver");
		  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
		  /*/Connection conn1=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");/*/
	 
		  PreparedStatement psmt=conn.prepareStatement("insert into class values(?,?)");
		  psmt.setString(1,t1);
		  psmt.setString(2,t2);
		  psmt.executeQuery();
		  /*/psmt=conn1.prepareStatement("insert into class values(?,?)");
		  psmt.setString(1,t1);
		  psmt.setString(2,t2);
		  psmt.executeQuery();/*/
		  JOptionPane.showMessageDialog(null,"your data is successfully saved...");
		  out.println("<script>window.open('class.html','_self') </script>");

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
			  PreparedStatement psmt=conn.prepareStatement("delete from class where class_id=?");
			  psmt.setString(1,t1);
			  psmt.executeQuery();
			  JOptionPane.showMessageDialog(null,"your data is successfully delete...");
			  out.println("<script>window.open('Deleteclass.html','_self') </script>");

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
	  
	   try
	   {
		   Class.forName("oracle.jdbc.driver.OracleDriver");
			  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
			  PreparedStatement psmt=conn.prepareStatement("update class set name=?,class_id=?");
			  psmt.setString(1,t2);
			  psmt.setString(2,t1);
			  psmt.executeQuery();
			  JOptionPane.showMessageDialog(null,"your data is successfully updated...");
			  out.println("<script>window.open('Updateclass.html','_self') </script>");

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
		  ResultSet rs=smt.executeQuery("select * from class");
		  %>
		  <cennter>
		  <table border=2>
		  <tr>
		  <th>Class Id</th>
		  <th>Class name</th>
		  </tr>
		  <%
		  while(rs.next())
		  {
		 %>
		  <tr>
		  <th><%=rs.getString(1)%></th>
		  <th><%=rs.getString(2)%></th>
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
  //end of allsearch
  //start of psearch
  if(btnval.equalsIgnoreCase("psearch"))
  {
	  try
    {
		  String t1=request.getParameter("t1");
	   Class.forName("oracle.jdbc.driver.OracleDriver");
		  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
		  Statement smt=conn.createStatement();
		  ResultSet rs=smt.executeQuery("select * from class where class_id='"+t1+"'");
		  %>
		  <cennter>
		  <table border=2>
		  <tr>
		  <th>Class Id</th>
		  <th>Class name</th>
		  </tr>
		  <%
		  while(rs.next())
		  {
		 %>
		  <tr>
		  <th><%=rs.getString(1)%></th>
		  <th><%=rs.getString(2)%></th>
		  </tr>
		  <%}%>
		  <input type=button value="print" onclick="window.print()">
		 </table>
		 <%}
	     catch(Exception e)
	    {
	    	 out.println(e.toString());
	    }
  }
//end of psearch
//start of SpecialSearch
if(btnval.equalsIgnoreCase("Special_Search"))
{
	
	  try
	    {
		    String col=request.getParameter("s");
			String t1=request.getParameter("t1");
		   Class.forName("oracle.jdbc.driver.OracleDriver");
			  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
			  Statement smt=conn.createStatement();
			  ResultSet rs=smt.executeQuery("select * from class where"+" "+col+"="+"'"+t1+"'");
			  %>
			  <center>
			  <table border=2>
			  <tr>
			  <th>Class Id</th>
			  <th>Class name</th>
			  </tr>
			  <%
			  while(rs.next())
			  {
			 %>
			  <tr>
			  <th><%=rs.getString(1)%></th>
			  <th><%=rs.getString(2)%></th>
			  </tr>
			  <%}%>
			  <input type=button value="print" onclick="window.print()">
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