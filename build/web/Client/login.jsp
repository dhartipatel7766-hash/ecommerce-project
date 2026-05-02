<%-- 
    Document   : login
    Created on : 20 Aug 2025, 12:22:05 pm
    Author     : dhart
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
%>
<%
    String Email = "", Password = "";
    if (request.getParameter("login") != null) {
        Email = request.getParameter("email");
        Password = request.getParameter("password");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("select * from registration_table where Email=? and Password=?");
        cmd.setString(1, Email);
        cmd.setString(2, Password);
        rs = cmd.executeQuery();
        if (rs.next()) {
            String UserId = rs.getString("Userid");
            String UserName = rs.getString("Name");
            String isverified = rs.getString("isVerified");
            session.setAttribute("UserId", UserId);
            session.setAttribute("UserName", UserName);
            if (isverified.equals("0")) {
                response.sendRedirect("sendotp.jsp");
            } else {
                response.sendRedirect("index.jsp?Page=Home");
            }
        }
    }


%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Login</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: "Poppins", sans-serif;
            }
            body {
                height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
                background: #f5f7fa;
            }
            .login-container {
                width: 350px;
                background: #ffffff;
                border-radius: 12px;
                box-shadow: 0px 6px 15px rgba(0, 0, 0, 0.1);
                padding: 30px;
                animation: fadeIn 1s ease-in-out;
            }
            @keyframes fadeIn {
                from {
                    opacity: 0;
                    transform: translateY(-20px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            .login-container h2 {
                text-align: center;
                margin-bottom: 25px;
                color: #2c3e50;
            }
            .form-group {
                margin-bottom: 18px;
            }
            .form-group label {
                font-size: 14px;
                color: #555;
                margin-bottom: 5px;
                display: block;
            }
            .form-group input {
                width: 100%;
                padding: 12px;
                border-radius: 8px;
                border: 1px solid #ccc;
                font-size: 14px;
                transition: 0.3s;
                background: #fafafa;
            }
            .form-group input:focus {
                border-color: #3498db;
                outline: none;
                background: #fff;
                box-shadow: 0 0 6px rgba(52,152,219,0.4);
            }
            .login-btn {
                width: 100%;
                padding: 12px;
                border: none;
                border-radius: 8px;
                background: #3498db;
                color: white;
                font-size: 16px;
                font-weight: 500;
                cursor: pointer;
                transition: 0.3s;
            }
            .login-btn:hover {
                background: #2980b9;
                transform: translateY(-2px);
            }
            .form-footer {
                text-align: center;
                margin-top: 18px;
                font-size: 14px;
                color: #555;
            }
            .form-footer a {
                color: #3498db;
                text-decoration: none;
                font-weight: 500;
            }
            .form-footer a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <div class="login-container">
            <h2>Login</h2>
            <form method="post" action="">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="Enter your email" required>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter your password" required>
                </div>
                <button type="submit" class="login-btn" name="login">Login</button>
                <div class="form-footer">
                    <p>Don’t have an account? <a href="RegistrationForm.jsp">Register here</a></p>
                    
                </div>
            </form>
        </div>
    </body>
</html>



