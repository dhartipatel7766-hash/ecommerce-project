<%-- 
    Document   : Login
    Created on : 6 Jun 2025, 11:03:37 am
    Author     : dhart
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>

            body {
                font-family: Arial, sans-serif;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                background-color: #f4f4f4;
            }

            .login-container {
                background-color: white;
                padding: 50px;
                border-radius: 8px;
                box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
                width: 400px;

            }

            input {
                width: 100%;
                padding: 10px;
                margin: 8px 0;
                border: 1px solid #ccc;
                border-radius: 4px;
                margin-bottom: 30px;
            }


            button {
                width: 50%;
                padding: 10px;
                background-color: #007bff;
                color: white;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                margin-left: 100px;
            }

            button:hover {
                background-color: #0056b3;
            }
            .text-center{
               text-align: center;
               margin-top: 15px
               
            }
            .small{
                text-decoration: none;
            }

        </style>
    </head>
    <body>
        <form method="post">

            <div class="login-container">
                <h2>Welcome Back!</h2>

                <label for="username">Username</label>
                <input type="text" id="username" placeholder="Enter your username" required>

                <label for="password">Password</label>
                <input type="password" id="password" placeholder="Enter your password" required>

                <button type="submit">Login</button>

                <div class="text-center">
                    <a class="small" href="#">Forgot Password?</a>
                </div>
                <div class="text-center">
                    <a class="small" href="Register.jsp">Create an Account!</a>
                </div>
            </div>
        </form>
    </body>
</html>

