<%-- 
    Document   : ShopDetail
    Created on : 21 Jul 2025, 9:25:41 am
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%@page import="java.time.LocalDateTime"%>
<%@page import="java.time.format.DateTimeFormatter"%>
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
        <style>
            .imgheight
            {
                height: 600px;
                width: 590px;
                margin-left: 100px;
                margin-bottom: 10px;
            }
        </style>

    </head>
    <body>
        <%
            String uniqueID = (String) session.getAttribute("UniId");

//            String userId = session.getAttribute("UserId").toString();
            String userId = "";
            if (session.getAttribute("UserId") != null) {
                userId = session.getAttribute("UserId").toString();
            }

            String Productid = request.getParameter("Product");
            if (request.getParameter("btnCart") != null) {

                if (session.getAttribute("UserId") == null) {
                    out.println("<script>alert('Please login to add products to cart.'); window.location='login.jsp';</script>");

                    return;
                }
//                if (uniqueID == null) {
//                    uniqueID = String.valueOf(System.currentTimeMillis());
//                    session.setAttribute("UniId", uniqueID);
//                }
                DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyyMMddHHmmss");

                if (uniqueID == null || uniqueID.isEmpty()) {

                    uniqueID = dtf.format(LocalDateTime.now());
                    session.setAttribute("UniId", uniqueID);

                }
                int quantity = Integer.parseInt(request.getParameter("number"));
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                cmd = con.prepareStatement("select * from cart_table where Productid=? and Userid=?");
                cmd.setString(1, Productid);
                cmd.setString(2, userId);
                rs = cmd.executeQuery();
                if (rs.next()) {
//                    out.print("<script>alert('Product already exist in the cart!');</script>");
                    out.println("<script>alert('This product is already in the cart.'); window.location.href = 'index.jsp?Page=ShopDetail&Product=" + Productid + "';</script>");

                } else {
                    PreparedStatement insertCartCmd = con.prepareStatement("Insert into cart_table values (null,?,?, ?, ?, NOW())");
                    insertCartCmd.setString(1, uniqueID);
                    insertCartCmd.setString(2, userId);
                    insertCartCmd.setString(3, Productid);
                    insertCartCmd.setInt(4, quantity);
//        
                    int result = insertCartCmd.executeUpdate();
                    if (result > 0) {
                        out.println("<script>alert('Product added to cart successfully.'); window.location = 'index.jsp?Page=CartDetail';</script>");
                    } else {
                        out.println("<script>alert('Failed to add product to cart.');</script>");
                    }
//
                }

            }
        %>
        <!-- Page Title -->
        <div class="flat-spacing-16 pb-0">
            <div class="container">
                <div class="page-title border-0">
                    <div class="breadcrumbs">
                        <ul class="bread-wrap mb-0">
                            <li><a href="index.html" class="text-main-4 link">Home</a></li>
                            <li class="br-line w-12 bg-main"></li>
                            <li>
                                <p>Shop</p>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
        <!-- /Page Title -->
        <!-- Product Detail -->
        <section class="themesFlat">
            <div class="tf-main-product section-image-zoom">
                <div class="container">
                    <div class="row">
                        <%                        if (request.getParameter("Product") != null) {
                                String productid = request.getParameter("Product");

                                Class.forName("com.mysql.cj.jdbc.Driver");
                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                cmd = con.prepareStatement("select * from productphoto_table where Productid=?");
                                cmd.setString(1, productid);
                                rs = cmd.executeQuery();

                        %>
                        <div class="col-md-6">
                            <div class="tf-product-media-wrap sticky-top">
                                <div class="thumbs-slider">
                                    <div class="flat-wrap-media-product">
                                        <div dir="ltr" class="swiper tf-product-media-main" id="gallery-swiper-started">
                                            <div class="swiper-wrapper">
                                                <!-- item 1 -->
                                                <div class="swiper-slide" data-color="gold" data-size="48>
                                                     <a href="#" target="_blank" class="item d-block md-height" style="height: 600px; width: 600px;">

                                                    <%                                                cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                        cmd.setString(1, productid);
                                                        ResultSet imgrs = cmd.executeQuery();
                                                        while (imgrs.next()) {
                                                    %>
                                                    <img class="tf-image-zoom lazyload imgheight " src="../<%=imgrs.getString("Image")%>" alt="Image" >


                                                    <%
                                                        }%>
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <%                            cmd = con.prepareStatement("select * from product_table where Productid=?");
                                cmd.setString(1, productid);
                                rs = cmd.executeQuery();
                                while (rs.next()) {

                                    String brandid = rs.getString("Brandid");
                            %>
                            <div class="tf-product-info-wrap">
                                <div class="tf-zoom-main sticky-top"></div>
                                <div class="tf-product-info-list other-image-zoom">
                                    <div class="tf-product-info-heading">
                                        <ul class="product-info-rate rate-wrap">
                                            <li><i class="icon-star"></i></li>
                                            <li><i class="icon-star"></i></li>
                                            <li><i class="icon-star"></i></li>
                                            <li><i class="icon-star"></i></li>
                                            <li><i class="icon-star"></i></li>
                                        </ul>
                                        <h3 class="product-info-name fw-normal">
                                            <%=rs.getString("ProductName")%>
                                        </h3>
                                        <%
                                            cmd = con.prepareStatement("select * from brand_table where Brandid=?");
                                            cmd.setString(1, brandid);
                                            ResultSet brandrs = cmd.executeQuery();
                                            while (brandrs.next()) {

                                        %>
                                        <span class="price-new h5"><%=brandrs.getString("Brand")%></span>
                                        <%
                                            }
                                        %>
                                        <div class="product-info-price">
                                            <div class="price-wrap">
                                                <%
                                                    String priceString = rs.getString("ProductPrice");
                                                    int PriceInt = Integer.parseInt(priceString);
                                                    int oldPrice = PriceInt + 250;
                                                %>
                                                <span class="price-new price-on-sale h4">₹<%=priceString%></span>
                                                <span class="price-old fw-normal h6">₹<%=oldPrice%></span>
                                            </div>
                                        </div>
                                        <p class="product-infor-sub h6 fw-normal text-main-4">
                                            <%=rs.getString("Description")%>
                                        </p>

                                    </div>
                                    <form method="Post">
                                        <div class="tf-product-info-variant">


                                            <div class="variant-picker-item">
                                                <div class="variant-picker-label h6 fw-normal">Quantity</div>
                                                <div class="variant-picker-values">
                                                    <div class="wg-quantity style-2">
                                                        <button type="button" class="btn-quantity minus-quantity" onclick="decreaseQty()"><i class="icon-minus"></i></button>
                                                        <input id="qty" class="quantity-product" type="text" name="number" value="1">
                                                        <button type="button" class="btn-quantity plus-quantity" onclick="increaseQty()"><i class="icon-plus"></i></button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tf-product-total-quantity">
                                            <div class="group-btn">

                                                <input type="submit" name="btnCart" value="Add to Bag" class="tf-btn btn-fill-2 text-uppercase fw-medium animate-btn" style="width: 750px;padding: 15px">

                                            </div>
                                            <a href="index.jsp?Page=Checkout" class="tf-btn w-100 text-uppercase fw-medium">
                                                buy it now
                                            </a>
                                        </div>
                                    </form>
                                    <div class="tf-product-share">
                                        <ul class="tf-social-icon">
                                            <li>
                                                <a href="#" class="social-facebook">
                                                    <span class="icon"><i class="icon-facebook"></i></span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#" class="social-instagram">
                                                    <span class="icon"><i class="icon-instagram"></i></span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#" class="social-x">
                                                    <span class="icon"><i class="icon-x"></i></span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#" class="social-snapchat">
                                                    <span class="icon"><i class="icon-snapchat"></i></span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                            </div>
                        </div>
                        <%
                                }
                            }
                        %>
                    </div>
                </div>
            </div>

        </section>
        <!-- /Product Detail -->
        <script>
            function increaseQty() {
                let qtyInput = document.getElementById("qty");
                let currentValue = parseInt(qtyInput.value, 10);
                qtyInput.value = currentValue + 1;
            }

            function decreaseQty() {
                let qtyInput = document.getElementById("qty");
                let currentValue = parseInt(qtyInput.value, 10);
                if (currentValue > 1) {
                    qtyInput.value = currentValue - 1;
                }
            }

        </script>



    </body>
</html>
