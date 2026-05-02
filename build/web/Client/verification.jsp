<%-- 
    Document   : verification
    Created on : 21 Aug 2025
    Author     : dhart
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>


<%
    String UserId = (String) session.getAttribute("UserId");
    String isverified = "0";

    // Database connection
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

    PreparedStatement ps = con.prepareStatement("SELECT isVerified FROM registration_table WHERE Userid=?");
    ps.setString(1, UserId);
    ResultSet rs = ps.executeQuery();
    if (rs.next()) {
        isverified = rs.getString("isVerified");
    }

    // If user already verified, redirect to home
    if ("1".equals(isverified)) {
        response.sendRedirect("index.jsp?Page=Home");
        return;
    }

    // Form submitted
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String otpEntered = request.getParameter("otp1") +
                            request.getParameter("otp2") +
                            request.getParameter("otp3") +
                            request.getParameter("otp4") +
                            request.getParameter("otp5") +
                            request.getParameter("otp6");

        // Get OTP from cookie
        String otpCookie = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("Verifyotp".equals(c.getName())) {
                    otpCookie = c.getValue();
                    break;
                }
            }
        }

        if (otpCookie != null && otpCookie.trim().equals(otpEntered.trim())) {
            // OTP correct => mark user verified
            PreparedStatement ps2 = con.prepareStatement("UPDATE registration_table SET isVerified=1 WHERE Userid=?");
            ps2.setString(1, UserId);
            ps2.executeUpdate();

            // Delete OTP cookie
            Cookie deleteOtp = new Cookie("Verifyotp", "");
            deleteOtp.setMaxAge(0);
            deleteOtp.setPath("/");
            response.addCookie(deleteOtp);

            response.sendRedirect("index.jsp?Page=Home");
            return;
        } else {
%>
            <script>alert("Invalid OTP. Please try again.");</script>
<%
        }
    }

    rs.close();
    ps.close();
    con.close();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>OTP Verification</title>
    <style>
        :root {
            --bg: #f4f6fb;
            --card: #ffffff;
            --text: #1c1f26;
            --muted: #5c667d;
            --accent: #5b8cff;
            --accent-strong: #3a6cff;
        }
        body {
            margin: 0; padding: 0;
            font-family: system-ui, sans-serif;
            background: var(--bg);
            display: grid;
            place-items: center;
            height: 100vh;
        }
        .card {
            max-width: 400px;
            width: 100%;
            background: var(--card);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
            text-align: center;
        }
        h1 { font-size: 1.4rem; margin: 0 0 10px; color: var(--text); }
        p { margin: 0 0 20px; color: var(--muted); font-size: 0.95rem; }
        .otp-input { display: flex; justify-content: center; gap: 10px; margin-bottom: 20px; }
        .otp-input input {
            width: 45px; height: 50px; text-align: center; font-size: 1.3rem;
            border-radius: 10px; border: 1px solid #ccc; outline: none;
        }
        .btn {
            background: var(--accent); color: #fff; border: none;
            padding: 12px 20px; font-size: 1rem; border-radius: 12px;
            cursor: pointer; width: 100%;
        }
        .btn:hover { background: var(--accent-strong); }
        .resend { margin-top: 15px; font-size: 0.9rem; color: var(--muted); }
        .resend a { color: var(--accent-strong); text-decoration: none; font-weight: 500; }
    </style>
</head>
<body>
    <form method="post">
        <div class="card">
            <h1>OTP Verification</h1>
            <p>Enter the 6-digit code sent to your email</p>

            <div class="otp-input">
                <input type="text" maxlength="1" name="otp1" required>
                <input type="text" maxlength="1" name="otp2" required>
                <input type="text" maxlength="1" name="otp3" required>
                <input type="text" maxlength="1" name="otp4" required>
                <input type="text" maxlength="1" name="otp5" required>
                <input type="text" maxlength="1" name="otp6" required>
            </div>

            <button type="submit" class="btn">Verify OTP</button>

            <div class="resend">
                Didn’t get the code? <a href="sendotp.jsp">Resend</a>
            </div>
        </div>
    </form>

    <script>
        // Auto move to next input
        const inputs = document.querySelectorAll(".otp-input input");
        inputs.forEach((input, index) => {
            input.addEventListener("input", () => {
                if (input.value && index < inputs.length - 1) {
                    inputs[index + 1].focus();
                }
            });
            input.addEventListener("keydown", (e) => {
                if (e.key === "Backspace" && !input.value && index > 0) {
                    inputs[index - 1].focus();
                }
            });
        });
    </script>
</body>
</html>
