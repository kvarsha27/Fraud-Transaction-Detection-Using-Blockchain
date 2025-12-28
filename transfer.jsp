<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*,javax.swing.JOptionPane" errorPage="" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<link rel="stylesheet" href="Style_button_text.css">
<title>Untitled Document</title>
<style type="text/css">
<!--
 body {
	background-image: url(images/bg.jpg);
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

<%@ include file="db.jsp" %>
<form action="" method="post">
  <div align="center">
    <p>
<a href="customertabs.jsp"><input type="button" value="Home" /></a>
     
    </p>
  </div>
</form>
 <p><a href="index.html"> 
  <input type="submit" name="Submit42" value="Exit" />
   </a></p>
<br />
<br />
<br />
<br />
<br />

<div align="center" style="color:blue"><strong>Transfer Amount </strong></div>
<form id="form1" name="form1" method="post" action="">
  <table width="514" border="1" align="center">
   
    <tr>
      <td><span class="style1">From Account Number  </span></td>
      <td><input name="s1" type="text"  value="<%= session.getAttribute("accno") %>" readonly="true"/></td>
    </tr>
   
    <tr>
      <td><span class="style1">amount  </span></td>
      <td><input name="s2" type="number"  value="" required/></td>
    </tr>
	 <tr>
      <td><span class="style1">Enter recepent Account No  </span></td>
      <td><input name="s3" type="number"  value="" required/></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td><input type="submit" name="Submit" value="Transfer" /></td>
    </tr>
  </table>
</form>
<p>&nbsp;</p>

<% 
if(request.getParameter("Submit")!=null){

String s1=request.getParameter("s1");
String s2=request.getParameter("s2");
String s3=request.getParameter("s3");

int amount=Integer.parseInt(s2);
try{
rst=stmt.executeQuery("select balanceamt from account where accno="+s3+"");
if(rst.next()){
int recepentbal=Integer.parseInt(rst.getString(1));
int total_Rece_Amount=recepentbal+amount;
rst=stmt.executeQuery("select balanceamt from account where accno="+s1+"");
int bal=0;
if(rst.next()){
int bal1=Integer.parseInt(rst.getString(1));
 //int bal2=Integer.parseInt(s2);
 bal=bal1-amount;
recepentbal=recepentbal+bal1;
}
int x=stmt.executeUpdate("insert into deposite(accno,amount) values('"+s3+"','"+s2+"')");
int y=stmt.executeUpdate("update account set balanceamt='"+total_Rece_Amount+"' where accno="+s3+"");


int p=stmt.executeUpdate("insert into withdraw(accno,amount) values('"+s1+"','"+s2+"')");
int q=stmt.executeUpdate("update account set balanceamt='"+bal+"' where accno="+s1+"");
if(x!=0){
%>
<script>

alert("Amount Successfull");
window.open("customertabs.jsp","_self");
</script>
<%
}

}else{
%>
<script>

alert("No Such Account Number Exist");
window.open("customertabs.jsp","_self");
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
