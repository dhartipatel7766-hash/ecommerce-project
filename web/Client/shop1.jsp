<%-- 
    Document   : shop1
    Created on : 21 Jul 2025, 9:35:14 am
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
        <%String Queryvalue = "";
            String QueryColumn = "";

            if (request.getParameter("Catid") != null) {
                Queryvalue = request.getParameter("Catid");
                QueryColumn = "Categoryid";
            } else if (request.getParameter("Categoryid") != null) {
                Queryvalue = request.getParameter("Categoryid");
                QueryColumn = "Categoryid";
            } else if (request.getParameter("SubCatid") != null) {
                Queryvalue = request.getParameter("SubCatid");
                QueryColumn = "SubCategoryid";
            } else if (request.getParameter("SubCategoryid") != null) {
                Queryvalue = request.getParameter("SubCategoryid");
                QueryColumn = "SubCategoryid";
            } else if (request.getParameter("ThirdCatid") != null) {
                Queryvalue = request.getParameter("ThirdCatid");
                QueryColumn = "ThirdCategoryid";
            } else if (request.getParameter("ThirdCategoryid") != null) {

                Queryvalue = request.getParameter("ThirdCategoryid");
                QueryColumn = "ThirdCategoryid";
            }

        %>
        <!-- Product -->
        <div class="flat-spacing pt-0">
            <span class="br-line cus-width d-block bg-line"></span>
            <div class="tf-shop-control style-2 mb_10 border-0">
                <div class="container">
                    <div class="row align-items-center">
                        <div class="col-3">
                            <div class="tf-control-filter justify-content-between pe-xxl-30">
                                <button class="tf-btn-filter h5 link">
                                    <span class="icon icon-filter d-xl-none"></span>
                                    <span class="text">FILTER</span>
                                </button>
                                <button id="reset-filter" class="btn-check-none tf-btn-line">
                                    <span class="text-body">Clear all</span>
                                </button>
                            </div>
                        </div>
                        <div class="col-9">
                            <div class="dropdown">

                                <button class="btn bg-light bg-gradient dropdown-toggle float-end " type="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    Dropdown button
                                </button>
                                <%                                    String sortUrl = "";
                                    if (request.getParameter("Catid") != null) {
                                        sortUrl = "Catid=" + request.getParameter("Catid");
                                    } else if (request.getParameter("SubCatid") != null) {
                                        sortUrl = "SubCatid=" + request.getParameter("SubCatid");
                                    } else if (request.getParameter("ThirdCatid") != null) {
                                        sortUrl = "ThirdCatid=" + request.getParameter("ThirdCatid");
                                    }
                                %>
                                <ul class="dropdown-menu dropdown-menu-end">
                                    <li><a class="dropdown-item" href="index.jsp?Page=shop1&<%=sortUrl%>&sort=a-z">Alphabetically, A-Z</a></li>
                                    <li><a class="dropdown-item" href="index.jsp?Page=shop1&<%=sortUrl%>&sort=z-a">Alphabetically, Z-A</a></li>
                                    <li><a class="dropdown-item" href="index.jsp?Page=shop1&<%=sortUrl%>&sort=low-high">Price, low to high</a></li>
                                    <li><a class="dropdown-item" href="index.jsp?Page=shop1&<%=sortUrl%>&sort=high-low">Price, high to low</a></li>
                                </ul>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
            <div class="container">
                <div class="row">

                    <div class="col-9">


                        <div class="row">
                            <!--price wise product-->

                            <%
