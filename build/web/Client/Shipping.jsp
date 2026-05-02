<%-- 
    Document   : Shipping
    Created on : 17 Jul 2025, 3:36:26 pm
    Author     : dhart
--%>

<%@page import="java.time.LocalDateTime"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.sql.*" %>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
%>


<%
    String userId = session.getAttribute("UserId").toString();
%>
<%
    if (request.getParameter("AddressSubmit") != null) {
        String Name = "", Mobile = "", AlternateMobile = "", Address = "", Locality = "", Landmark = "", Pincode = "", CountryId = "", StateId = "", CityId = "", AddressType = "", AlternativeAdd = "";
        Name = request.getParameter("textName");
        Mobile = request.getParameter("textPhone");
        AlternateMobile = request.getParameter("txtAlterMobile");
        Address = request.getParameter("textAdd");
        Locality = request.getParameter("textLocality");
        Landmark = request.getParameter("txtLandmark");
        Pincode = request.getParameter("textPincode");
        CountryId = request.getParameter("dropCountry");
        StateId = request.getParameter("dropState");
        CityId = request.getParameter("dropCity");
//        AddressType = request.getParameter("status");
        AddressType = request.getParameter("AddressTypes");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Select * from shipping_table Where Mobile=?");
        cmd.setString(1, Mobile);
        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('This Mobile Is Already Exist')</script>");
        } else {
            cmd = con.prepareStatement("Insert into shipping_table values(NULL,?,?,?,?,?,?,?,?,?,?,?,?,?, NOW())");
            cmd.setString(1, userId);
            cmd.setString(2, Name);
            cmd.setString(3, Mobile);
            cmd.setString(4, AlternateMobile);
            cmd.setString(5, Address);
            cmd.setString(6, Locality);
            cmd.setString(7, Landmark);
            cmd.setString(8, Pincode);
            cmd.setString(9, CountryId);
            cmd.setString(10, StateId);
            cmd.setString(11, CityId);
            cmd.setString(12, AddressType);
            cmd.setString(13, "1");
            int row = cmd.executeUpdate();
            if (row > 0) {
                out.print("<script>alert('Your Data is Successfully Store.')</script>");
            } else {
                out.print("<script>alert('Something wrong in your database.')</script>");
            }
        }
    }
%>


<%
    boolean showForm = request.getParameter("showForm") != null;

%>

<%    if (request.getParameter("OrderPlace") != null) {

        // Generate Bill ID using datetime
        userId = session.getAttribute("UserId").toString();
        java.time.format.DateTimeFormatter dtf = java.time.format.DateTimeFormatter.ofPattern("yyyyMMddHHmmss");
        String BillId = "BILL-" + userId + "-" + dtf.format(java.time.LocalDateTime.now());
        // Example: BILL-101-20250901124601
    }
%>




