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
   if(btnval.equalsIgnoreCase("login"))
   {
 	  try
     {  
 		 String t1=request.getParameter("t1");
 		   String t2=request.getParameter("t2");
 	   Class.forName("oracle.jdbc.driver.OracleDriver");
 		  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","hotel","hotel");
 		  Statement smt=conn.createStatement();
 		  ResultSet rs=smt.executeQuery("select * from login");
 		
 		  int f=0,k=0;
 		  while(rs.next())
 			  
 		  {
 			  if(rs.getString(1).equals(t1) && (rs.getString(2).equals(t2)))
 			  {
 				f=0;
 				if(Integer.parseInt(rs.getString(3))>0)
 				{
 					 PreparedStatement psmt=conn.prepareStatement("update login set counter=counter-1 where logid=? and logpwd=?");
 					  psmt.setString(1,t1);
 					  psmt.setString(2,t2);
 					  psmt.executeQuery();
 					  out.println("<script>window.open('MyMenu.html')</script>");
 					 break;
 				}
 				else
 				{
 					k=1;
 					break;
 				}
 					
 			}
 		else
 			  {
 				  f=1;
 			  }
 		  }
 		  if(f==1)
 		  {
 			 JOptionPane.showMessageDialog(null,"Invalid id or Password");
 		  }
 		  if(k==1)
 		  {
 			 JOptionPane.showMessageDialog(null,"Re-register");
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