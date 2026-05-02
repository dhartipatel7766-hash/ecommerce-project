<%@page import="java.sql.*"%>
<%@page import="java.time.LocalDateTime"%>
<%@page import="java.time.format.DateTimeFormatter"%>

<%
    String userId = (String) session.getAttribute("UserId");
    if (userId == null) {
        out.print("<script>alert('Please login first!'); window.location='login.jsp';</script>");
        return;
    }

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

    int grandTotal = 0;
    int discount = 0;
    int shipping = 0;
    int taxes = 7;
    int finalAmount = 0;

    ps = con.prepareStatement("SELECT ct.*, pt.ProductName, pt.ProductPrice FROM cart_table ct INNER JOIN product_table pt ON pt.Productid = ct.Productid WHERE ct.Userid=?");
    ps.setString(1, userId);
    rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Order Page</title>
    </head>
    <body>
        <form method="post">
            <div class="right-col sticky-top" style="top: 15px;">
                <div class="tf-page-cart-sidebar">
                    <h4 class="checkout-title">YOUR CART</h4>

                    <ul class="list-order-product">
                        <%
                            while (rs.next()) {
                                int quantity = rs.getInt("Qty");
                                int price = rs.getInt("ProductPrice");
                                int total = quantity * price;
                                grandTotal += total;
                                String productid = rs.getString("Productid");
                        %>
                        <li class="order-item">
                            <div class="content">
                                <div class="img-product">
                                    <%
                                        PreparedStatement imgPs = con.prepareStatement("SELECT Image FROM productphoto_table WHERE Productid=?");
                                        imgPs.setString(1, productid);
                                        ResultSet imgrs = imgPs.executeQuery();
                                        while (imgrs.next()) {
                                    %>
                                    <img src="../<%=imgrs.getString("Image")%>" alt="" class="prd">
                                    <%
                                        }
                                        imgrs.close();
                                        imgPs.close();
                                    %>
                                </div>
                                <div class="info">
                                    <p class="name"><%=rs.getString("ProductName")%></p>
                                    <span class="variant">Quantity : <%=quantity%></span>
                                </div>
                            </div>
                            <h6 class="price">?<%=price%></h6>
                        </li>
                        <% } %>
                    </ul>

                    <span class="br-line"></span>
                    <ul class="list-total">
                        <%
                            if (grandTotal >= 100000) {
                                discount = grandTotal * 35 / 100;
                            } else if (grandTotal >= 40000) {
                                discount = grandTotal * 20 / 100;
                            } else if (grandTotal >= 25000) {
                                discount = grandTotal * 10 / 100;
                            }

                            shipping = (grandTotal < 500 && grandTotal > 0) ? 100 : 0;
                            finalAmount = grandTotal - discount + shipping + taxes;
                        %>
                        <li class="total-item"><span>SUBTOTAL:</span><span>?<%=grandTotal%></span></li>
                        <li class="total-item"><span>DISCOUNT:</span><span>?<%=discount%></span></li>
                        <li class="total-item"><span>SHIPPING:</span><span>?<%=shipping%></span></li>
                        <li class="total-item"><span>TAXES:</span><span>?<%=taxes%></span></li>
                    </ul>

                    <span class="br-line"></span>
                    <h4 class="last-total d-flex justify-content-between">
                        <span>PAYABLE AMOUNT</span>
                        <span class="total-price-order">?<%=finalAmount%></span>
                        <input type="hidden" name="txtfinalAmount" value="<%=finalAmount%>">
                    </h4>

                    <!-- ? Payment Design Section Added -->
                    <div class="box-ip-payment">
                        <h4 class="checkout-title mb_12">PAYMENT</h4>
                        <p class="sub-title text-main-4">All transactions are secure and encrypted.</p>

                        <div class="payment-method-box" id="payment-method-box">
                            <div class="payment-item">
                                <label for="delivery" class="check-payment collapsed" data-bs-toggle="collapse" data-bs-target="#delivery-payment" aria-controls="delivery-payment">
                                    <input type="radio" name="rdoPayment" class="tf-check-rounded" id="delivery" value="COD" required>
                                    <span class="pay-title">Cash on delivery</span>
                                </label>
                                <div id="delivery-payment" class="collapse" data-bs-parent="#payment-method-box"></div>
                            </div>

                            <div class="payment-item">
                                <label for="paypal" class="check-payment collapsed" data-bs-toggle="collapse" data-bs-target="#paypal-payment" aria-controls="paypal-payment">
                                    <input type="radio" name="rdoPayment" class="tf-check-rounded" id="paypal" value="Online" required>
                                    <span class="pay-title">Online Payment</span>
                                </label>
                                <div id="paypal-payment" class="collapse" data-bs-parent="#payment-method-box"></div>
                            </div>
                        </div>

                        <p class="text-main-4">
                            Your personal data will be used to process your order, support your experience throughout this website, 
                            and for other purposes described in our 
                            <a href="privacy.html" class="fw-medium text-decoration-underline link">privacy policy.</a>
                        </p>
                    </div>

                    <button type="submit" class="tf-btn btn-fill fw-medium animate-btn w-100 mb-5" name="btnPlaceOrder">PLACE ORDER</button>
                </div>
            </div>
        </form>


        <%
            ps = null;
            // ? Place Order Logic
            if (request.getParameter("btnPlaceOrder") != null) {
                String paymentType = request.getParameter("rdoPayment");
                String paymentStatus = paymentType.equals("Online") ? "Paid" : "Unpaid";
                String status = "Pending";
                String orderStatus = "Processing";
                String BillNo = DateTimeFormatter.ofPattern("yyyyMMddHHmm").format(LocalDateTime.now());
                String sid = (String) session.getAttribute("sid");

                sid = request.getParameter("sid");
                session.setAttribute("sid", sid);

                ps = con.prepareStatement("SELECT SUM(Qty) AS TotalQty FROM cart_table WHERE Userid=?");
                ps.setString(1, userId);
                rs = ps.executeQuery();
                int totalQty = 0;
                if (rs.next()) {
                    totalQty = rs.getInt("TotalQty");
                }
                rs.close();
                ps.close();

                if (totalQty > 0) {
                    ps = con.prepareStatement("INSERT INTO order_table VALUES(NULL,?,?,?,?,?,?,?,?,?,NOW())", Statement.RETURN_GENERATED_KEYS);
                    ps.setString(1, BillNo);
                    ps.setString(2, sid); // Dummy shippingId
                    ps.setString(3, userId);
                    ps.setInt(4, finalAmount);
                    ps.setInt(5, totalQty);
                    ps.setString(6, status);
                    ps.setString(7, orderStatus);
                    ps.setString(8, paymentStatus);
                    ps.setString(9, paymentType);
                    ps.executeUpdate();

                    rs = ps.getGeneratedKeys();
                    int orderId = 0;
                    if (rs.next()) {
                        orderId = rs.getInt(1);
                    }
                    rs.close();
                    ps.close();

                    ps = con.prepareStatement("SELECT Productid, Qty FROM cart_table WHERE Userid=?");
                    ps.setString(1, userId);
                    rs = ps.executeQuery();
                    while (rs.next()) {
                        int productId = rs.getInt("Productid");
                        int qty = rs.getInt("Qty");

                        PreparedStatement pricePs = con.prepareStatement("SELECT ProductPrice FROM product_table WHERE Productid=?");
                        pricePs.setInt(1, productId);
                        ResultSet rsPrice = pricePs.executeQuery();
                        int price = 0;
                        if (rsPrice.next()) {
                            price = rsPrice.getInt("ProductPrice");
                        }
                        rsPrice.close();
                        pricePs.close();

                        int total = price * qty;

                        PreparedStatement detailPs = con.prepareStatement("INSERT INTO orderdetail_table VALUES(NULL,?,?,?,?,?)");
                        detailPs.setInt(1, orderId);
                        detailPs.setInt(2, productId);
                        detailPs.setInt(3, price);
                        detailPs.setInt(4, qty);
                        detailPs.setInt(5, total);
                        detailPs.executeUpdate();
                        detailPs.close();
                    }
                    rs.close();
                    ps.close();

                    ps = con.prepareStatement("DELETE FROM cart_table WHERE Userid=?");
                    ps.setString(1, userId);
                    ps.executeUpdate();
                    ps.close();

                    out.print("<script>alert('Your order has been placed successfully!'); window.location='index.jsp?Page=orderConfirmation&billno=" + BillNo + "';</script>");
                } else {
                    out.print("<script>alert('Your cart is empty!');</script>");
                }
            }

            con.close();
        %>
    </body>
</html>