<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            .delivery {
                background: white; /* Light blue background */
                border-radius: 12px;
                box-shadow: 0 6px 18px rgba(0,0,0,0.1);
                padding: 20px;
                margin: 20px 0;
                max-width: 838px;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                transition: transform 0.3s, box-shadow 0.3s;
            }

            .delivery:hover {
                transform: translateY(-5px);
                box-shadow: 0 12px 24px rgba(0,0,0,0.15);
            }

            .sheader {
                font-weight: 600;
                font-size: 16px;
                color: #004080;
                margin-bottom: 12px;
                display: flex;
                align-items: center;
                gap: 10px;
                border-radius: 50%
            }

            .sheader span {
                background: #0073e6; /* Blue badge */
                color: #fff;
                padding: 4px 10px;
                border-radius: 8px;
                font-size: 14px;
            }

            .saddress-content h4 {
                margin: 0 0 6px 0;
                font-size: 18px;
                color: #004080;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .shome-badge {
                background: #3399ff; /* Lighter blue */
                color: #fff;
                font-size: 18px;
                padding: 2px 4px;
                border-radius: 8px;
                width: 50px;
                text-align: center;
            }

            .saddress-content p {
                margin: 4px 0;
                color: #003366;
                font-size: 14px;
            }

            .saddress-content p.address {
                line-height: 1.5;
            }

            .deliver-btn {
                display: inline-block;
                margin-top: 12px;
                padding: 10px 20px;
                background: #e6f2ff; /* Bright blue button */
                color: black;
                border-radius: 8px;
                text-decoration: none;
                font-weight: 600;
                transition: background 0.3s;
                transition: background 0.3s;
                margin-left: 325px;
            }

            .deliver-btn:hover {
                background: #0073e6; /* Darker blue on hover */
            }
            .footer{
                text-align: center;
            }
        </style>
    </head>
    <body>
        <form method="post" class=" style-border">
            <div class="container" style="background-color: white; ">
                <section class="flat-spacing-2 pb-0">
                    <div class="container">
                        <div class="page-title">
                            <div class="breadcrumbs">
                                <ul class="bread-wrap">
                                    <li><a href="index.jsp?Page=Home" class="text-main-4 link-secondary">Home</a></li>
                                    <li class="br-line w-12 bg-main"></li>
                                    <li>Cart</li>
                                </ul>
                                <h1 class="heading fw-normal text-uppercase">
                                    checkout
                                </h1>
                            </div>
                        </div>
                    </div>
                </section>
                <section class="flat-spacing">
                    <div class="container">
                        <div class="s-checkout flex-xl-nowrap">
                            <div class="left-col">
                                <div class="s-wrap">
                                    <% if (showForm) { %>
                                    <div class="box-ip-checkout">

                                        <h4 class="checkout-title">DELIVERY</h4>
                                        <div class="form-content-2">
                                            <div class="cols tf-grid-layout sm-col-2">
                                                <fieldset class="tf-field-2">
                                                    <input class="tf-input" type="text" name="textName" value="" placeholder="" required="">
                                                    <label class="tf-lable">First name</label>
                                                </fieldset>
                                                <fieldset class="tf-field-2">
                                                    <input class="tf-input" type="text" name="textPhone" placeholder="" required="">
                                                    <label class="tf-lable">Mobile</label>
                                                </fieldset>
                                            </div>
                                            <div class="cols tf-grid-layout sm-col-2">
                                                <fieldset class="tf-field-2">
                                                    <input class="tf-input" type="text" name="textPincode" value="" placeholder="" required="">
                                                    <label class="tf-lable">Pincode</label>
                                                </fieldset>
                                                <fieldset class="tf-field-2">
                                                    <input class="tf-input" type="text" name="textLocality" placeholder="" required="">
                                                    <label class="tf-lable">Locality</label>
                                                </fieldset>
                                            </div>

                                            <fieldset class="tf-field-2">
                                                <input class="tf-input" type="text" name="textAdd" placeholder="" required="">
                                                <label class="tf-lable">Address</label>
                                            </fieldset>
                                            <div class="cols tf-grid-layout sm-col-2 md-col-3">
                                                <fieldset class="tf-field-2">

                                                    <div class="tf-select">
                                                        <select class="w-100" id="dropCountryid" name="dropCountry" onchange="dropContryChangeEvent()" required="">
                                                            <option value="Country">Choose Country</option>
                                                            <%                                                                Class.forName("com.mysql.cj.jdbc.Driver");
                                                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                                                cmd = con.prepareStatement("Select * From country_table ");
                                                                rs = cmd.executeQuery();
                                                                while (rs.next()) {
                                                            %>
                                                            <option value="<%= rs.getString("Countryid")%>"><%= rs.getString("Country")%></option>
                                                            <%
                                                                }

                                                            %>
                                                        </select>
                                                    </div>
                                                </fieldset>
                                                <fieldset class="tf-field-2">

                                                    <div class="tf-select">
                                                        <select class="w-100" id="dropStateid" name="dropState" onchange="dropStateChangeEvent()" required="">
                                                            <option value="State"> State</option>
                                                            <%                                                                  String Country = "";
                                                                Class.forName(
                                                                        "com.mysql.cj.jdbc.Driver");
                                                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                                                cmd = con.prepareStatement("SELECT * FROM state_table");
                                                                rs = cmd.executeQuery();

                                                                while (rs.next()) {
                                                            %>
                                                            <option value="<%=rs.getString("Stateid")%>"

                                                                    <%if (Country.equals(rs.getString("Stateid"))) {
                                                                            out.print("selected");
                                                                        }%>
                                                                    ><%=rs.getString("StateName")%></option>
                                                            <%                             }

                                                                con.close();
                                                            %>
                                                        </select>
                                                    </div>
                                                </fieldset>
                                                <fieldset class="tf-field-2">

                                                    <div class="tf-select">
                                                        <select class="w-100" id="dropCityid" name="dropCity" required="" >
                                                            <option value="City">City</option>
                                                            <%                               String City = "";
                                                                Class.forName(
                                                                        "com.mysql.cj.jdbc.Driver");
                                                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                                                cmd = con.prepareStatement("SELECT * FROM city_table");
                                                                rs = cmd.executeQuery();

                                                                while (rs.next()) {
                                                            %>
                                                            <option value="<%=rs.getString("Cityid")%>"

                                                                    <%if (City.equals(rs.getString("Cityid"))) {
                                                                            out.print("selected");
                                                                        }%>
                                                                    ><%=rs.getString("CityName")%></option>
                                                            <%                             }

                                                                con.close();
                                                            %>
                                                        </select>
                                                    </div>
                                                </fieldset>
                                            </div>
                                            <div class="cols tf-grid-layout sm-col-2">
                                                <fieldset class="tf-field-2">
                                                    <input class="tf-input" type="text" name="txtLandmark" value="" placeholder="" required="">
                                                    <label class="tf-lable">Landmark</label>
                                                </fieldset>
                                                <fieldset class="tf-field-2">
                                                    <input class="tf-input" type="text" name="txtAlterMobile" placeholder="" required="">
                                                    <label class="tf-lable">Alternative Mobile</label>
                                                </fieldset>
                                            </div>
                                            <div class="box-ip-payment">
                                                <h4 class="checkout-title mb_12">ADDRESS TYPE</h4>                                 
                                                <div class="payment-method-box" id="payment-method-box">
                                                    <div class="payment-item">
                                                        <label for="delivery" class="check-payment collapsed" data-bs-toggle="collapse" data-bs-target="#delivery-payment" aria-controls="delivery-payment">
                                                            <input type="radio" name="AddressTypes" class="tf-check-rounded" id="delivery" required="">
                                                            <span class="pay-title">Home (All day delivery)</span>
                                                        </label>
                                                        <div id="delivery-payment" class="collapse" data-bs-parent="#payment-method-box"></div>
                                                    </div>

                                                    <div class="payment-item">
                                                        <label for="paypal" class="check-payment collapsed" data-bs-toggle="collapse" data-bs-target="#paypal-payment" aria-controls="paypal-payment">
                                                            <input type="radio" name="AddressTypes" class="tf-check-rounded" id="paypal" required="">
                                                            <span class="pay-title">Work (Delivery between 10 AM - 5 PM)</span>
                                                        </label>
                                                        <div id="paypal-payment" class="collapse" data-bs-parent="#payment-method-box"></div>
                                                    </div>
                                                </div>

                                            </div>
                                            <button type="submit" class="tf-btn btn-fill fw-medium animate-btn w-100 mb-5" name="AddressSubmit">Submit </button>
                                        </div>

                                        <!--<button type="submit" name="AddressSubmit" class="tf-btn btn-fill fw-medium animate-btn w-100 mt-5">SUBMIT</button>-->

                                    </div>
                                    <% } else { %>
                                    <!-- SHOW SAVED ADDRESSES -->
                                    <div id="deliveryAddresses">
                                        <%
                                            Class.forName("com.mysql.cj.jdbc.Driver");
                                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                            cmd = con.prepareStatement(
                                                    "SELECT st.*, rt.Userid FROM shipping_table st "
                                                    + "INNER JOIN registration_table rt ON st.UserId = rt.Userid "
                                                    + "WHERE st.UserId = ?"
                                            );
                                            cmd.setString(1, userId);
                                            rs = cmd.executeQuery();
                                            while (rs.next()) {
                                        %>
                                        <div class="delivery">
                                            <div class="sheader">
                                                <span><%=rs.getString("Shippingid")%></span> DELIVERY ADDRESS
                                            </div>
                                            <div class="saddress-content">
                                                <h4>
                                                    <%=rs.getString("Name")%>
                                                    <span class="shome-badge"><%=rs.getString("AddressType")%></span>
                                                </h4>
                                                <p class="phone">📞 <%=rs.getString("Mobile")%></p>
                                                <p class="address">🏠 <%=rs.getString("Address")%>, <strong><%=rs.getString("Pincode")%></strong></p>
                                                <a class="deliver-btn" href="index.jsp?Page=Shipping&sid=<%=rs.getString("Shippingid")%>">DELIVER HERE</a>

                                            </div>
                                        </div>
                                        <%
                                            }

                                        %>
                                    </div>
                                    <div class="footer">
                                        <a href="index.jsp?Page=Shipping&showForm=true" style="text-decoration:none;color:#2d71f7;">+ Add a new address</a>
                                    </div>
                                    <% }%>
                                    <!-- ✅ Payment Design Section Added -->
                                    

                                </div>
                            </div>

                            <div class="right-col sticky-top" style="top: 15px;">
                                <div class="tf-page-cart-sidebar">
                                    <h4 class="checkout-title">YOUR CART</h4>
                                    <%      userId = (String) session.getAttribute("UserId");
                                        if (userId == null) {
                                            out.print("<script>alert('Please login first!'); window.location='login.jsp';</script>");
                                            return;
                                        }
                                        int Subtotal = 0;

                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT ct.*, pt.ProductName, pt.ProductPrice FROM cart_table AS ct INNER JOIN product_table AS pt ON pt.Productid = ct.Productid WHERE ct.Userid=?");
                                        cmd.setString(1, userId);
                                        rs = cmd.executeQuery();
                                    %>
                                    <ul class="list-order-product">
                                        <%
                                            while (rs.next()) {
                                                int quantity = rs.getInt("Qty");
                                                int price = rs.getInt("ProductPrice");
                                                int total = quantity * price;
                                                Subtotal += total;
                                                String productid = rs.getString("Productid");
                                        %>

                                        <li class="order-item">
                                            <div class="content">
                                                <div class="img-product">
                                                    <%
                                                        cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                        cmd.setString(1, productid);
                                                        ResultSet imgrs = cmd.executeQuery();
                                                        while (imgrs.next()) {
                                                    %>
                                                    <img src="../<%=imgrs.getString("Image")%>" alt="" class="prd">
                                                    <%

                                                        }
                                                    %>
                                                    <!--                                                    <span class="text-caption quantity">></span>-->
                                                </div>
                                                <div class="info">
                                                    <p class="name"><%=rs.getString("ProductName")%>
                                                        <br>
                                                        Charm
                                                    </p>
                                                    <span class="variant">Quentity :<%=quantity%></span>
                                                </div>
                                            </div>
                                            <h6 class="price">₹<%=total%></h6>
                                        </li>
                                        <%
                                            }
                                        %>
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
                                        <span>PAYABLE AMOUNT</span>    <%

