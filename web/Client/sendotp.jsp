<%-- 
    Document   : sendotp
    Created on : 20 Aug 2025, 3:31:44 pm
    Author     : dhart
--%>
<%@page import="GmailSender.MailSenderClass"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="java.nio.file.*" %>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            :root {
                --bg: #f4f6fb;            /* Light background */
                --card: #ffffff;          /* White card */
                --text: #1c1f26;          /* Dark text */
                --muted: #5c667d;         /* Soft grey text */
                --accent: #5b8cff;        /* Primary button */
                --accent-strong: #3a6cff;
                --danger: #ff5577;
            }
            * {
                box-sizing: border-box;
            }
            body {
                margin: 0;
                padding: 24px;
                font-family: system-ui, -apple-system, Segoe UI, Roboto, Ubuntu, Cantarell, Noto Sans, "Helvetica Neue", Arial;
                background: radial-gradient(1200px 600px at 10% -10%, #dfe7ff, transparent),
                    radial-gradient(1000px 600px at 110% 10%, #f0f4ff, transparent),
                    var(--bg);
                color: var(--text);
                min-height: 100vh;
                display: grid;
                place-items: center;
            }

            .card {
                width: 100%;
                max-width: 560px;
                background: linear-gradient(180deg, rgba(0,0,0,0.02), rgba(0,0,0,0) 160px), var(--card);
                border: 1px solid rgba(0,0,0,0.08);
                border-radius: 20px;
                padding: 20px;
                box-shadow: 0 8px 30px rgba(0,0,0,0.08);
                position: relative;
            }

            .header {
                display: flex;
                gap: 12px;
                align-items: center;
            }
            .avatar {
                width: 44px;
                height: 44px;
                border-radius: 12px;
                background: linear-gradient(135deg, #dde6ff, #c9d7ff);
                display: grid;
                place-items: center;
                font-weight: 700;
                color: #3a4b7c;
            }

            .titlewrap {
                flex: 1;
            }
            .title {
                margin: 0;
                font-size: 1.05rem;
            }
            .subtitle {
                margin: 2px 0 0;
                font-size: .9rem;
                color: var(--muted);
            }

            .badge {
                display: inline-flex;
                align-items: center;
                gap: 6px;
                background: rgba(255, 85, 119, 0.1);
                color: var(--danger);
                border: 1px solid rgba(255,85,119,0.3);
                padding: 6px 10px;
                border-radius: 999px;
                font-size: .82rem;
            }
            .badge svg {
                width: 16px;
                height: 16px;
            }

            .panel {
                margin-top: 16px;
            }

            #otpgenerator{
                /*                /visibility: hidden;/*/
                display: none;
            }

        </style>
    </head>
    <body>
                <%
            String userId = session.getAttribute("UserId").toString();
//            String userEx = "1";
            String email = "";
//            String emailex = "dhartipatel7766@gmail.com";
            if (request.getParameter("sendOtp") != null) {
//
                Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                cmd = con.prepareStatement("select * from registration_table where Userid=?");
                cmd.setString(1, userId);
                rs = cmd.executeQuery();
                while (rs.next()) {
                    email = rs.getString("Email");

                }

//                        out.print("hello");
                String otpgen = request.getParameter("otphidden");
//                out.print(otpgen);
                String filePath = application.getRealPath("/Client/template/verifyotp.html");
                String htmlContent = new String(Files.readAllBytes(Paths.get(filePath)), "UTF-8");
                htmlContent = htmlContent.replace("{{otp}}", otpgen);
                boolean otpsent = MailSenderClass.SendMail(email, "Email Verification", htmlContent, true, true);
                if (otpsent) {
                    out.print("<script>alert('OTP sent successfully');</script>");

//                    cookies set kroooo
                    Cookie otp = new Cookie("Verifyotp", otpgen);
                    otp.setMaxAge(60*10);
                    response.addCookie(otp);

                    response.sendRedirect("verification.jsp");
                } else {
                    out.print("<script>alert('trouble');</script>");

                }
            }


        %>
        <form method="post">
            <div class="card" role="region" aria-labelledby="verify-title">
                <div class="header">
                    <div class="avatar" aria-hidden="true">UNV</div>
                    <div class="titlewrap">
                        <h1 id="verify-title" class="title">You're not a verified user</h1>
                        <p class="subtitle">Verify your account to continue using all features.</p>
                    </div>
                    <span class="badge" title="Unverified">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
                        Unverified
                    </span>
                </div>

                <div class="panel" aria-describedby="verify-desc">
                    <p id="verify-desc" class="hint">
                        Send a one-time password (OTP) to your registered email

                    </p>

                    <div class="actions">
                        <button class="btn-primary" type="submit" name="sendOtp" onclick="getRandomNum()">Send OTP</button>
                        <!--<a href="#" class="btn btn-primary btn-lg">Send OTP</a>-->
                        <input type="hidden" id="otphidden" name="otphidden">   
                        <!--<p id="otpgenerator"></p>-->

                    </div>

                    <p class="hint" style="margin-top:10px">We never share your email. Standard rates may apply if you opt for SMS later.</p>
                </div>
            </div>
        </form>
          <script>


            function getRandomNum() {

                const numbers = '1234567890';
                let OTP = "";

                for (i = 0; i < 6; i++) {
                    OTP += numbers[Math.floor(Math.random() * numbers.length)];
                }

//                document.getElementById("otpgenerator").innerText = "Your Otp:" + OTP;
                document.getElementById("otphidden").value = OTP;
                return true;
            }

        </script>
    </body>
</html>
