    <%-- 
    Document   : ViewBill
    Created on : 5 Sept 2025
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
%>
<%
    String billNo = request.getParameter("billNo");
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Invoice</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, sans-serif;
                background: #f9fafc;
                margin: 0;
                padding: 40px;
                color: #333;
            }
            .invoice-container {
                max-width: 900px;
                margin: auto;
                background: #fff;
                border-radius: 12px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.05);
                overflow: hidden;
            }
            /* Header */
            .invoice-header {
                padding: 20px 40px;
                border-bottom: 2px solid #8ab6d6;
                display: flex;
                justify-content: space-between;
                align-items: center;
                background: #f0f6fb;
            }
            .invoice-header h1 {
                margin: 0;
                font-size: 28px;
                font-weight: 700;
                color: #2a4d69;
                text-transform: uppercase;
            }
            .invoice-header img {
                max-height: 50px;
                max-width: 180px;
                object-fit: contain;
            }
            /* Body */
            .invoice-body {
                padding: 30px 40px;
            }
            .bill-info {
                display: flex;
                justify-content: space-between;
                margin-bottom: 30px;
                font-size: 14px;
            }
            .bill-info div {
                line-height: 1.6;
            }
            .bill-info strong {
                color: #2a4d69;
            }
            /* Table */
            table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 25px;
                font-size: 14px;
            }
            table thead {
                background: #8ab6d6;
                color: #fff;
                font-size: 13px;
                text-transform: uppercase;
            }
            table th, table td {
                border: 1px solid #e6edf3;
                padding: 12px;
                text-align: center;
            }
            table tbody tr:nth-child(even) {
                background: #f7fbfe;
            }
            /* Totals */
            .totals {
                text-align: right;
                margin-top: 10px;
            }
            .totals h3 {
                margin: 5px 0;
                font-weight: 500;
            }
            .totals strong {
                font-size: 18px;
                color: #2a4d69;
            }
            /* Footer */
            .invoice-footer {
                background: #f4f7fa;
                padding: 18px 40px;
                text-align: center;
                font-size: 13px;
                color: #555;
                border-top: 1px solid #e0e6ed;
            }
            /* Print Button */
            .btn-print {
                display: inline-block;
                background: #8ab6d6;
                color: #fff;
                padding: 10px 25px;
                text-decoration: none;
                border-radius: 6px;
                font-weight: bold;
                transition: background 0.3s;
                margin-top: 20px;
            }
            .btn-print:hover {
                background: #6a96b9;
            }
        </style>
    </head>
    <body>

        <div class="invoice-container">

            <!-- HEADER -->
            <div class="invoice-header">
                <h1>Invoice</h1>
                <img src="images/logo/logo.svg" alt="Logo" />
            </div>

            <!-- BODY -->
            <div class="invoice-body">

                <%-- Customer + Invoice Info --%>
                <%
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                    String sid = (String) session.getAttribute("sid");
                    cmd = con.prepareStatement("SELECT * FROM shipping_table WHERE Shippingid = ?");
                    cmd.setString(1, sid);
                    rs = cmd.executeQuery();
                    String paymentType = "";
//            String paymentStatus = "";

                    PreparedStatement payCmd = con.prepareStatement(
                            "SELECT PaymentType, PaymentStatus FROM order_table WHERE BillNo = ?"
                    );
                    payCmd.setString(1, billNo);
                    ResultSet rsPay = payCmd.executeQuery();
                    if (rsPay.next()) {
                        paymentType = rsPay.getString("PaymentType");
//                paymentStatus = rsPay.getString("PaymentStatus");
                    }
                    if (rs.next()) {
                %>
                <div class="bill-info">
                    <div>
                        <strong>Billed To:</strong><br>
                        <strong>Name:</strong> <%=rs.getString("Name")%><br>
                        <strong>Mobile:</strong> +91 <%=rs.getString("Mobile")%><br>
                        <strong>Alternate:</strong> +91 <%=rs.getString("AlternateMobile")%><br>
                        <strong>Address:</strong> <%=rs.getString("Address")%>,<%=rs.getString("Pincode")%>
                    </div>
                    <div style="text-align:left;">
                        <strong>Invoice No:</strong> <%=billNo%><br>
                        <strong>Date:</strong> <%= new java.util.Date().toString()%><br>
                        <strong>Payment Type:</strong> <%=paymentType%>
                    </div>
                </div>
                <% } %>

                <%-- Product Table --%>
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Product</th>
                            <th>Qty</th>
                            <th>Unit Price (₹)</th>
                            <th>Total (₹)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            int Subtotal = 0;
                            int count = 1;

                            PreparedStatement orderCmd;
                            orderCmd = con.prepareStatement("SELECT ot.Quantity, ot.Price, ot.Total, pd.ProductName FROM orderdetail_table ot INNER JOIN order_table od ON ot.Orderid = od.Orderid INNER JOIN product_table pd ON ot.Productid = pd.Productid WHERE od.BillNo = ? ");

//                                  orderCmd = con.prepareStatement("SELECT ot.*, od.BillNo,od.TotalAmount,pd.ProductName  FROM orderdetail_table AS ot INNER JOIN  order_table od ON ot.Orderid = od.Orderid  Inner Join product_table pd On ot.Productid = pd.Productid WHERE od.BillNo =?");
                            orderCmd.setString(1, billNo);
                            rs = orderCmd.executeQuery();
                            while (rs.next()) {
                                int rowTotal = rs.getInt("Total");
                                Subtotal += rowTotal;
                        %>
                        <tr>
                            <td><%=count++%></td>
                            <td><%=rs.getString("ProductName")%></td>
                            <td><%=rs.getInt("Quantity")%></td>
                            <td><%=rs.getInt("Price")%></td>
                            <td><%=rowTotal%></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <%
                    con.close();

                    int dis = 0;
                    if (Subtotal >= 500) {
                        dis = Subtotal * 3 / 100;
                    } else if (Subtotal >= 25000) {
                        dis = Subtotal * 10 / 100;
                    } else if (Subtotal >= 40000) {
                        dis = Subtotal * 20 / 100;
                    } else if (Subtotal >= 100000) {
                        dis = Subtotal * 35 / 100;
                    }

                    int shipping;
                    if (Subtotal > 500) {
                        shipping = 0;
                    } else {
                        shipping = 100;
                    }
                    int taxes = 7;

                    int finalAmount = Subtotal - dis + shipping + taxes;
                %>

                <!-- Totals -->
                <div class="totals">
                    <h3>Subtotal: ₹<%=Subtotal%></h3>
                    <h3>Discount: ₹<%=dis%></h3>
                    <h3>Shipping: ₹<%=shipping%></h3>
                    <h3>Taxes ₹<%=taxes%></h3>
                    <h3><strong>Grand Total: ₹<%=finalAmount%></strong></h3>
                </div>

                <!-- Print Button -->
                <div style="text-align:center;">
                    <a href="#" onclick="window.print()" class="btn-print">🖨 Print Invoice</a>
                    <a href="Download.jsp?billNo=<%= billNo%>" class="btn-print">⬇ Download PDF</a>
                </div>

            </div>

            <!-- FOOTER -->
            <div class="invoice-footer">
                <p>Thank you for your purchase!<br> This is a system-generated invoice and does not require a signature.</p>
            </div>

        </div>

    </body>
</html>
