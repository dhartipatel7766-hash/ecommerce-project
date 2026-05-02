<%-- 
    Document   : CartDetail
    Created on : 17 Jul 2025, 4:32:33 pm
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%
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
        <div class="container">
            <section class="flat-spacing-2 pb-0">
                <div class="container">
                    <div class="page-title">
                        <div class="breadcrumbs">
                            <ul class="bread-wrap">
                                <li><a href="index.jsp?Page=Home" class="text-main-4 link">Home</a></li>
                                <li class="br-line w-12 bg-main"></li>
                                <li>Cart</li>
                            </ul>
                            <h1 class="heading fw-normal">
                                shopping cart
                            </h1>
                        </div>
                        <!--                        <div class="box-delivery">
                                                    <h6 class="text fw-normal text-uppercase">Spend <span class="fw-medium">$100</span> more to get
                                                        <span class="fw-medium">Free
                                                            Shipping</span>
                                                    </h6>
                                                    <div class="progress-cart tf-progress-ship">
                                                        <div class="value" style="width: 66%;" data-progress="66">
                                                            <i class="icon icon-delivery"></i>
                                                        </div>
                                                    </div>
                                                </div>-->
                    </div>
                </div>
            </section>
            <!--shocart Start-->

            <section class="flat-spacing s-shop-cart each-list-prd">
                <div class="container">
                    <div class="row">

                        <div class="col-xl-8">
                            <div class="left mb-xl-0">
                                <div class="table-shop-cart table-order-detail">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th class="order_product h6 fw-normal">Product</th>
                                                <th class="order_price h6 fw-normal">Price</th>     
                                                <th class="order_quantity h6 fw-normal">Quantity</th>
                                                <th class="order_subtotal h6 fw-normal">Subtotal</th>
                                                <th class="order_subtotal h6 fw-normal">Update</th>
                                                <th class="order_subtotal h6 fw-normal">Delete</th>


                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                // Loop over ResultSet and create a row for each product
                                                String userId = session.getAttribute("UserId").toString();

                                                if (request.getParameter("btnDelete") != null) {
                                                    String cartId = request.getParameter("Cartid");

                                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

                                                    cmd = con.prepareStatement("DELETE FROM cart_table WHERE Cartid=?");
                                                    cmd.setString(1, cartId);

                                                    int result = cmd.executeUpdate();
                                                    con.close();

                                                    if (result > 0) {
                                                        out.print("<script>alert('Product Deleted Successfully.'); window.location.href='index.jsp?Page=CartDetail';</script>");
                                                    } else {
                                                        out.print("<script>alert('Something Went Wrong.');</script>");
                                                    }
                                                }

                                                if (request.getParameter("btnUpdate") != null) {
                                                    String qtyStr = request.getParameter("Qty");
                                                    String cartId = request.getParameter("Cartid");

                                                    int newQty = Integer.parseInt(qtyStr);
                                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

                                                    cmd = con.prepareStatement("UPDATE cart_table SET Qty=? WHERE Cartid=?");
                                                    cmd.setInt(1, newQty);
                                                    cmd.setString(2, cartId);
                                                    int Result = cmd.executeUpdate();
                                                    con.close();

                                                    if (Result > 0) {
                                                        out.print("<script>alert('Quantity Updated Successfully.'); window.location.href='index.jsp?Page=CartDetail';</script>");
                                                    } else {
                                                        out.print("<script>alert('Something Wrong.');</script>");
                                                    }
                                                }

                                                int grandTotal = 0;
                                                Class.forName("com.mysql.cj.jdbc.Driver");
                                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                                cmd = con.prepareStatement("select * from cart_table as ct inner join product_table as pt on pt.Productid = ct.Productid inner join brand_table as bt on bt.Brandid=pt.Brandid where ct.Userid=?");
                                                cmd.setString(1, userId);
                                                rs = cmd.executeQuery();
                                                while (rs.next()) {
                                                    int quantity = rs.getInt("Qty");
                                                    int price = rs.getInt("ProductPrice");
                                                    int total = quantity * price;
                                                    grandTotal += total;

                                            %>
                                            <tr class="file-delete order_item each-prd">
                                        <form method="post">
                                            <td>
                                                <div class="order_product">
                                                    <%                                    String productid = rs.getString("Productid");
                                                        cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                        cmd.setString(1, productid);
                                                        ResultSet imgrs = cmd.executeQuery();
                                                        while (imgrs.next()) {
                                                    %>
                                                    <a href="#" class="image">
                                                        <img src="../<%= imgrs.getString("Image")%>" alt="">
                                                    </a>
                                                    <%
                                                        }
                                                    %>
                                                    <div class="infor">
                                                        <a href="#" class="prd-name h6 fw-normal link">
                                                            <%= rs.getString("ProductName")%>
                                                        </a>
                                                        <p class="prd-type">Rose Gold / 50</p>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="order_price each-price">₹<%= price%></td>
                                            <td>
                                                <div class="order_quantity">
                                                    <div class="wg-quantity style-2">
                                                        <input type="hidden" name="Cartid" value="<%= rs.getString("Cartid")%>">
                                                        <!-- Hidden input for Qty -->
                                                        <input type="hidden" id="qty-<%=rs.getString("Cartid")%>" name="Qty" value="<%= quantity%>">

                                                        <button type="button" onclick="decreaseQty('<%=rs.getString("Cartid")%>', <%=price%>)">-</button>
                                                        <span id="qty-display-<%=rs.getString("Cartid")%>"><%= quantity%></span>
                                                        <button type="button" onclick="increaseQty('<%=rs.getString("Cartid")%>', <%=price%>)">+</button>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="order_subtotal each-subtotal-price" id="subtotal-<%=rs.getString("Cartid")%>">₹<%= total%></td>

                                            <td>
                                                <button type="submit" name="btnUpdate" style="background-color:black; color:white; border:none; padding:8px 16px; border-radius:4px;">
                                                    Update
                                                </button>                               
                                            </td>
                                            <td>

                                                <%
//                                                    userId = (String) session.getAttribute("UserId");
//                                                    String checkoutPage = (userId != null) ? "Checkout.jsp" : "Login.jsp";
                                                %>
                                                <button type="submit" name="btnDelete" 
                                                        style="background-color:red; color:white; border:none; padding:8px 16px; border-radius:4px;">
                                                    Delete
                                                </button>

                                            </td>
                                        </form>
                                        </tr>
                                        <%
                                            } // end while
