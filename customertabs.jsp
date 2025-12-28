<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" %>
<%@ page import="java.util.*,javax.mail.*"%>

<%@ page import="javax.mail.internet.*" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<link rel="stylesheet" href="Style_button_text.css">
<title>Untitled Document</title>
<style type="text/css">
<!--
.style2 {
	font-size: 36px;
	color: #FFFFFF;
}
-->
</style>
</head>

<body>
<%@ page import="java.util.*" %>
<%@  page import=" com.sun.speech.freetts.Voice"%>
<%@  page import= "com.sun.speech.freetts.VoiceManager"%>
<%@  page import ="java.text.DateFormat"%>
<%@  page import ="java.text.SimpleDateFormat"%>
<%@  page import ="java.util.Calendar"%>
<%@  page import ="java.util.Date"%>

<%@  include file="db.jsp" %>
<form action="" method="post">
  <div align="center">
    <p>
	<a href="CustomerDeposite.jsp"><input type="button" name="deposite" value="Deposite" /></a>
	<a href="transfer.jsp"><input type="button" name="deposite" value="Transfer" /></a>
      <input type="submit" name="Withdraw" value="Withdraw" />
	  <input type="submit" name="bal" value="Balance Enquiry" />
	  <input type="submit" name="wmini" value="Withdraw Statement" />
	 <input type="submit" name="dmini" value="Deposite Statement" />
	  <input type="submit" name="Lock" value="Lock" />
    </p>
  </div>
</form>
 <p><a href="index.html"> 
  <input type="submit" name="Submit42" value="Exit" />
   </a></p>
 <p align="center" class="style2">
   <% if(request.getParameter("bal")!=null){

 rst=stmt.executeQuery("select * from account where accno='"+session.getAttribute("accno")+"'");      
             if(rst.next()){
                    botSay("Hi "+ rst.getString(1));
					 botSay("Your Current balance is        "+rst.getString(7));
					 
					   botSay("Thank you");
					
					out.print("Current Balance is:"+rst.getString(7));
					
					
                }
}
%>


  <% if(request.getParameter("Withdraw")!=null){
  %>
<form action="" method="post">
  <table width="331" border="1" align="center">
 
   <input type="hidden" name="s1" value="<%= session.getAttribute("pin") %>"  />
   
  <tr>
    <td>Select Place </td>
    <td><select name="s2">
	<option>Chitradurga</option>
	<% rst=stmt.executeQuery("select distinct address from account ");      
	while(rst.next()){
	 %>
	<option><%= rst.getString(1) %></option>
	
	<% } %>
    </select>
    </td>
    </tr>
  <tr>
    <td>&nbsp;</td>
    <td><input type="submit" name="verifyplace" value="Submit" /></td>
  </tr>
</table>

</form>

   <% 
}
%>

 <% if(request.getParameter("verifyplace")!=null){
  %>
  <form action="" method="post">

	<% rst=stmt.executeQuery("select * from account where accno='"+session.getAttribute("accno")+"' and address='"+request.getParameter("s2")+"'  ");      
	if(rst.next()){
	 %>
 %>
<script>

window.open("customerwithdraw.jsp","_self");

</script>

   <% 
   }else{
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
window.open("verifyplaceotp.jsp","_self");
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
}
%>

   <%!   
 
 public void botSay(String s){
       String VOICENAME="kevin16";
       // txtEnter.append("AI: " + s + "\n");
         Voice voice;
        VoiceManager vm=VoiceManager.getInstance();
        voice=vm.getVoice(VOICENAME);
        voice.allocate();
        try{
           
           
             VOICENAME = s;
           
            voice.speak(VOICENAME);
        }catch(Exception e){
            
        }
    }
 
  %>
  </p>
  
  
  <% 
if(request.getParameter("Unlock")!=null){
try{
int x=stmt.executeUpdate("update account set status='Active' where accno='"+session.getAttribute("accno")+"' ");
if(x!=0)
{

%>
<script>
alert("Account locked");
window.open("index.html","_self");
</script>
<%

}

}catch(Exception e){
out.print("error"+e);
}
}
%>
  
  
  
   <% 
if(request.getParameter("Lock")!=null){
try{
int x=stmt.executeUpdate("update account set status='Locked' where accno='"+session.getAttribute("accno")+"' ");
if(x!=0)
{

%>
<script>
alert("Account locked");
window.open("index.html","_self");
</script>
<%

}

}catch(Exception e){
out.print("error"+e);
}
}
%>


   <% 
if(request.getParameter("wmini")!=null){
%>
<table border="1" align="center" bgcolor="#CCCCCC" >
  <tr>
    <td width="231" height="25"><div align="center" class="style1">Acc No</div></td>
    <td width="260"><div align="center" class="style1">Amount</div></td>
    
    <td width="260">Date</td>
  </tr>
  <% rst=stmt.executeQuery("select * from withdraw where accno='"+session.getAttribute("accno")+"'");
while(rst.next()){
 %>

   

  <tr>
    <td>   <%= rst.getString(1) %></td>
    <td>    <%= rst.getString(2) %></td>
    
    <td><%= rst.getString(3) %></td>
  </tr>
  
	

  <% } %>
</table>

 <% 
 }
 %>
 
 
  <% 
if(request.getParameter("dmini")!=null){
%>
<table border="1" align="center" bgcolor="#CCCCCC" >
  <tr>
    <td width="231" height="25"><div align="center" class="style1">Acc No</div></td>
    <td width="260"><div align="center" class="style1">Amount</div></td>
    
    <td width="260">Date</td>
  </tr>
  <% rst=stmt.executeQuery("select * from deposite where accno='"+session.getAttribute("accno")+"'");
while(rst.next()){
 %>

   

  <tr>
    <td>   <%= rst.getString(1) %></td>
    <td>    <%= rst.getString(2) %></td>
    
    <td><%= rst.getString(3) %></td>
  </tr>
  
	

  <% } %>
</table>

 <% 
 }
 %>
</body>
</html>
