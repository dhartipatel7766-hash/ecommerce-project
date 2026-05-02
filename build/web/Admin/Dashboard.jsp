<%-- 
    Document   : Dashboard
    Created on : 3 Jun 2025, 10:33:02 am
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%
    String Status = "", Category = "", State = "", Country = "", City = "";
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>

        <div
            class="d-flex align-items-left align-items-md-center flex-column flex-md-row pt-2 pb-4">
            <div>
                <h3 class="fw-bold mb-3">Dashboard</h3>
                <h6 class="op-7 mb-2">Free Bootstrap 5 Admin Dashboard</h6>
            </div>
            <div class="ms-md-auto py-2 py-md-0">
                <a href="#" class="btn btn-label-info btn-round me-2">Manage</a>
                <a href="#" class="btn btn-primary btn-round">Add Customer</a>
            </div>
        </div>
        <div class="row">
            <!--day wise-->
            <div class="col-sm-6 col-md-4">
                <div class="card card-stats card-round">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-icon" style="margin-right: 15px">
                                <div class="icon-big text-center icon-primary bubble-shadow-small">
                                    <i class="fas fa-users"></i>
                                </div>
                            </div>

                            <div class="col col-stats ms-3 ms-sm-0">
                                <div class="numbers">
                                    <%
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT SUM(TotalAmount) AS totalamount FROM order_table WHERE DATE(entrydate) = CURDATE()");
                                        rs = cmd.executeQuery();
                                        if (rs.next()) {
                                            String totalamount = rs.getString("totalamount");

                                    %>
                                    <p class="card-category">EARNING (TODAY)</p>
                                    <h4 class="card-title"><%=totalamount%></h4>
                                    <%
                                        }

                                    %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-md-4">
                <div class="card card-stats card-round">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-icon">
                                <div class="icon-big text-center icon-info bubble-shadow-small">
                                    <i class="fas fa-user-check"></i>
                                </div>
                            </div>
                            <div class="col col-stats ms-3 ms-sm-0">
                                <div class="numbers">
                                    <%                                                     Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT count(OrderId) as max_order FROM order_table  WHERE DATE(entrydate) = CURDATE()");
                                        rs = cmd.executeQuery();
                                        if (rs.next()) {
                                            String max_order = rs.getString("max_order");

                                    %>
                                    <p class="card-category">TODAY ORDER</p>
                                    <h4 class="card-title"><%=max_order%></h4>
                                    <%
                                        }
                                    %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-md-4">
                <div class="card card-stats card-round">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-icon">
                                <div class="icon-big text-center icon-success bubble-shadow-small">
                                    <i class="fas fa-luggage-cart"></i>
                                </div>
                            </div>
                            <div class="col col-stats ms-3 ms-sm-0">
                                <div class="numbers">
                                    <%
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT count(Userid) as user FROM registration_table  WHERE DATE(entrydate) = CURDATE()");
                                        rs = cmd.executeQuery();
                                        if (rs.next()) {
                                            String user = rs.getString("user");

                                    %>
                                    <p class="card-category">TODAY USER</p>
                                    <h4 class="card-title"><%=user%></h4>
                                    <%
                                        }
                                    %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
        <!--Month wise-->
        <div class="row">
            <!--day wise-->
            <div class="col-sm-6 col-md-4">
                <div class="card card-stats card-round">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-icon" style="margin-right: 15px">
                                <div class="icon-big text-center icon-primary bubble-shadow-small">
                                    <i class="fas fa-users"></i>
                                </div>
                            </div>
                            <div class="col col-stats ms-3 ms-sm-0">
                                <div class="numbers">
                                    <%
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT sum(TotalAmount) as totalamount FROM order_table WHERE datediff(CURDATE(),entrydate) <= 30");
                                        rs = cmd.executeQuery();
                                        if (rs.next()) {
                                            String totalamount = rs.getString("totalamount");

                                    %>
                                    <p class="card-category">EARNING (Month)</p>
                                    <h4 class="card-title"><%=totalamount%></h4>
                                    <%
                                        }

                                    %>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-md-4">
                <div class="card card-stats card-round">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-icon">
                                <div class="icon-big text-center icon-info bubble-shadow-small">
                                    <i class="fas fa-user-check"></i>
                                </div>
                            </div>
                            <div class="col col-stats ms-3 ms-sm-0">
                                <div class="numbers">
                                    <%                                                     Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT count(OrderId) as max_order FROM order_table  WHERE datediff(CURDATE(),EntryDate) <= 30");
                                        rs = cmd.executeQuery();
                                        if (rs.next()) {
                                            String max_order = rs.getString("max_order");

                                    %>
                                    <p class="card-category">MONTH ORDER</p>
                                    <h4 class="card-title"><%=max_order%></h4>
                                    <%
                                        }
                                    %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-md-4">
                <div class="card card-stats card-round">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-icon">
                                <div class="icon-big text-center icon-success bubble-shadow-small">
                                    <i class="fas fa-luggage-cart"></i>
                                </div>
                            </div>
                            <div class="col col-stats ms-3 ms-sm-0">
                                <div class="numbers">
                                    <%
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT count(Userid) as user FROM registration_table  WHERE datediff(CURDATE(),EntryDate) <= 30");
                                        rs = cmd.executeQuery();
                                        if (rs.next()) {
                                            String user = rs.getString("user");

                                    %>
                                    <p class="card-category">MONTH USER</p>
                                    <h4 class="card-title"><%=user%></h4>
                                    <%
                                        }
                                    %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
        <!--yaer wise-->
        <div class="row">
            <!--day wise-->
            <div class="col-sm-6 col-md-4">
                <div class="card card-stats card-round">
                    <div class="card-body">
                        <div class="row align-items-center">
