<%-- 
    Document   : RegistrationForm
    Created on : 20 Aug 2025, 12:05:06 pm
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
<%
    if (request.getParameter("Register") != null) {
        String Name = "", Email = "", Password = "", Mobile = "", Gender = "", Country = "", State = "", City = "", UserType = "", IsVerified = "", Status = "";

        Name = request.getParameter("txtFirstName");
        Email = request.getParameter("txtEmail");
        Password = request.getParameter("txtPassword");
        Mobile = request.getParameter("txtPhone");
        Gender = request.getParameter("rdoGender");
        Country = request.getParameter("dropCountry");
        State = request.getParameter("txtState");
        City = request.getParameter("txtCity");
        UserType = request.getParameter("usertype");
        IsVerified = request.getParameter("isverified");
        Status = request.getParameter("status");

        String filepath = application.getRealPath("/Client/template/registrationSuccesfully.html");
        String htmlContent = new String(Files.readAllBytes(Paths.get(filepath)), "UTF-8");
        htmlContent = htmlContent.replace("[Customer Name]", Name);
        htmlContent = htmlContent.replace("[Customer Email]", Email);

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Select * from registration_table Where Email=? OR mobile=?");
        cmd.setString(1, Email);
        cmd.setString(2, Mobile);
        rs = cmd.executeQuery();
        if (rs.next()) {
            if (rs.getString("Email").equals(rs.getString("Email")) && rs.getString("Mobile").equals(rs.getString("mobile"))) {
                out.print("<script>alert('Mobile and Email already Exists!')</script>");
            } else if (rs.getString("Email").equals(rs.getString("Email"))) {
                out.print("<script>alert('Email  already Exists!')</script>");
            } else if (rs.getString("Mobile").equals(rs.getString("mobile"))) {
                out.print("<script>alert('Mobile  already Exists!')</script>");
            }
        } else {
            cmd = con.prepareStatement("Insert into registration_table values(NULL,?,?,?,?,?,?,?,?,?,?,?,NOW())");
            cmd.setString(1, UserType);
            cmd.setString(2, Name);
            cmd.setString(3, Email);
            cmd.setString(4, Password);
            cmd.setString(5, Mobile);
            cmd.setString(6, Gender);
            cmd.setString(7, Country);
            cmd.setString(8, State);
            cmd.setString(9, City);

            cmd.setString(10, IsVerified);
            cmd.setString(11, Status);
            int row = cmd.executeUpdate();
            con.close();
            if (row > 0) {

                out.print("<script>alert('Data Successfully Stored!')</script>");

                MailSenderClass.SendMail(Email, "welcome", htmlContent, true, true);
                response.sendRedirect("login.jsp");
            } else {
                out.print("<script>alert('Something Wrong')</script>");
            }

            rs.close();
        }
    }