//                                   out.println("QueryColumn = " + QueryColumn);
                                if (request.getParameter("MaxPrice") != null && request.getParameter("SpecificationType")==null) {
                                    String MaxPrice = request.getParameter("MaxPrice");
                                    int MaxPriceInt = Integer.parseInt(MaxPrice);

                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

                                    if (request.getParameter("Brandid") != null) {
                                        String BrandId = request.getParameter("Brandid");
                                        cmd = con.prepareStatement("SELECT * FROM product_table WHERE " + QueryColumn + "=? AND Brandid=? AND ProductPrice<=?");
                                        cmd.setString(1, Queryvalue);
                                        cmd.setString(2, BrandId);

                                        cmd.setInt(3, MaxPriceInt);
                                        rs = cmd.executeQuery();
                                        while (rs.next()) {
                                            String productid = rs.getString("Productid");

                            %> 


                            <div class="col-4">
                                <div class="loadItem card_product--V01 grid" data-availability="In stock" data-category="ring"
                                     data-material="sterling-silver" data-size="6">

                                    <div class="card_product-wrapper">

                                        <a href="index.jsp?Page=ShopDetail&Product=<%=productid%>" class="product-img">
                                            <%                                                cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                cmd.setString(1, productid);
                                                ResultSet imgrs = cmd.executeQuery();
                                                while (imgrs.next()) {
                                            %>

                                            <img src="../<%=imgrs.getString("Image")%>" alt="Image" class="" >
                                            <%

                                                }
                                            %>
                                        </a>
                                        <ul class="list-product-btn">
                                            <li class="wishlist">
                                                <a href="javascript:void(0);" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-heart-2"></span>
                                                    <span class="tooltip">Add to Wishlist</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickAdd" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-shop-cart"></span>
                                                    <span class="tooltip">Quick Add</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickView" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon quickview">
                                                    <span class="icon icon-view"></span>
                                                    <span class="tooltip">Quick View</span>
                                                </a>
                                            </li>
                                            <li class="compare">
                                                <a href="#compare" data-bs-toggle="modal" aria-controls="compare"
                                                   class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-compare"></span>
                                                    <span class="tooltip">Add to Compare</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="card_product-info">
                                        <a href="index.jsp?Page=shop1&Product=<%=rs.getString("Productid")%>" class="name-product h5 fw-normal link text-line-clamp-2">
                                            <%=rs.getString("ProductName")%>
                                        </a>
                                        <div class="price-wrap">
                                            <%
                                                String brandid = rs.getString("Brandid");
                                                cmd = con.prepareStatement("SELECT * FROM brand_table WHERE Brandid=?");
                                                cmd.setString(1, brandid);
                                                ResultSet Brandrs = cmd.executeQuery();
                                                while (Brandrs.next()) {
                                            %>
                                            <span class="price-new h5"><%=Brandrs.getString("Brand")%></span>
                                            <%}%>
                                        </div>

                                        <div class="price-wrap">
                                            <span class="price-new h5">₹<%=rs.getString("ProductPrice")%></span>


                                        </div>
                                    </div>

                                </div>

                            </div>


                            <%
                                }
                            } else {
                                cmd = con.prepareStatement("select * from product_table where " + QueryColumn + " =? AND  ProductPrice<=?");
                                cmd.setString(1, Queryvalue);
                                cmd.setInt(2, MaxPriceInt);

                                rs = cmd.executeQuery();
                                while (rs.next()) {
                                    String productid = rs.getString("Productid");
                                    String productName = rs.getString("ProductName");
                                    String productprice = rs.getString("ProductPrice");
                                    String brandid = rs.getString("Brandid");
                            %>

                            <div class="col-4">
                                <div class="loadItem card_product--V01 grid" data-availability="In stock" data-category="ring"
                                     data-material="sterling-silver" data-size="6">

                                    <div class="card_product-wrapper">

                                        <a href="index.jsp?Page=ShopDetail&Product=<%=productid%>" class="product-img">
                                            <%                                                cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                cmd.setString(1, productid);
                                                ResultSet imgrs = cmd.executeQuery();
                                                while (imgrs.next()) {
                                            %>

                                            <img src="../<%=imgrs.getString("Image")%>" alt="Image" class="" >
                                            <%

                                                }
                                            %>
                                        </a>
                                        <ul class="list-product-btn">
                                            <li class="wishlist">
                                                <a href="javascript:void(0);" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-heart-2"></span>
                                                    <span class="tooltip">Add to Wishlist</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickAdd" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-shop-cart"></span>
                                                    <span class="tooltip">Quick Add</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickView" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon quickview">
                                                    <span class="icon icon-view"></span>
                                                    <span class="tooltip">Quick View</span>
                                                </a>
                                            </li>
                                            <li class="compare">
                                                <a href="#compare" data-bs-toggle="modal" aria-controls="compare"
                                                   class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-compare"></span>
                                                    <span class="tooltip">Add to Compare</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="card_product-info">
                                        <a href="index.jsp?Page=shop1&Product=<%=productid%>" class="name-product h5 fw-normal link text-line-clamp-2">
                                            <%=productName%>
                                        </a>
                                        <div class="price-wrap">
                                            <%
                                                cmd = con.prepareStatement("SELECT * FROM brand_table WHERE Brandid=?");
                                                cmd.setString(1, brandid);
                                                ResultSet Brandrs = cmd.executeQuery();
                                                while (Brandrs.next()) {
                                            %>
                                            <span class="price-new h5"><%=Brandrs.getString("Brand")%></span>
                                            <%}%>
                                        </div>

                                        <div class="price-wrap">
                                            <span class="price-new h5">₹<%=productprice%></span>


                                        </div>
                                    </div>

                                </div>

                            </div>
                            <%

                                        }
                                    }
                                }

                            %>
                            <!--price wise product end-->

                            <!--product starts-->

                            <%                                if (request.getParameter("SpecificationType") != null && request.getParameter("Brandid") == null) {

                                    String specificid = request.getParameter("SpecificationType");

                                    if (request.getParameter("Catid") != null) {
                                        Queryvalue = request.getParameter("Catid");
                                        QueryColumn = "Categoryid";
                                    } else if (request.getParameter("Categoryid") != null) {
                                        Queryvalue = request.getParameter("Categoryid");
                                        QueryColumn = "Categoryid";
                                    } else if (request.getParameter("SubCatid") != null) {
                                        Queryvalue = request.getParameter("SubCatid");
                                        QueryColumn = "SubCategoryid";
                                    } else if (request.getParameter("SubCategoryid") != null) {
                                        Queryvalue = request.getParameter("SubCategoryid");
                                        QueryColumn = "SubCategoryid";
                                    } else if (request.getParameter("ThirdCatid") != null) {
                                        Queryvalue = request.getParameter("ThirdCatid");
                                        QueryColumn = "ThirdCategoryid";
                                    } else if (request.getParameter("ThirdCategoryid") != null) {

                                        Queryvalue = request.getParameter("ThirdCategoryid");
                                        QueryColumn = "ThirdCategoryid";
                                    }

                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

                                    if (request.getParameter("MaxPrice") != null) {
                                        String MaxPrice = request.getParameter("MaxPrice");
                                        int MaxPriceInt = Integer.parseInt(MaxPrice);
                                        cmd = con.prepareStatement(
                                                "SELECT * "
                                                + "FROM speoption_table AS spo "
                                                + "JOIN productspecification_table AS psfo "
                                                + "    ON psfo.SpecificationType = spo.SpecificationOptionid "
                                                + "JOIN product_table AS pt "
                                                + "    ON psfo.Productid = pt.Productid "
                                                + "WHERE pt." + QueryColumn + " = ? "
                                                + "  AND pt.ProductPrice <=? "
                                                + "  AND spo.SpecificationOptionid = ?"
                                        );

                                        cmd.setString(1, Queryvalue);
                                        cmd.setInt(2, MaxPriceInt);
                                        cmd.setString(3, specificid);

                                        rs = cmd.executeQuery();
                                        while (rs.next()) {
                                            String productid = rs.getString("Productid");
                                            String productName = rs.getString("ProductName");
                                            String productprice = rs.getString("ProductPrice");
                                            String brandid = rs.getString("Brandid");


                            %>
                            <div class="col-4">
                                <div class="loadItem card_product--V01 grid" data-availability="In stock" data-category="ring"
                                     data-material="sterling-silver" data-size="6">

                                    <div class="card_product-wrapper">

                                        <a href="index.jsp?Page=ShopDetail&Product=<%=productid%>" class="product-img">
                                            <%                                                cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                cmd.setString(1, productid);
                                                ResultSet imgrs = cmd.executeQuery();
                                                while (imgrs.next()) {
                                            %>

                                            <img src="../<%=imgrs.getString("Image")%>" alt="Image" class="" >
                                            <%

                                                }
                                            %>
                                        </a>
                                        <ul class="list-product-btn">
                                            <li class="wishlist">
                                                <a href="javascript:void(0);" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-heart-2"></span>
                                                    <span class="tooltip">Add to Wishlist</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickAdd" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-shop-cart"></span>
                                                    <span class="tooltip">Quick Add</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickView" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon quickview">
                                                    <span class="icon icon-view"></span>
                                                    <span class="tooltip">Quick View</span>
                                                </a>
                                            </li>
                                            <li class="compare">
                                                <a href="#compare" data-bs-toggle="modal" aria-controls="compare"
                                                   class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-compare"></span>
                                                    <span class="tooltip">Add to Compare</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="card_product-info">
                                        <a href="index.jsp?Page=shop1&Product=<%=productid%>" class="name-product h5 fw-normal link text-line-clamp-2">
                                            <%=productName%>
                                        </a>
                                        <div class="price-wrap">
                                            <%
                                                cmd = con.prepareStatement("SELECT * FROM brand_table WHERE Brandid=?");
                                                cmd.setString(1, brandid);
                                                ResultSet Brandrs = cmd.executeQuery();
                                                while (Brandrs.next()) {
                                            %>
                                            <span class="price-new h5"><%=Brandrs.getString("Brand")%></span>
                                            <%}%>
                                        </div>

                                        <div class="price-wrap">
                                            <span class="price-new h5">₹<%=productprice%></span>


                                        </div>
                                    </div>

                                </div>

                            </div>
                            <%
                                }
                            } else {
                                cmd = con.prepareStatement(
                                        "SELECT DISTINCT pt.*, spo.Value AS SpecificationName "
                                        + "FROM product_table pt "
                                        + "INNER JOIN productspecification_table psft ON psft.Productid = pt.Productid "
                                        + "INNER JOIN speoption_table spo ON spo.SpecificationOptionid = psft.SpecificationOption "
                                        + "WHERE psft.SpecificationOption = ? AND pt." + QueryColumn + " = ?"
                                );

                                cmd.setString(1, specificid);
                                cmd.setString(2, Queryvalue);
                                rs = cmd.executeQuery();
                                while (rs.next()) {
                                    String productid = rs.getString("Productid");
                                    String productName = rs.getString("ProductName");
                                    String productprice = rs.getString("ProductPrice");
                                    String brandid = rs.getString("Brandid");

                            %>
                            <div class="col-4">
                                <div class="loadItem card_product--V01 grid" data-availability="In stock" data-category="ring"
                                     data-material="sterling-silver" data-size="6">

                                    <div class="card_product-wrapper">

                                        <a href="index.jsp?Page=ShopDetail&Product=<%=productid%>" class="product-img">
                                            <%                                                cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                cmd.setString(1, productid);
                                                ResultSet imgrs = cmd.executeQuery();
                                                while (imgrs.next()) {
                                            %>

                                            <img src="../<%=imgrs.getString("Image")%>" alt="Image" class="" >
                                            <%

                                                }
                                            %>
                                        </a>
                                        <ul class="list-product-btn">
                                            <li class="wishlist">
                                                <a href="javascript:void(0);" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-heart-2"></span>
                                                    <span class="tooltip">Add to Wishlist</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickAdd" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-shop-cart"></span>
                                                    <span class="tooltip">Quick Add</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickView" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon quickview">
                                                    <span class="icon icon-view"></span>
                                                    <span class="tooltip">Quick View</span>
                                                </a>
                                            </li>
                                            <li class="compare">
                                                <a href="#compare" data-bs-toggle="modal" aria-controls="compare"
                                                   class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-compare"></span>
                                                    <span class="tooltip">Add to Compare</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="card_product-info">
                                        <a href="index.jsp?Page=shop1&Product=<%=productid%>" class="name-product h5 fw-normal link text-line-clamp-2">
                                            <%=productName%>
                                        </a>
                                        <div class="price-wrap">
                                            <%
                                                cmd = con.prepareStatement("SELECT * FROM brand_table WHERE Brandid=?");
                                                cmd.setString(1, brandid);
                                                ResultSet Brandrs = cmd.executeQuery();
                                                while (Brandrs.next()) {
                                            %>
                                            <span class="price-new h5"><%=Brandrs.getString("Brand")%></span>
                                            <%}%>
                                        </div>

                                        <div class="price-wrap">
                                            <span class="price-new h5">₹<%=productprice%></span>


                                        </div>
                                    </div>

                                </div>

                            </div>
                            <%
                                        }
                                    }
                                }
                            %>
                            <!----------------brand and specification type both starts------------------------->
                            <%
                                if (request.getParameter("Brandid") != null && request.getParameter("SpecificationType") != null) {

                                    String BrandId = request.getParameter("Brandid");
                                    String specificid = request.getParameter("SpecificationType");

                                    String QueryValue = "";

                                    if (request.getParameter("Categoryid") != null) {
                                        QueryValue = request.getParameter("Categoryid");
                                        QueryColumn = "Categoryid";

                                    } else if (request.getParameter("SubCategoryid") != null) {
                                        QueryValue = request.getParameter("SubCategoryid");
                                        QueryColumn = "SubCategoryid";
                                    } else if (request.getParameter("ThirdCategoryid") != null) {
                                        QueryValue = request.getParameter("ThirdCategoryid");
                                        QueryColumn = "ThirdCategoryid";
                                    }

                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                    cmd = con.prepareStatement(
                                            "SELECT pt.Productid, pt.ProductName, pt.ProductPrice,pt.Brandid "
                                            + "FROM product_table AS pt "
                                            + "JOIN productspecification_table AS psft ON pt.Productid = psft.Productid "
                                            + "WHERE pt." + QueryColumn + " = ? "
                                            + "AND psft.SpecificationOption = ? "
                                            + "AND pt.Brandid = ?"
                                    );
                                    cmd.setString(1, QueryValue);
                                    cmd.setString(2, specificid);
                                    cmd.setString(3, BrandId);
                                    rs = cmd.executeQuery();
                                    while (rs.next()) {
                                        String productid = rs.getString("Productid");
                                        String Brandid = rs.getString("Brandid");


                            %>
                            <div class="col-4">
                                <div class="loadItem card_product--V01 grid" data-availability="In stock" data-category="ring"
                                     data-material="sterling-silver" data-size="6">

                                    <div class="card_product-wrapper">

                                        <a href="index.jsp?Page=ShopDetail&Product=<%=productid%>" class="product-img">
                                            <%         cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                cmd.setString(1, productid);
                                                ResultSet imgrs = cmd.executeQuery();
                                                while (imgrs.next()) {
                                            %>

                                            <img src="../<%=imgrs.getString("Image")%>" alt="Image" class="">
                                            <%

                                                }
                                            %>
                                        </a>
                                        <ul class="list-product-btn">
                                            <li class="wishlist">
                                                <a href="javascript:void(0);" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-heart-2"></span>
                                                    <span class="tooltip">Add to Wishlist</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickAdd" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-shop-cart"></span>
                                                    <span class="tooltip">Quick Add</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickView" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon quickview">
                                                    <span class="icon icon-view"></span>
                                                    <span class="tooltip">Quick View</span>
                                                </a>
                                            </li>
                                            <li class="compare">
                                                <a href="#compare" data-bs-toggle="modal" aria-controls="compare"
                                                   class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-compare"></span>
                                                    <span class="tooltip">Add to Compare</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="card_product-info">
                                        <a href="index.jsp?Page=shop1&Product=<%=productid%>" class="name-product h5 fw-normal link text-line-clamp-2">
                                            <%=rs.getString("ProductName")%>
                                        </a>
                                        <div class="price-wrap">
                                            <%
                                                cmd = con.prepareStatement(" select * from brand_table where Brandid=?");
                                                cmd.setString(1, Brandid);
                                                ResultSet brandrs = cmd.executeQuery();
                                                while (brandrs.next()) {
                                            %>
                                            <span class="price-new h5"><%=brandrs.getString("Brand")%></span>
                                            <%
                                                }
                                            %>


                                        </div>
                                        <div class="price-wrap">
                                            <span class="price-new h5">₹<%=rs.getString("ProductPrice")%></span>

                                        </div>
                                    </div>

                                </div>

                            </div>    
                            <%

                                    }
                                }
                            %>

                            <%
                                if (request.getParameter("Brandid") != null && request.getParameter("SpecificationType") == null && request.getParameter("MaxPrice") == null) {
                                    String BrandId = request.getParameter("Brandid");
                                    String QueryValue = "";
//           
                                    if (request.getParameter("Categoryid") != null) {
                                        QueryValue = request.getParameter("Categoryid");
                                        QueryColumn = "Categoryid";
                                    } else if (request.getParameter("SubCategoryid") != null) {
                                        QueryValue = request.getParameter("SubCategoryid");
                                        QueryColumn = "SubCategoryid";
                                    } else if (request.getParameter("ThirdCategoryid") != null) {
                                        QueryValue = request.getParameter("ThirdCategoryid");
                                        QueryColumn = "ThirdCategoryid";
                                    }
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                    cmd = con.prepareStatement("SELECT pt.Productid, pt.ProductName, pt.ProductPrice,pt.Brandid " + "FROM product_table AS pt " + "JOIN brand_table AS bt ON bt.Brandid = pt.Brandid " + " WHERE bt.Brandid = ? AND pt." + QueryColumn + " = ?");
                                    cmd.setString(1, BrandId);
                                    cmd.setString(2, QueryValue);
                                    rs = cmd.executeQuery();
                                    while (rs.next()) {
                                        String productid = rs.getString("Productid");
                                        String productName = rs.getString("ProductName");
                                        String productprice = rs.getString("ProductPrice");
                                        String Brandid = rs.getString("Brandid");

                            %>

                            <div class="col-4">
                                <div class="loadItem card_product--V01 grid" data-availability="In stock" data-category="ring"
                                     data-material="sterling-silver" data-size="6">

                                    <div class="card_product-wrapper">

                                        <a href="index.jsp?Page=ShopDetail&Product=<%=productid%>" class="product-img">
                                            <%                                                cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                cmd.setString(1, productid);
                                                ResultSet imgrs = cmd.executeQuery();
                                                while (imgrs.next()) {
                                            %>

                                            <img src="../<%=imgrs.getString("Image")%>" alt="Image" class="">
                                            <%
                                                }
                                            %>
                                        </a>
                                        <ul class="list-product-btn">
                                            <li class="wishlist">
                                                <a href="javascript:void(0);" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-heart-2"></span>
                                                    <span class="tooltip">Add to Wishlist</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickAdd" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-shop-cart"></span>
                                                    <span class="tooltip">Quick Add</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickView" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon quickview">
                                                    <span class="icon icon-view"></span>
                                                    <span class="tooltip">Quick View</span>
                                                </a>
                                            </li>
                                            <li class="compare">
                                                <a href="#compare" data-bs-toggle="modal" aria-controls="compare"
                                                   class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-compare"></span>
                                                    <span class="tooltip">Add to Compare</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="card_product-info">
                                        <a href="index.jsp?Page=shop1&Product=<%=productid%>" class="name-product h5 fw-normal link text-line-clamp-2">
                                            <%=productName%>
                                        </a>
                                        <div class="price-wrap">
                                            <%
                                                cmd = con.prepareStatement(" select * from brand_table where Brandid=?");
                                                cmd.setString(1, Brandid);
                                                ResultSet brandrs = cmd.executeQuery();
                                                while (brandrs.next()) {
                                            %>
                                            <span class="price-new h5">₹<%=brandrs.getString("Brand")%></span>
                                            <%
                                                }
                                            %>


                                        </div>
                                        <div class="price-wrap">
                                            <span class="price-new h5">₹<%=productprice%></span>

                                        </div>
                                    </div>

                                </div>

                            </div>


                            <%
                                }
                            } else {

                                if (request.getParameter("Catid") != null) {
                                    String catid = request.getParameter("Catid");
                                    String sort = request.getParameter("sort");
                                    String OrderBy = "";

                                    if (sort != null) {
                                        switch (sort) {

                                            case "a-z":
                                                OrderBy = "ORDER BY productname ASC";
                                                break;
                                            case "z-a":
                                                OrderBy = "ORDER BY productname DESC";
                                                break;
                                            case "low-high":
                                                OrderBy = "ORDER BY productPrice ASC";
                                                break;
                                            case "high-low":
                                                OrderBy = "ORDER BY productPrice DESC";
                                                break;
                                        }
                                    }

                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                    cmd = con.prepareStatement("SELECT * FROM product_table WHERE Categoryid=?" + OrderBy);
                                    cmd.setString(1, catid);
                                    rs = cmd.executeQuery();
                                    while (rs.next()) {

                                        String productid = rs.getString("Productid");
                                        String productName = rs.getString("ProductName");
                                        String productPrice = rs.getString("ProductPrice");
                                        String brandid = rs.getString("Brandid");

                            %>

                            <div class="col-4">
                                <div class="loadItem card_product--V01 grid" data-availability="In stock" data-category="ring"
                                     data-material="sterling-silver" data-size="6">

                                    <div class="card_product-wrapper">

                                        <a href="index.jsp?Page=ShopDetail&Product=<%=productid%>" class="product-img">
                                            <%                                                cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                cmd.setString(1, productid);
                                                ResultSet imgrs = cmd.executeQuery();
                                                while (imgrs.next()) {
                                            %>

                                            <img src="../<%=imgrs.getString("Image")%>" alt="Image" class="" >
                                            <%

                                                }
                                            %>
                                        </a>
                                        <ul class="list-product-btn">
                                            <li class="wishlist">
                                                <a href="javascript:void(0);" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-heart-2"></span>
                                                    <span class="tooltip">Add to Wishlist</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickAdd" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-shop-cart"></span>
                                                    <span class="tooltip">Quick Add</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickView" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon quickview">
                                                    <span class="icon icon-view"></span>
                                                    <span class="tooltip">Quick View</span>
                                                </a>
                                            </li>
                                            <li class="compare">
                                                <a href="#compare" data-bs-toggle="modal" aria-controls="compare"
                                                   class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-compare"></span>
                                                    <span class="tooltip">Add to Compare</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="card_product-info">
                                        <a href="index.jsp?Page=shop1&Product=<%=productid%>" class="name-product h5 fw-normal link text-line-clamp-2">
                                            <%=productName%>
                                        </a>
                                        <div class="price-wrap">

                                            <%
                                                cmd = con.prepareStatement("SELECT * FROM brand_table WHERE Brandid=?");
                                                cmd.setString(1, brandid);
                                                ResultSet Brandrs = cmd.executeQuery();
                                                while (Brandrs.next()) {
                                            %>
                                            <span class="price-new h5"><%=Brandrs.getString("Brand")%></span>
                                            <%}%>
                                        </div>
                                        <div class="price-wrap">
                                            <span class="price-new h5">₹<%=productPrice%></span>

                                        </div>
                                    </div>

                                </div>

                            </div>

                            <%

                                }
                            } else if (request.getParameter("SubCatid") != null) {
                                String SubCatid = request.getParameter("SubCatid");
                                String sort = request.getParameter("sort");
                                String OrderBy = "";

                                if (sort != null) {
                                    switch (sort) {

                                        case "a-z":
                                            OrderBy = "ORDER BY productname ASC";
                                            break;
                                        case "z-a":
                                            OrderBy = "ORDER BY productname DESC";
                                            break;
                                        case "low-high":
                                            OrderBy = "ORDER BY productPrice ASC";
                                            break;
                                        case "high-low":
                                            OrderBy = "ORDER BY productPrice DESC";
                                            break;
                                    }
                                }

                                String Subcatid = request.getParameter("SubCatid");
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                cmd = con.prepareStatement("SELECT * FROM product_table WHERE SubCategoryid=?" + OrderBy);
                                cmd.setString(1, Subcatid);
                                rs = cmd.executeQuery();
                                while (rs.next()) {

                                    String productid = rs.getString("Productid");
                                    String productName = rs.getString("ProductName");
                                    String productPrice = rs.getString("ProductPrice");
                                    String brandid = rs.getString("Brandid");
                            %>
                            <div class="col-4">
                                <div class="loadItem card_product--V01 grid" data-availability="In stock" data-category="ring"
                                     data-material="sterling-silver" data-size="6">

                                    <div class="card_product-wrapper">

                                        <a href="index.jsp?Page=ShopDetail&Product=<%=productid%>" class="product-img">
                                            <%
                                                cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                cmd.setString(1, productid);
                                                ResultSet imgrs = cmd.executeQuery();
                                                while (imgrs.next()) {
                                            %>

                                            <img src="../<%=imgrs.getString("Image")%>" alt="Image" class="" >
                                            <%

                                                }
                                            %>
                                        </a>
                                        <ul class="list-product-btn">
                                            <li class="wishlist">
                                                <a href="javascript:void(0);" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-heart-2"></span>
                                                    <span class="tooltip">Add to Wishlist</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickAdd" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-shop-cart"></span>
                                                    <span class="tooltip">Quick Add</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickView" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon quickview">
                                                    <span class="icon icon-view"></span>
                                                    <span class="tooltip">Quick View</span>
                                                </a>
                                            </li>
                                            <li class="compare">
                                                <a href="#compare" data-bs-toggle="modal" aria-controls="compare"
                                                   class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-compare"></span>
                                                    <span class="tooltip">Add to Compare</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="card_product-info">
                                        <a href="index.jsp?Page=shop1&Product=<%=productid%>" class="name-product h5 fw-normal link text-line-clamp-2">
                                            <%=productName%>
                                        </a>
                                        <div class="price-wrap">

                                            <%
                                                cmd = con.prepareStatement("SELECT * FROM brand_table WHERE Brandid=?");
                                                cmd.setString(1, brandid);
                                                ResultSet Brandrs = cmd.executeQuery();
                                                while (Brandrs.next()) {
                                            %>
                                            <span class="price-new h5"><%=Brandrs.getString("Brand")%></span>
                                            <%}%>
                                        </div>
                                        <div class="price-wrap">
                                            <span class="price-new h5">₹<%=productPrice%></span>

                                        </div>
                                    </div>

                                </div>

                            </div>
                            <%
                                }
                            } else if (request.getParameter("ThirdCatid") != null) {
                                String thirdCatid = request.getParameter("ThirdCatid");
                                String sort = request.getParameter("sort");
                                String OrderBy = "";

                                if (sort != null) {
                                    switch (sort) {

                                        case "a-z":
                                            OrderBy = "ORDER BY productname ASC";
                                            break;
                                        case "z-a":
                                            OrderBy = "ORDER BY productname DESC";
                                            break;
                                        case "low-high":
                                            OrderBy = "ORDER BY productPrice ASC";
                                            break;
                                        case "high-low":
                                            OrderBy = "ORDER BY productPrice DESC";
                                            break;
                                    }
                                }
                                String Thirdcatid = request.getParameter("ThirdCatid");
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                cmd = con.prepareStatement("SELECT * FROM product_table WHERE ThirdCategoryid=?" + OrderBy);
                                cmd.setString(1, Thirdcatid);
                                rs = cmd.executeQuery();
                                while (rs.next()) {

                                    String productid = rs.getString("Productid");
                                    String productName = rs.getString("ProductName");
                                    String productPrice = rs.getString("ProductPrice");
                                    String brandid = rs.getString("Brandid");
                            %>     
                            <div class="col-4">
                                <div class="loadItem card_product--V01 grid" data-availability="In stock" data-category="ring"
                                     data-material="sterling-silver" data-size="6">

                                    <div class="card_product-wrapper">

                                        <a href="index.jsp?Page=ShopDetail&Product=<%=productid%>" class="product-img">
                                            <%
                                                cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE Productid=?");
                                                cmd.setString(1, productid);
                                                ResultSet imgrs = cmd.executeQuery();
                                                while (imgrs.next()) {
                                            %>

                                            <img src="../<%=imgrs.getString("Image")%>" alt="Image" class="" >
                                            <%

                                                }
                                            %>
                                        </a>
                                        <ul class="list-product-btn">
                                            <li class="wishlist">
                                                <a href="javascript:void(0);" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-heart-2"></span>
                                                    <span class="tooltip">Add to Wishlist</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickAdd" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-shop-cart"></span>
                                                    <span class="tooltip">Quick Add</span>
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#quickView" data-bs-toggle="modal" class="hover-tooltip tooltip-left box-icon quickview">
                                                    <span class="icon icon-view"></span>
                                                    <span class="tooltip">Quick View</span>
                                                </a>
                                            </li>
                                            <li class="compare">
                                                <a href="#compare" data-bs-toggle="modal" aria-controls="compare"
                                                   class="hover-tooltip tooltip-left box-icon">
                                                    <span class="icon icon-compare"></span>
                                                    <span class="tooltip">Add to Compare</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="card_product-info">
                                        <a href="index.jsp?Page=shop1&Product=<%=productid%>" class="name-product h5 fw-normal link text-line-clamp-2">
                                            <%=productName%>
                                        </a>
                                        <div class="price-wrap">

                                            <%
                                                cmd = con.prepareStatement("SELECT * FROM brand_table WHERE Brandid=?");
                                                cmd.setString(1, brandid);
                                                ResultSet Brandrs = cmd.executeQuery();
                                                while (Brandrs.next()) {
                                            %>
                                            <span class="price-new h5"><%=Brandrs.getString("Brand")%></span>
                                            <%}%>
                                        </div>
                                        <div class="price-wrap">
                                            <span class="price-new h5">₹<%=productPrice%></span>

                                        </div>
                                    </div>

                                </div>

                            </div> 
                            <%
                                        }
                                    }
                                }

                            %>
                        </div>
                        <!--row ke andar likho-->
                    </div>
                    <div class="col-xl-3">
                        <%                            if (request.getParameter("Catid") != null) {

                        %>
                        <div class="canvas-sidebar sidebar-filter canvas-filter right ps-xxl-30">
                            <div class="canvas-wrapper">
                                <div class="canvas-body">
                                    <div class="widget-facet">
                                        <div class="facet-title h6 fw-normal" data-bs-target="#categories" role="button" data-bs-toggle="collapse"
                                             aria-expanded="true" aria-controls="categories">
                                            <span class="h6 fw-normal text-uppercase">Sub category</span>
                                            <span class="icon ic-accordion-custom"></span>
                                        </div>
                                        <div id="categories" class="collapse show">


                                            <ul class="collapse-body filter-group-check current-scrollbar">
                                                <%                                                        String catid = request.getParameter("Catid");
                                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                                    cmd = con.prepareStatement("SELECT * FROM subcategory_table WHERE Categoryid=?");
                                                    cmd.setString(1, catid);
                                                    rs = cmd.executeQuery();
                                                    while (rs.next()) {
                                                        String subcatid = rs.getString("SubCategoryid");
                                                %>
                                                <li class="list-item">
                                                    <input type="checkbox" name="category" class="tf-check style-2" id="bracelet">
                                                    <a href="index.jsp?Page=shop1&SubCatid=<%=subcatid%>" class="menu-item d-block"><%=rs.getString("SubCategory")%></a>
                                                </li>
                                                <%
                                                    }
                                                %>

                                            </ul>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>


                        <%
                        } else if (request.getParameter("SubCatid") != null) {
                        %>
                        <div class="canvas-sidebar sidebar-filter canvas-filter right ps-xxl-30">
                            <div class="canvas-wrapper">
                                <div class="canvas-body">
                                    <div class="widget-facet">
                                        <div class="facet-title h6 fw-normal" data-bs-target="#categories" role="button" data-bs-toggle="collapse"
                                             aria-expanded="true" aria-controls="categories">
                                            <span class="h6 fw-normal text-uppercase">Third category</span>
                                            <span class="icon ic-accordion-custom"></span>
                                        </div>
                                        <div id="categories" class="collapse show">


                                            <ul class="collapse-body filter-group-check current-scrollbar">
                                                <%
                                                    String Subcatid = request.getParameter("SubCatid");
                                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                                    cmd = con.prepareStatement("SELECT * FROM thirdcategory_table WHERE SubCategoryid=?");
                                                    cmd.setString(1, Subcatid);
                                                    rs = cmd.executeQuery();
                                                    while (rs.next()) {
                                                        String thirdcatid = rs.getString("thirdcategoryid");
                                                %>
                                                <li class="list-item">
                                                    <input type="checkbox" name="category" class="tf-check style-2" id="bracelet">
                                                    <a href="index.jsp?Page=shop1&ThirdCatid=<%=thirdcatid%>"><%=rs.getString("ThirdCategory")%></a>
                                                </li>
                                                <%
                                                    }
                                                %>

                                            </ul>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                        <%
                            }
                        %>  
                        <!--BrandList-->


                        <%
                            if (request.getParameter("Brandid") == null) {
                        %>  
                        <div class="canvas-sidebar sidebar-filter canvas-filter right ps-xxl-30 mt-4">
                            <div class="canvas-wrapper">
                                <div class="canvas-body">

                                    <div class="widget-facet">
                                        <div class="facet-title h6 fw-normal" data-bs-target="#categories" role="button" data-bs-toggle="collapse"
                                             aria-expanded="true" aria-controls="categories">
                                            <span class="h6 fw-normal text-uppercase">Brand</span>
                                            <span class="icon ic-accordion-custom"></span>
                                        </div>
                                        <div id="categories" class="collapse show">


                                            <ul class="collapse-body filter-group-check current-scrollbar">
                                                <%
                                                    String QueryStringsIds = "";

//String BrandId=request.getParameter("Brand");
                                                    if (request.getParameter("Catid") != null) {
                                                        QueryStringsIds = request.getParameter("Catid");
                                                        QueryColumn = "Categoryid";
                                                    }
                                                    if (request.getParameter("Categoryid") != null) {
                                                        QueryStringsIds = request.getParameter("Categoryid");
                                                        QueryColumn = "Categoryid";

                                                    } else if (request.getParameter("SubCatid") != null) {
                                                        QueryStringsIds = request.getParameter("SubCatid");
                                                        QueryColumn = "SubCategoryid";
                                                    } else if (request.getParameter("SubCategoryid") != null) {
                                                        QueryStringsIds = request.getParameter("SubCategoryid");
                                                        QueryColumn = "SubCategoryid";
                                                    } else if (request.getParameter("ThirdCatid") != null) {
                                                        QueryStringsIds = request.getParameter("ThirdCatid");
                                                        QueryColumn = "ThirdCategoryid";
                                                    } else if (request.getParameter("ThirdCategoryid") != null) {
                                                        QueryStringsIds = request.getParameter("ThirdCategoryid");
                                                        QueryColumn = "ThirdCategoryid";
                                                    }

                                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                                    String Specificid = "";
                                                    if (request.getParameter("MaxPrice") != null) {
                                                        String MaxPrice = request.getParameter("MaxPrice");
                                                        int MaxPriceInt = Integer.parseInt(MaxPrice);

                                                        cmd = con.prepareStatement(
                                                                "SELECT DISTINCT b.Brandid, b.Brand "
                                                                + "FROM brand_table b "
                                                                + "INNER JOIN product_table p ON b.Brandid = p.Brandid "
                                                                + "WHERE p." + QueryColumn + "=? AND p.ProductPrice <= ?"
                                                        );
                                                        cmd.setString(1, QueryStringsIds);
                                                        cmd.setInt(2, MaxPriceInt);
                                                    } else if (request.getParameter("SpecificationType") != null) {
                                                        Specificid = request.getParameter("SpecificationType");
                                                        cmd = con.prepareStatement("SELECT DISTINCT b.Brandid, b.Brand FROM brand_table b INNER JOIN product_table p ON b.Brandid = p.Brandid INNER JOIN productspecification_table psft ON p.Productid = psft.Productid WHERE p." + QueryColumn + "=? AND psft.SpecificationOption=?");

                                                        cmd.setString(1, QueryStringsIds);
                                                        cmd.setString(2, Specificid);
                                                    } else {
                                                        cmd = con.prepareStatement("SELECT DISTINCT b.Brandid, b.Brand FROM brand_table b " + "JOIN product_table p ON b.Brandid = p.Brandid WHERE p." + QueryColumn + "=?");
                                                        cmd.setString(1, QueryStringsIds);
                                                    }
                                                    rs = cmd.executeQuery();
                                                    while (rs.next()) {
                                                        if (request.getParameter("MaxPrice") != null) {
                                                %>
                                                <li class="list-item">
                                                    <input type="checkbox" name="category" class="tf-check style-2" id="bracelet">
                                                    <a href="index.jsp?Page=shop1&<%=QueryColumn%>=<%=QueryStringsIds%>&Brandid=<%=rs.getString("Brandid")%>&MaxPrice=<%=request.getParameter("MaxPrice")%>">
                                                        <%=rs.getString("Brand")%>
                                                    </a>
                                                </li>
                                                <%
                                                } else if (request.getParameter("SpecificationType") != null) {
                                                %>
                                                <li class="list-item">
                                                    <input type="checkbox" name="category" class="tf-check style-2" id="bracelet">
                                                    <a href="index.jsp?Page=shop1&<%=QueryColumn%>=<%=QueryStringsIds%>&SpecificationType=<%=Specificid%>&Brandid=<%=rs.getString("Brandid")%>"><%=rs.getString("Brand")%></a>

                                                </li>

                                                <%
                                                } else {
                                                %>
                                                <li class="list-item">
                                                    <input type="checkbox" name="category" class="tf-check style-2" id="bracelet">

                                                    <a href="index.jsp?Page=shop1&<%=QueryColumn%>=<%=QueryStringsIds%>&Brandid=<%=rs.getString("Brandid")%>"><%=rs.getString("Brand")%></a>
                                                </li>
                                                <%
                                                        }
                                                    }
                                                %>

                                            </ul>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                        <%
                            }
                        %>

                        <!-- SPECIFICATION FILTER START -->
                        <% if (request.getParameter("SpecificationType") == null) { %>
                        <div class="canvas-sidebar sidebar-filter canvas-filter right ps-xxl-30 mt-4">
                            <div class="canvas-wrapper">
                                <div class="canvas-body">
                                    <div class="widget-facet">
                                        <div class="facet-title h6 fw-normal" data-bs-target="#specification-filter" role="button"
                                             data-bs-toggle="collapse" aria-expanded="true" aria-controls="specification-filter">
                                            <span class="h6 fw-normal text-uppercase">Specification</span>
                                            <span class="icon ic-accordion-custom"></span>
                                        </div>
                                        <div id="specification-filter" class="collapse show">
                                            <ul class="collapse-body filter-group-check current-scrollbar">
                                                <%

                                                    if (request.getParameter("Catid") != null) {
                                                        Queryvalue = request.getParameter("Catid");
                                                        QueryColumn = "Categoryid";
                                                    } else if (request.getParameter("Categoryid") != null) {
                                                        Queryvalue = request.getParameter("Categoryid");
                                                        QueryColumn = "Categoryid";
                                                    } else if (request.getParameter("SubCatid") != null) {
                                                        Queryvalue = request.getParameter("SubCatid");
                                                        QueryColumn = "SubCategoryid";
                                                    } else if (request.getParameter("SubCategoryid") != null) {
                                                        Queryvalue = request.getParameter("SubCategoryid");
                                                        QueryColumn = "SubCategoryid";
                                                    } else if (request.getParameter("ThirdCatid") != null) {
                                                        Queryvalue = request.getParameter("ThirdCatid");
                                                        QueryColumn = "ThirdCategoryid";
                                                    } else if (request.getParameter("ThirdCategoryid") != null) {

                                                        Queryvalue = request.getParameter("ThirdCategoryid");
                                                        QueryColumn = "ThirdCategoryid";
                                                    }

                                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                                    if (request.getParameter("MaxPrice") != null) {
                                                        String MaxPrice = request.getParameter("MaxPrice");
                                                        int MaxPriceInt = Integer.parseInt(MaxPrice);

                                                        cmd = con.prepareStatement(
                                                                "SELECT DISTINCT spo.Value, spo.SpecificationOptionid "
                                                                + "FROM productspecification_table pst "
                                                                + "JOIN speoption_table spo ON pst.SpecificationOption = spo.SpecificationOptionid "
                                                                + "JOIN product_table pdt ON pst.Productid = pdt.Productid "
                                                                + "WHERE pdt." + QueryColumn + " = ? AND pdt.ProductPrice <= ?"
                                                        );
                                                        cmd.setString(1, Queryvalue);
                                                        cmd.setInt(2, MaxPriceInt);
                                                    } else if (request.getParameter("Brandid") != null) {
                                                        String Brandid = request.getParameter("Brandid");
                                                        cmd = con.prepareStatement(
                                                                "SELECT DISTINCT spo.Value, spo.SpecificationOptionid "
                                                                + "FROM productspecification_table pst "
                                                                + "JOIN speoption_table spo ON pst.SpecificationOption = spo.SpecificationOptionid "
                                                                + "JOIN product_table pdt ON pst.Productid = pdt.Productid "
                                                                + "WHERE pdt." + QueryColumn + " = ? And Brandid=? ");
                                                        cmd.setString(1, Queryvalue);
                                                        cmd.setString(2, Brandid);
                                                    } else {
                                                        cmd = con.prepareStatement(
                                                                "SELECT DISTINCT spo.Value, spo.SpecificationOptionid "
                                                                + "FROM productspecification_table pst "
                                                                + "JOIN speoption_table spo ON pst.SpecificationOption = spo.SpecificationOptionid "
                                                                + "JOIN product_table pdt ON pst.Productid = pdt.Productid "
                                                                + "WHERE pdt." + QueryColumn + " = ?"
                                                        );
                                                        cmd.setString(1, Queryvalue);
                                                    }
                                                    rs = cmd.executeQuery();

                                                    while (rs.next()) {
                                                        String specificid = rs.getString("SpecificationOptionid");

                                                %>

                                                <li class="list-item">
                                                    <%                                                        if (request.getParameter("MaxPrice") != null) {
                                                            int MaxPriceInt = Integer.parseInt(request.getParameter("MaxPrice"));

                                                    %>
                                                    <input type="checkbox" name="category" class="tf-check style-2" id="bracelet">
                                                    <a href="index.jsp?Page=shop1&<%=QueryColumn%>=<%=Queryvalue%>&SpecificationType=<%=specificid%>&MaxPrice=<%=MaxPriceInt%>">
                                                        <%=rs.getString("Value")%>
                                                    </a>                                                    
                                                    <%
                                                    } else if (request.getParameter("Brandid") != null) {
                                                        String Brandid = request.getParameter("Brandid");
                                                    %>

                                                    <input type="checkbox" name="category" class="tf-check style-2" id="bracelet">
                                                    <a href="index.jsp?Page=shop1&<%=QueryColumn%>=<%=Queryvalue%>&Brandid=<%=Brandid%>&SpecificationType=<%=specificid%>"><%=rs.getString("Value")%></a>

                                                    <%
                                                    } else {
                                                    %>
                                                    <input type="checkbox" name="category" class="tf-check style-2" id="bracelet">   
                                                    <a href="index.jsp?Page=shop1&<%=QueryColumn%>=<%=Queryvalue%>&SpecificationType=<%=specificid%>"><%=rs.getString("Value")%></a>

                                                </li>
                                                <% }
                                                    }
                                                %>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <% }%>
                        <!-- SPECIFICATION FILTER END -->
                        <!--Pricing-->
                        <div class="canvas-sidebar sidebar-filter canvas-filter right ps-xxl-30 mt-4">
                            <div class="canvas-wrapper">
                                <div class="canvas-body">
                                    <div class="widget-facet">
                                        <div class="facet-title h6 fw-normal" data-bs-target="#specification-filter" role="button"
                                             data-bs-toggle="collapse" aria-expanded="true" aria-controls="specification-filter">
                                            <span class="h6 fw-normal text-uppercase">Price</span>
                                            <span class="icon ic-accordion-custom"></span>
                                        </div>
                                        <div id="specification-filter" class="collapse show">
                                            <ul class="collapse-body filter-group-check current-scrollbar">
                                                <li class="list-item"> 
                                                    <a href="index.jsp?Page=shop1&<%=QueryColumn%>=<%=Queryvalue%>&MaxPrice=500">Under ₹ 500</a>
                                                </li>
                                                <li class="list-item"> 
                                                    <a href="index.jsp?Page=shop1&<%=QueryColumn%>=<%=Queryvalue%>&MaxPrice=3000">Under ₹ 3000</a>
                                                </li>
                                                <li class="list-item"> 
                                                    <a href="index.jsp?Page=shop1&<%=QueryColumn%>=<%=Queryvalue%>&MaxPrice=15000">Under ₹ 15000</a>
                                                </li>
                                                <li class="list-item"> 
                                                    <a href="index.jsp?Page=shop1&<%=QueryColumn%>=<%=Queryvalue%>&MaxPrice=700000">Under ₹ 700000</a>
                                                </li>
                                            </ul>   
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>


                </div>
            </div>
        </div>


    </body>
</html>