%>
                                        </tbody>
                                    </table>
                                </div>  
                            </div>
                        </div>
                        <div class="col-xl-4">
                            <div class="right">
                                <div class="checkout-sidebar">
                                    <form mathod="post" class="form-checkout-sidebar">
                                        <div class="form-content">
                                            <h4 class="title-total">
                                                TOTAL:
                                                <span class="each-total-price">₹<%=grandTotal%></span>
                                            </h4>
                                            <p class="tax-text">
                                                Taxes and shipping calculated at checkout
                                            </p>
                                            <span class="br-line"></span>
                                            <div class="checkbox-wrap">
                                                <input id="agree-term" type="checkbox" class="tf-check style-4" required="">
                                                <label for="agree-term">I argee Terms and conditions</label>
                                            </div>
                                        </div>
                                        <button class="button button--primary" type="button" onclick="checkUserSession()">Check out</button>


                                        <%
                                            userId = (String) session.getAttribute("UserId");
                                        %>
                                        <script>
                                            function checkUserSession() {
                                                var user = "<%= (userId != null ? userId : "")%>";
                                                if (user === "") {
                                                    alert('Please login first.');
                                                    window.location.href = 'index.jsp?Page=login';
                                                } else {
                                                    window.location.href = 'index.jsp?Page=Shipping';
                                                }
                                            }
                                        </script>

                                    </form>
                                    <p class="text-caption text-center text-we-accept">We accept</p>
                                    <ul class="paymend-method-list justify-content-center">
                                        <li><a href="#"><img src="images/payment/visa-2.svg" alt=""></a></li>
                                        <li><a href="#"><img src="images/payment/dinner-2.svg" alt=""></a></li>
                                        <li><a href="#"><img src="images/payment/master-3.svg" alt=""></a></li>
                                        <li><a href="#"><img src="images/payment/stripe.svg" alt=""></a></li>
                                        <li><a href="#"><img src="images/payment/paypal.svg" alt=""></a></li>
                                        <li><a href="#"><img src="images/payment/gg-pay-2.svg" alt=""></a></li>
                                        <li><a href="#"><img src="images/payment/apple-pay-2.svg" alt=""></a></li>
                                    </ul>
                                </div>

                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <!--shopcart End-->
            <script>
                function increaseQty(cartId, price) {
                    let qtyInput = document.getElementById("qty-" + cartId);
                    let displaySpan = document.getElementById("qty-display-" + cartId);
                    let currentValue = parseInt(qtyInput.value, 10);

                    qtyInput.value = currentValue + 1;
                    displaySpan.textContent = qtyInput.value;

                    updateSubtotal(cartId, price);
                    updateGrandTotal();
                }

                function decreaseQty(cartId, price) {
                    let qtyInput = document.getElementById("qty-" + cartId);
                    let displaySpan = document.getElementById("qty-display-" + cartId);
                    let currentValue = parseInt(qtyInput.value, 10);

                    if (currentValue > 1) {
                        qtyInput.value = currentValue - 1;
                        displaySpan.textContent = qtyInput.value;

                        updateSubtotal(cartId, price);
                        updateGrandTotal();
                    }
                }

                // Row subtotal update
                function updateSubtotal(cartId, price) {
                    let qty = parseInt(document.getElementById("qty-" + cartId).value, 10);
                    let subtotal = qty * price;
                    document.getElementById("subtotal-" + cartId).textContent = "₹" + subtotal;
                }

                // Grand total update
                function updateGrandTotal() {
                    let subtotals = document.querySelectorAll(".each-subtotal-price");
                    let total = 0;
                    subtotals.forEach(function (td) {
                        total += parseInt(td.textContent.replace("₹", "").trim(), 10);
                    });
                    document.querySelector(".each-total-price").textContent = "₹" + total;
                }
            </script>


        </div>
    </body>
</html>
