<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Untitled Document</title>
<style type="text/css">
<!--
.style1 {
	color: #FF0000;
	font-weight: bold;
}
.style3 {
	color: #000033;
	font-weight: bold;
}
.style4 {color: #FF0000}
-->
</style>
</head>

<body>
<%@ include file="admintabs.html" %>
<%@ include file="db.jsp" %>
<br />
<br />
<br />
<br />
<br />
<div align="center" class="style3">Account Information Details</div>

<table style="background-color:#E9E9E9;" width="734" height="138" border="1" align="center">
  <tr>
    <td width="231" height="25"><div align="center" class="style1">Name</div></td>
    <td width="260"><div align="center" class="style1">Location</div></td>
    <td width="221"><div align="center" class="style4">Email</div></td>
    <td width="221"><span class="style4">Phone </span></td>
    <td width="221"><span class="style4">Adhar</span></td>
  <td width="221"><span class="style4">Gender</span></td>
    <td width="221"><span class="style4">Balance</span></td>
    <td width="221"><span class="style4">password</span></td>
    <td width="221"><span class="style4">Account Number </span></td>
    <td width="221"><span class="style4">pin</span></td>
	  <td width="221"><span class="style4">Max Amount</span></td>
	   <td width="221"><span class="style4">Account Status</span></td>
	     <td width="221">&nbsp;</td>
  </tr>
  <% rst=stmt.executeQuery("select * from account");
while(rst.next()){
 %>
  <tr>
   
   <form action="" method="post">
  <tr>
    <td>
      <input name="s1" type="text" value="<%= rst.getString(1) %>" size="12" required/></td>
    <td>
      <input type="text" name="s2" value="<%= rst.getString(2) %>" required/></td>
    <td>
      <input type="email" name="s3" value="<%= rst.getString(3) %>" required/></td>
    <td>
      <input name="s4" type="text" value="<%= rst.getString(4) %>" size="10" pattern="[0-9]{10}" title="10 digit phone number"required/></td>
	  <td>
      <input name="s5" type="text" value="<%= rst.getString(5) %>"  readonly="true"  size="12" required/></td>
	  <td>
      <input name="s6" type="text" value="<%= rst.getString(6) %>"  readonly="true"  size="5" /></td>
	  <td>
      <input name="s7" type="text" value="<%= rst.getString(7) %>"  readonly="true"  size="6" /></td>
	  <td>
      <input name="s8" type="text" value="<%= rst.getString(8) %>"  readonly="true"  size="6" /></td>
	   <td>
      <input name="s9" type="text" value="<%= rst.getString(9) %>"  readonly="true"  size="6" /></td>
	   <td>
      <input name="s10" type="text" value="<%= rst.getString(10) %>" readonly="true" size="5" /></td>
	   <td>
      <input name="s11" type="text" value="<%= rst.getString(11) %>"  readonly="true"  size="6" required/></td>
	  
    <td><input name="s9" type="text" value="<%= rst.getString(12) %>"  readonly="true"  size="5"/>
     </td>
    <td><input type="submit" name="Update" value="Update" />
      <input type="submit" name="Delete" value="Delete" /></td>
  </tr>
  </form>
	
  </tr>
  <% } %>
</table>
<br />
<br />

<% 
if(request.getParameter("Update")!=null){
String s1=request.getParameter("s1");
String s2=request.getParameter("s2");
String s3=request.getParameter("s3");
String s4=request.getParameter("s4");
String s5=request.getParameter("s9");

int x=stmt.executeUpdate("update account set name='"+s1+"', address='"+s2+"',email='"+s3+"', phone='"+s4+"' where accno='"+s5+"'");
if(x!=0){
%>
<script>
alert("data Updated");
window.open("Viewaccount.jsp","_self");
</script>


<%

}
}
 %>
 
 
 <% 
if(request.getParameter("Delete")!=null){
String s1=request.getParameter("s1");
String s2=request.getParameter("s2");
String s3=request.getParameter("s3");
String s4=request.getParameter("s4");
String s5=request.getParameter("s9");

int x=stmt.executeUpdate("update account set status='De-Activate' where accno='"+s5+"'");
if(x!=0){
%>
<script>
alert("data Deleted");
window.open("Viewaccount.jsp","_self");
</script>


<%

}
}
 %>

</body>

</html>
