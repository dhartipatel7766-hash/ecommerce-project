<%-- 
    Document   : Register
    Created on : 6 Jun 2025, 10:24:15 am
    Author     : dhart
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registration Page</title>
    </head>
    <style>
        :root {
            --primary-color: #4a6bff;
            --secondary-color: #f8f9fa;
            --accent-color: #ff6b6b;
            --text-color: #333;
            --light-gray: #e9ecef;
            --border-radius: 8px;
            --box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f5f7fa;
            color: var(--text-color);
            line-height: 1.6;
        }

        .container {
            max-width: 800px;
            margin: 40px auto;
            padding: 30px;
            background: white;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            /*            color: var(--primary-color);*/
            color: black;
            font-size: 28px;
        }

        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group {
            flex: 1;
            min-width: 0;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="number"],
        select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: var(--border-radius);
            font-size: 16px;
            transition: border 0.3s ease;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="password"]:focus,
        input[type="number"]:focus,
        select:focus {
            border-color: var(--primary-color);
            outline: none;
            box-shadow: 0 0 0 2px rgba(74, 107, 255, 0.2);
        }

        .radio-group {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-top: 8px;
        }

        .radio-group label {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: normal;
            cursor: pointer;
        }

        input[type="radio"] {
            width: 18px;
            height: 18px;
            accent-color: var(--primary-color);
        }

        .form-actions {
            text-align: center;
            margin-top: 30px;
        }

        .button {
            /*            background-color: var(--primary-color);*/
            background-color: black;
            color: white;
            border: none;
            padding: 12px 30px;
            font-size: 16px;
            border-radius: var(--border-radius);
            cursor: pointer;
            transition: background-color 0.3s ease;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .button:hover {
            background-color: #3a56d4;
        }

        @media (max-width: 768px) {
            .container {
                margin: 20px;
                padding: 20px;
            }

            h2 {
                font-size: 24px;
            }

            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }

        /* Additional styling for better visual hierarchy */
        .form-section {
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--light-gray);

            /*                width: 1000px;*/
            /*                    margin: 100px auto*/
        }

        .form-section:last-child {
            border-bottom: none;
        }

        .form-section-title {
            font-size: 18px;
            color: black;
            margin-bottom: 15px;
            padding-bottom: 5px;
            border-bottom: 2px solid var(--light-gray);
        }

        /* Full width fields */
        .full-width {
            flex: 0 0 100%;
        }
        .text-center{
            text-align: center;
            margin-top: 10px;

        }
        .small{
                text-decoration: none;
            }
    </style>
    <body>
        <form method="post">
            <div class="container">
                <h2>Create an Account!</h2>
                <div class="form-section">
                    <div class="form-section-title">Personal Information</div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="first_name">User Name</label>
                            <input type="text" id="User_name" name="txtUserName" placeholder="Enter your full name" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="txtEmail" placeholder="Enter your email address" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="txtPhone">Phone</label>
                            <input type="number" id="txtPhone" name="txtPhone" placeholder="Enter your phone number" required>
                        </div>

                        <div class="form-group ">
                            <label>Gender</label>
                            <div class="radio-group">
                                <label for="rdoMale">
                                    <input type="radio" name="rdoGender" value="Male" id="rdoMale" required>
                                    Male
                                </label>
                                <label for="rdoFemale">
                                    <input type="radio" name="rdoGender" value="Female" id="rdoFemale" required>
                                    Female
                                </label>
                            </div>
                        </div>

                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="txtPassword" placeholder="Create a password" required>
                        </div>
                        <div class="form-group">
                            <label for="password">Confirm Password</label>
                            <input type="password" id="password" name="txtPassword" placeholder="Confirm password" required>
                        </div>
                    </div>


                    <div class="form-row">
                        <div class="form-group">
                            <label for="dropCountry">Country</label>
                            <select  id="dropCountry" name="dropCountry" required>
                                <option value="">Select your country</option>

                            </select>
                        </div>
                        <div class="form-group">
                            <label for="dropState">State</label>
                            <select id="dropState" name="dropState" required>
                                <option value="">Select your state</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="dropCity">City</label>
                            <select id="dropCity" name="dropCity" >
                                <option value="">Select your city</option>
                                <!-- Options will be populated dynamically -->
                            </select>             
                        </div>

                    </div>
                </div>

                <div class="form-actions">
                    <button type="submit" name="btnSubmit" class="button">Register Account</button>
                </div>

                <div class="text-center">
                    <a class="small" href="forgot-password.html">Forgot Password?</a>
                </div>

                <div class="text-center">
                    <a class="small" href="Login.jsp">Already have an account? Login!</a>
                </div>
            </div>
        </form>

    </body>
</html>