%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Create Account</title>
        <style>
            :root {
                --primary: #4a90e2;
                --primary-dark: #357ABD;
                --background: #f0f2f5;
                --card-bg: #fff;
                --border-radius: 12px;
                --shadow: 0 6px 16px rgba(0,0,0,0.08);
                --text: #333;
                --muted: #777;
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            }

            body {
                background: var(--background);
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
                color: var(--text);
            }

            .container {
                background: var(--card-bg);
                width: 90%;
                max-width: 700px;
                padding: 40px;
                border-radius: var(--border-radius);
                box-shadow: var(--shadow);
                animation: fadeIn 0.6s ease-in-out;
            }

            h2 {
                text-align: center;
                margin-bottom: 25px;
                font-size: 28px;
                color: var(--primary);
            }

            .form-section {
                margin-bottom: 25px;
            }

            .form-section-title {
                font-size: 18px;
                color: var(--primary-dark);
                margin-bottom: 15px;
                border-left: 4px solid var(--primary);
                padding-left: 8px;
                font-weight: 600;
            }

            .form-row {
                display: flex;
                gap: 20px;
                margin-bottom: 18px;
                flex-wrap: wrap;
            }

            .form-group {
                flex: 1;
                min-width: 200px;
            }

            label {
                display: block;
                margin-bottom: 6px;
                font-weight: 600;
                font-size: 14px;
                color: var(--muted);
            }

            input, select {
                width: 100%;
                padding: 12px 14px;
                border: 1px solid #ddd;
                border-radius: 8px;
                font-size: 15px;
                transition: all 0.3s ease;
            }

            input:focus, select:focus {
                border-color: var(--primary);
                outline: none;
                box-shadow: 0 0 0 3px rgba(74,144,226,0.2);
            }

            .radio-group {
                display: flex;
                gap: 15px;
                margin-top: 8px;
            }

            .radio-group label {
                font-weight: normal;
                display: flex;
                align-items: center;
                gap: 6px;
                font-size: 15px;
            }

            input[type="radio"] {
                accent-color: var(--primary);
            }

            .form-actions {
                text-align: center;
                margin-top: 30px;
            }

            .button {
                background: var(--primary);
                color: white;
                border: none;
                padding: 14px 35px;
                font-size: 16px;
                border-radius: var(--border-radius);
                cursor: pointer;
                font-weight: 600;
                text-transform: uppercase;
                transition: background 0.3s ease, transform 0.2s;
            }

            .button:hover {
                background: var(--primary-dark);
                transform: translateY(-2px);
            }

            .form-footer {
                text-align: center;
                margin-top: 18px;
                font-size: 14px;
                color: var(--muted);
            }

            .form-footer a {
                color: var(--primary);
                text-decoration: none;
                font-weight: 600;
            }

            .form-footer a:hover {
                text-decoration: underline;
            }

            @keyframes fadeIn {
                from {
                    opacity: 0;
                    transform: translateY(15px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
        </style>
    </head>
    <body>

        <div class="container">
            <h2>Create New Account</h2>
            <form method="post">
                <!-- Personal Info -->
                <div class="form-section">
                    <div class="form-section-title">Personal Information</div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="first_name">Full Name</label>
                            <input type="text" id="first_name" name="txtFirstName" placeholder="Enter your full name" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="txtEmail" placeholder="Enter your email address" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="txtPassword" placeholder="Create a password" required>
                        </div>
                        <div class="form-group">
                            <label for="txtPhone">Mobile Number</label>
                            <input type="number" id="txtPhone" name="txtPhone" placeholder="Enter your mobile number" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group full-width">
                            <label>Gender</label>
                            <div class="radio-group" name="Gender">
                                <label><input type="radio" name="rdoGender" value="Male" required> Male</label>
                                <label><input type="radio" name="rdoGender" value="Female"> Female</label>
                                <label><input type="radio" name="rdoGender" value="Other"> Other</label>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Location Info -->
                <div class="form-section">
                    <div class="form-section-title">Location Information</div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="dropCountry">Country</label>
                            <select id="dropCountry" name="dropCountry" required>
                                <option value="">-- Select Country --</option>
                                <option value="India">India</option>
                                <option value="USA">USA</option>
                                <option value="UK">UK</option>
                                <option value="Canada">Canada</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="txtState">State</label>
                            <input type="text" id="txtState" name="txtState" placeholder="Enter your state" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="txtCity">City</label>
                            <input type="text" id="txtCity" name="txtCity" placeholder="Enter your city" required>
                        </div>
                    </div>
                    <input type="hidden" value="1" name="usertype">

                    <input type="hidden" value="0" name="isverified">
                    <input type="hidden" value="active" name="status">
                </div>

                <!-- Submit -->
                <div class="form-actions">
                    <button type="submit" name="Register" class="button">Create Account</button>
                </div>
            </form>
            <div class="form-footer">
                Already have an account? <a href="login.jsp">Login here</a>
            </div>
        </div>
    </body>
</html>