//                                            out.println("<h3>DEBUG: Shipping ID = " + sid + "</h3>");%>
                                        <span class="total-price-order">₹<%=finalAmount%></span>
                                        <input type="hidden" name="txtfinalAmount" id="txtfinalAmount" value="<%=finalAmount%>">
                                    </h4>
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

                                    <button type="submit" class="tf-btn btn-fill fw-medium animate-btn w-100 mb-5" name="btnPlaceOrder">PLACE ORDER </button>

                                    <!--                                    <a href="thank-you.html" class="tf-btn btn-fill fw-medium animate-btn w-100">
                                                                            Place order
                                                                        </a>-->
                                </div>
                            </div>

                        </div>
                    </div>
                </section>
            </div> 
        </form>
      <%
//         PreparedStatement ps = "";
           
            if (request.getParameter("btnPlaceOrder") != null) {
                String paymentType = request.getParameter("rdoPayment");
             String paymentStatus = "Unpaid";
                if ("Online".equals(paymentType)) {
                    paymentStatus = "Paid";
                }
                String status = "Pending";
                String orderStatus = "Processing";
                String BillNo = DateTimeFormatter.ofPattern("yyyyMMddHHmmss").format(LocalDateTime.now());
             String sid = (String) session.getAttribute("sid");

                sid = request.getParameter("sid");
                session.setAttribute("sid", sid);

                cmd = con.prepareStatement("SELECT SUM(Qty) AS TotalQty FROM cart_table WHERE Userid=?");
               cmd.setString(1, userId);
                rs = cmd.executeQuery();
                int totalQty = 0;
                if (rs.next()) {
                    totalQty = rs.getInt("TotalQty");
                }
                rs.close();
                cmd.close();

                if (totalQty > 0) {
                    cmd = con.prepareStatement("INSERT INTO order_table VALUES(NULL,?,?,?,?,?,?,?,?,?,NOW())", Statement.RETURN_GENERATED_KEYS);
                    cmd.setString(1, BillNo);
                    cmd.setString(2, sid); 
                    cmd.setString(3, userId);
                    cmd.setInt(4, finalAmount);
                    cmd.setInt(5, totalQty);
                    cmd.setString(6, status);
                    cmd.setString(7, orderStatus);
                    cmd.setString(8, paymentStatus);
                    cmd.setString(9, paymentType);
                    cmd.executeUpdate();

                    rs = cmd.getGeneratedKeys();
                    int orderId = 0;
                    if (rs.next()) {
                        orderId = rs.getInt(1);
                    }
                    rs.close();
                    cmd.close();

                    cmd = con.prepareStatement("SELECT Productid, Qty FROM cart_table WHERE Userid=?");
                    cmd.setString(1, userId);
                    rs = cmd.executeQuery();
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
                    cmd.close();

                    cmd = con.prepareStatement("DELETE FROM cart_table WHERE Userid=?");
                    cmd.setString(1, userId);
                    cmd.executeUpdate();
                    cmd.close();

                    out.print("<script>alert('Your order has been placed successfully!'); window.location='index.jsp?Page=OrderComplete&billno=" + BillNo + "';</script>");
                } else {
                    out.print("<script>alert('Your cart is empty!');</script>");
                }
            }

            con.close();
        %>
        <script src="Ajaxcall/StateFill.js"></script>
        <script>
                                                            function dropContryChangeEvent()
                                                            {
                                                                var contryId = dropCountryid.value;
                                                                StateFill(contryId);
                                                            }
        </script>
        <script src="Ajaxcall/CityFill.js"></script>
        <script>
                                                            function dropStateChangeEvent()
                                                            {
                                                                var StateId = dropStateid.value;
                                                                CityFill(StateId);
                                                            }
        </script>
    </body>
</html>
