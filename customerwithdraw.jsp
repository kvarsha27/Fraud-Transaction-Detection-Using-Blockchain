<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*,javax.swing.JOptionPane" errorPage="" %>
<%@ page import="java.util.*,javax.mail.*"%>

<%@ page import="javax.mail.internet.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Untitled Document</title>
<link rel="stylesheet" href="Style_button_text.css">


</head>

<body>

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
      <td><input name="s1" type="text"  value="<%= session.getAttribute("accno") %>" pattern="[0-9]{15}" title=" 15 digit   number"  readonly="true"  required/></td>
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
rst=stmt.executeQuery("select balanceamt from account where accno="+s1+" and maxamount >"+s2+"   ");
if(rst.next()){
rst=stmt.executeQuery("select balanceamt from account where accno="+s1+" and balanceamt>"+s2+"   ");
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
window.open("index.html","_self");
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
}else{
session.setAttribute("amount",s2);
   %>
<script>

alert("you might be fraud please verify your identify by your otp which is send to your registered email ");

</script>
<%

String accno=(String)session.getAttribute("accno");
    int x=stmt.executeUpdate("UPDATE account SET otp = FLOOR( RAND() * (9999-1000) + 100) where accno='"+accno+"'");
	//--------------email
	
	rst=stmt.executeQuery("select otp from account where accno='"+session.getAttribute("accno")+"' ");
if(rst.next()){
	

    // Get recipient's email-ID, message & subject-line from index.html page

    final String to = (String)session.getAttribute("email");

    final String subject = "this is email is regaurding the OTP ";

    final String messg = "your otp is : "+rst.getString(1);

 

    // Sender's email ID and password needs to be mentioned

  final String from = "ourprojectemails@gmail.com";

    final String pass = "oxipcucyayarblht";

 // final String from = "onlineawardssibm@gmail.com";

   // final String pass = "rzgmcdufzuuqwxmm";

    // Defining the gmail host

    String host = "smtp.gmail.com";

 

    // Creating Properties object

    Properties props = new Properties();

 

    // Defining properties

    props.put("mail.smtp.host", host);

    props.put("mail.transport.protocol", "smtp");

    props.put("mail.smtp.auth", "true");

    props.put("mail.smtp.starttls.enable", "true");

    props.put("mail.user", from);

    props.put("mail.password", pass);

    props.put("mail.port", "465");

 

    // Authorized the Session object.

    Session mailSession = Session.getInstance(props, new javax.mail.Authenticator() {

        @Override

        protected PasswordAuthentication getPasswordAuthentication() {

            return new PasswordAuthentication(from, pass);

        }

    });

 

    try {

        // Create a default MimeMessage object.

        MimeMessage message = new MimeMessage(mailSession);

        // Set From: header field of the header.

        message.setFrom(new InternetAddress(from));

        // Set To: header field of the header.

        message.addRecipient(Message.RecipientType.TO,

                new InternetAddress(to));

        // Set Subject: header field

        message.setSubject(subject);

        // Now set the actual message

        message.setText(messg);

        // Send message

        Transport.send(message);

        //result = "Your mail sent successfully....";
		 %>
<script>alert("Your password has sent to your email  successfully....");
window.open("verifyamountotp.jsp","_self");
</script>
<%

    } catch (MessagingException mex) {

        mex.printStackTrace();

       // result = "Error: unable to send mail....";
		%>
<script>alert("Error: unable to send mail....");
//window.open("farmerlogin.jsp","_self");
</script>
<%
}
    }
	
	}
	//-----------------------------email ends------------------


     }catch(Exception e){
         out.print(e);
     }
}
 %>
 
 

</body>
</html>
