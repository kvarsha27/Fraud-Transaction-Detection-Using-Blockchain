<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*,javax.swing.JOptionPane" errorPage="" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Untitled Document</title>
<style type="text/css">
<!--
 body {
	background-image: url(images/texture1.jpg);
}
body,td,th {
	color: black;
	font-family: Courier New, Courier, monospace;
	font-weight: bold;
	font-size: 24px;
}

-->
</style>
<style>
.table {
  border-collapse: collapse;
  width: 100%;
}

th, td {
  text-align: left;
  padding: 8px;
}

tr:nth-child(even) {background-color: #f2f2f2;}
.style1 {color: #0000FF;

font-size:14px;}
.style3 {font-size: 18px}
.style6 {font-size: 16px; font-weight: bold; }
.style7 {font-size: 16px}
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

<div align="center" style="color:blue"><strong>Lock and Unlocking </strong></div>
<form id="form1" name="form1" method="post" action="">
  <table width="514" border="1" align="center">
   
    <tr>
      <td><span class="style1">Account Number  </span></td>
      <td><input name="s1" type="text"  value="" pattern="[0-9]{15}" title=" 15 digit   number"  required/></td>
    </tr>
   
    <tr>
      <td><span class="style1">Select Security option </span></td>
      <td><p>
          <label>
            <input name="s2" type="radio" value="Locked" checked="checked" />
            Lock</label>
          <br />
          <label>
            <input type="radio" name="s2" value="Active" />
            Unlock</label>
          <br />
        </p>      </td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td><input type="submit" name="Submit" value="Submit" /></td>
    </tr>
  </table>
</form>
<p>&nbsp;</p>

<% 
if(request.getParameter("Submit")!=null){

String s1=request.getParameter("s1");
String s2=request.getParameter("s2");



try{
int x=stmt.executeUpdate("update account set status='"+s2+"' where accno='"+s1+"' ");
if(x!=0)
{

%>
<script>
alert("Data Updated");

</script>
<%

}else{

%>
<script>
alert("No Such Account Exist");

</script>
<%



}

     }catch(Exception e){
         out.print(e);
     }
}
 %>
 
 

</body>
</html>
