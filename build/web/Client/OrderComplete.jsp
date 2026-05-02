<%-- 
    Document   : OrderComplete
    Created on : 21 Jul 2025, 9:39:45 am
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
%>
<%
String billno = request.getParameter("billno");
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <!-- Thank Your Order -->

        <section class="flat-spacing">
            <form method="post">
                <div class="container">
                    <div class="thank-wrap flat-spacing pt-0">
                        <span class="icon d-block">
                            <i class="icon-check-3"></i>
                        </span>
                        <h2 class="title">THANK YOU FOR YOUR ORDER!</h2>
                        <p class="sub-title">You are awesome, Vemus! Thank you so much for your purchase.</p>
                    </div>

                    <div class="s-checkout place-order-wrap">
                        <div class="left-col">
                            <div class="table-order-finish">
                                <%
                                    String userId = session.getAttribute("UserId").toString();

                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    con = DriverManager.getConnection(
                                            "jdbc:mysql://localhost:3306/e_shopping", "root", "admin"
                                    );

                                    // 👉 sabse latest orderId nikaalna
                                    rs = con.createStatement().executeQuery(
                                            "SELECT MAX(OrderId) AS LastOrder FROM order_table WHERE Userid=" + userId
                                    );
                                    int lastOrderId = 0;
                                    if (rs.next()) {
                                        lastOrderId = rs.getInt("LastOrder");
                                    }

                                    // 👉 ab us order ki detail lana
                                    cmd = con.prepareStatement(
                                            "SELECT Orderid, entryDate, TotalAmount, PaymentType "
                                            + "FROM order_table WHERE Orderid=?"
                                    );
                                    cmd.setInt(1, lastOrderId);
                                    rs = cmd.executeQuery();
                                %>

                                <table border="1" cellpadding="5" cellspacing="0">
                                    <thead>
                                        <tr>
                                            <th>Order Number</th>
                                            <th>Order Date</th>
                                            <th>Order Total</th>
                                            <th>Payment Method</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%
                                            if (rs.next()) {
                                        %>
                                        <tr>
                                            <td><%= rs.getInt("OrderId")%></td>
                                            <td><%= rs.getString("EntryDate")%></td>
                                            <td>₹<%= rs.getInt("TotalAmount")%></td>
                                            <td><%= rs.getString("PaymentType")%></td>
                                        </tr>
                                        <% }
                                        %>
                                    </tbody>
                                </table>
                            </div>


                            <div class="flat-spacing">
                                <div class="delivery-progress">
                                    <span class="checkout-bar"></span>
                                    <div class="delivery-step confirmed">
                                        <div class="box-icon">
                                            <i class="icon-check"></i>
                                        </div>
                                        <h6 class="title">Confirmed</h6>
                                        <p class="date text-caption">27 Mar 2025</p>
                                    </div>
                                    <div class="delivery-step">
                                        <div class="box-icon">
                                            <i class="icon-box"></i>
                                        </div>
                                        <h6 class="title">Shipped</h6>
                                        <p class="date text-caption">28 Mar 2025</p>
                                    </div>
                                    <div class="delivery-step">
                                        <div class="box-icon">
                                            <i class="icon-location-2"></i>
                                        </div>
                                        <h6 class="title">Delivered</h6>
                                        <p class="date text-caption">30 Mar 2025</p>
                                    </div>
                                </div>
                            </div>
                            <div class="map d-flex">
                                <iframe
                                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3310.5857104277184!2d151.04672747646993!3d-33.92606072202828!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x6b12bbff3cb96e71%3A0xad3243fb988463dc!2s15%20Yarran%20St%2C%20Punchbowl%20NSW%202196%2C%20Australia!5e0!3m2!1sen!2s!4v1745205637101!5m2!1sen!2s"
                                    width="100%" height="499" style="border:0;" allowfullscreen="" loading="lazy"
                                    referrerpolicy="no-referrer-when-downgrade"></iframe>
                            </div>
                            <div class="flat-spacing-11" >
                                <div class="box-ship-address s-wrap flex-sm-nowrap">
                                    <div class="ship-address-item">
                                        <h6 class="address-title">Shipping address</h6>
                                        <ul class="list-address">
                                            <li>Vemus Pham</li>
                                            <li>15 Yarran st</li>
                                            <li>Punchbowl, NSW</li>
                                            <li>Australia</li>
                                            <li>2196</li>
                                            <li>Vemus@gmail.com</li>
                                        </ul>
                                    </div>
                                    <div class="ship-address-item">
                                        <h6 class="address-title">Billing address</h6>
                                        <ul class="list-address">
                                            <li>Vemus Pham</li>
                                            <li>28 Smith Street</li>
                                            <li>Parramatta, NSW</li>
                                            <li>Australia</li>
                                            <li>2196</li>
                                        </ul>
                                    </div>
                                </div>
                            </div>

                        </div>
                        <div class="right-col">
                            <div class="tf-page-cart-sidebar">
                                <h4 class="checkout-title">ORDER DETAIL</h4>
                                <%
                                    userId = (String) session.getAttribute("UserId");
                                    if (userId == null) {
                                        out.print("<script>alert('Please login first!'); window.location='login.jsp';</script>");
                                        return;
                                    }

                                    int Subtotal = 0;
                                    int orderId = 0;

                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

                                    // Last placed order fetch
                                    cmd = con.prepareStatement("SELECT OrderId FROM order_table WHERE UserId=? ORDER BY OrderId DESC LIMIT 1");
                                    cmd.setString(1, userId);
                                    rs = cmd.executeQuery();
                                    if (rs.next()) {
                                        orderId = rs.getInt("OrderId");
                                    }

                                    // Order detail fetch with product photo
                                    cmd = con.prepareStatement(
                                            "SELECT od.Quantity, od.Price, pt.ProductName, pp.Image "
                                            + "FROM orderdetail_table od "
                                            + "INNER JOIN product_table pt ON pt.ProductId = od.ProductId "
                                            + "LEFT JOIN productphoto_table pp ON pt.ProductId = pp.ProductId "
                                            + "WHERE od.OrderId=?"
                                    );
                                    cmd.setInt(1, orderId);
                                    rs = cmd.executeQuery();
                                %>

                                <ul class="list-order-product">
                                    <%
                                        while (rs.next()) {
                                            int quantity = rs.getInt("Quantity");
                                            int price = rs.getInt("Price");
                                            int total = quantity * price;
                                            Subtotal += total;
                                    %>
                                    <li class="order-item">
                                        <div class="content">
                                            <div class="img-product">
                                                <img src="../<%=rs.getString("Image")%>" alt="Product" class="prd">
                                                <span class="text-caption quantity"><%=quantity%></span>
                                            </div>
                                            <div class="info">
                                                <p class="name"><%=rs.getString("ProductName")%></p>
                                                <span class="variant">Quantity: <%=quantity%></span>
                                            </div>
                                        </div>
                                        <h6 class="price">₹<%=total%></h6>
                                    </li>
                                    <% }%>
                                </ul>

                                <span class="br-line"></span>
                                <ul class="list-total">
                                    <li class="total-item">
                                        <span>SUBTOTAL:</span>
                                        <span>₹<%=Subtotal%></span>
                                    </li>
                                    <%
                                        // Discount logic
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

                                        // Taxes 
                                        int taxes = 7;

                                        // Final 
                                        int finalAmount = Subtotal - dis + shipping + taxes;
                                    %>
                                    <li class="total-item">
                                        <span>DISCOUNT:</span>
                                        <span>₹<%=dis%></span>
                                    </li>
                                    <li class="total-item">
                                        <span>SHIPPING:</span>
                                        <span>₹<%=shipping%></span>
                                    </li>
                                    <li class="total-item">
                                        <span>TAXES:</span>
                                        <span>₹<%=taxes%></span>
                                    </li>
                                </ul>
                                <span class="br-line"></span>
                                <h4 class="last-total d-flex justify-content-between">
                                    <span>GRAND TOTAL:</span>
                                    <span class="total-price-order">₹<%=finalAmount%></span>
                                </h4>


                                <a href="ViewBill.jsp?billNo=<%= billno%>"class="tf-btn btn-fill fw-medium animate-btn w-100"> 
                                    View Bill</a>
                         <a  onclick="window.open('ViewBill.jsp?billNo=<%=billno%>','OrderInvoice','width=1000,height=600,left=200,top=100');">Print Invoice</a>


                    <!--<button name="btnPrint" ><a class="tf-btn btn-fill fw-medium animate-btn w-100"  onclick="window.open('ViewBill.jsp?billno=<>','OrderInvoice','width=1000,height=600,left=200,top=100');"> View Bill</a></button>-->

                            </div>
                                    

                        </div>
                    </div>

                </div>
            </form>
        </section>

        <!-- /Thank Your Order -->
    </body>
</html>