<div class="col-icon" style="margin-right: 15px">
                                <div class="icon-big text-center icon-primary bubble-shadow-small">
                                    <i class="fas fa-users"></i>
                                </div>
                            </div>
                            <div class="col col-stats ms-3 ms-sm-0">
                                <div class="numbers">
                                    <%
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

                                        cmd = con.prepareStatement(
                                                "SELECT SUM(TotalAmount) AS totalamount "
                                                + "FROM order_table "
                                                + "WHERE YEAR(entrydate) = YEAR(CURDATE())"
                                        );

                                        rs = cmd.executeQuery();
                                        if (rs.next()) {
                                            String totalamount = rs.getString("totalamount");
                                    %>
                                    <p class="card-category">EARNING (YEAR)</p>
                                    <h4 class="card-title"><%=totalamount%></h4>
                                    <%
                                        }
                                    %>
                                </div>
                            </div>

                            

                        </div>
                    </div>
                </div>
            </div>

            <div class="col-sm-6 col-md-4">
                <div class="card card-stats card-round">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-icon">
                                <div class="icon-big text-center icon-info bubble-shadow-small">
                                    <i class="fas fa-user-check"></i>
                                </div>
                            </div>
                            <div class="col col-stats ms-3 ms-sm-0">
                                <div class="numbers">
                                    <%                                                     Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement(
                                                "SELECT COUNT(OrderId) AS ordercount FROM order_table WHERE YEAR(entrydate) = YEAR(CURDATE())");

                                        rs = cmd.executeQuery();

                                        if (rs.next()) {
                                            String ordercount = rs.getString("ordercount");


                                    %>
                                    <p class="card-category">MONTH ORDER</p>
                                    <h4 class="card-title"><%=ordercount%></h4>
                                    <%
                                        }
                                    %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-md-4">
                <div class="card card-stats card-round">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-icon">
                                <div class="icon-big text-center icon-success bubble-shadow-small">
                                    <i class="fas fa-luggage-cart"></i>
                                </div>
                            </div>
                            <div class="col col-stats ms-3 ms-sm-0">
                                <div class="numbers">
                                    <%
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT count(Userid) as user FROM registration_table  WHERE YEAR(entrydate) = YEAR(CURDATE())");
                                        rs = cmd.executeQuery();
                                        if (rs.next()) {
                                            String user = rs.getString("user");

                                    %>
                                    <p class="card-category">MONTH USER</p>
                                    <h4 class="card-title"><%=user%></h4>
                                    <%
                                        }
                                    %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>

    </body>
</html>

