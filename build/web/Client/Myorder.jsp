<%-- 
    Document   : Myorder
    Created on : 15 Sept 2025
    Author     : dhart
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
    Connection con = null;
    PreparedStatement cmd = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>My Orders</title>
        <!-- Bootstrap CSS -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
        <style>
            body {
                background-color: #f4f6f9;
            }
            .orders-container {
                margin: 40px auto;
                max-width: 1424px;
            }
            .orders-title {
                font-size: 1.6rem;
                font-weight: 600;
                margin-bottom: 20px;
                text-align: center;
            }
            .table-hover tbody tr:hover {
                background-color: #f9f9f9;
            }
            .product-info img {
                width: 60px;
                height: 60px;
                object-fit: cover;
                margin-right: 10px;
                border-radius: 6px;
            }
            .product-info {
                display: flex;
                align-items: center;
            }
            .product-info div {
                font-size: 0.9rem;
            }
        </style>
    </head>
    <body>

        <div class="container orders-container">
            <h2 class="orders-title">My Orders</h2>
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle text-center">
                    <thead class="table-dark">
                        <tr> <th>#</th>
                            <th>Order No</th>
                            <th>Image</th>
                            <th>Bill No</th>
                            <th>Product Details</th>
                            <th>Price</th>
                            <th>Status</th>
                            <th>View</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            int count = 1;
                            String userId = session.getAttribute("UserId").toString();
                            if (userId != null) {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                cmd = con.prepareStatement("SELECT ot.Orderid, ot.BillNo, ot.Status, od.Quantity, od.Price, pt.Productid, pt.ProductName FROM order_table ot INNER JOIN orderdetail_table od ON ot.Orderid = od.Orderid   INNER JOIN product_table pt ON od.Productid = pt.Productid WHERE ot.Userid = ?");

                                cmd.setString(1, userId);
                                rs = cmd.executeQuery();
                                rs = cmd.executeQuery();

                                while (rs.next()) {

                        %>
                        <tr>
                            <td><%=count++%></td>
                            <td><%= rs.getString("Orderid")%></td>
                            <td>
                                <%
                                    String productid = rs.getString("Productid");
                                    PreparedStatement imgCmd = con.prepareStatement("SELECT Image FROM productphoto_table WHERE Productid=?");
                                    imgCmd.setString(1, productid);
                                    ResultSet imgrs = imgCmd.executeQuery();
                                    if (imgrs.next()) {
                                %>
                                <img src="../<%= imgrs.getString("Image")%>" alt="Product" class="img-fluid rounded" width="120">
                                <%
                                    }
                                %>
                            </td>
                            <td><%= rs.getString("BillNo")%></td>
                            <td class="text-start">
                                <div class="product-info">
                                    <div>
                                        <strong><%= rs.getString("ProductName")%></strong><br>
                                        Qty: <%= rs.getInt("Quantity")%>
                                    </div>
                                </div>
                            </td>
                            <td>₹ <%= rs.getString("Price")%></td>
                            <td><span class="badge bg-success"><%= rs.getString("Status")%></span></td>
                            <td>

                                <a class="btn btn-sm btn-outline-primary" 
                                   onclick="window.open('ViewBill.jsp?billNo=<%= rs.getString("BillNo")%>',
                   'OrderInvoice',
                   'width=1000,height=600,left=200,top=100');
           ">
                                    Print Invoice
                                </a>
                            </td>
                        </tr>
                        <%
                                }

                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>

    </body>
</html>
