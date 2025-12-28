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

<div align="center" style="color:blue"><strong>Withdraw Amount </strong></div>
<form id="form1" name="form1" method="post" action="">
  <table width="514" border="1" align="center">
   
    <tr>
      <td><span class="style1">Account Number  </span></td>
      <td><input name="s1" type="text"  value="" pattern="[0-9]{15}" title=" 15 digit   number"  required/></td>
    </tr>
   
    <tr>
      <td><span class="style1">amount  </span></td>
      <td><input name="s2" type="number"  value="" required/></td>
    </tr>
    <tr>
      <td>&nbsp;</td>
      <td><input type="submit" name="Submit" value="withdraw" /></td>
    </tr>
  </table>
</form>
<p>&nbsp;</p>

<% 
if(request.getParameter("Submit")!=null){

String s1=request.getParameter("s1");
String s2=request.getParameter("s2");



try{
rst=stmt.executeQuery("select balanceamt from account where accno="+s1+" and balanceamt>"+s2+"  ");
int bal=0;
if(rst.next()){
int bal1=Integer.parseInt(rst.getString(1));
 int bal2=Integer.parseInt(s2);
 bal=bal1-bal2;



int x=stmt.executeUpdate("insert into withdraw(accno,amount) values('"+s1+"','"+s2+"')");
int y=stmt.executeUpdate("update account set balanceamt='"+Integer.toString(bal)+"' where accno="+s1+"");
if(x!=0){
%>
<script>

alert("withdraw Successfull");
window.open("withdraw.jsp","_self");
</script>
<%
}
}else{

%>
<script>

alert("No sufficient balance ");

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
