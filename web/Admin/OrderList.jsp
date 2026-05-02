<%-- 
    Document   : OrderList
    Created on : 4 Jun 2025, 12:46:44 pm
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
        <form method="post">
            <!-- [ breadcrumb ] start -->
            <div class="page-header">
                <div class="page-block d-flex justify-content-between">
                    <div class="page-header-title">
                        <h2 class="m-b-10"> Order List</h2>
                    </div>
                    <!--                    <a href="index.jsp?Page=ThirdcategoryForm" class="btn btn-primary"><i class="fa fa-plus"></i>&nbsp;Add</a>-->
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5> Order List</h5>
                        </div>
                        <div class="card-body table-reponsive">
                            <table class="table table-bordered" >
                                <thead>
                                    <tr>
                                        <th scope="col">Id</th>
                                        <th scope="col">Bill NO</th>
                                        <th scope="col">Product NAme</th>
                                        <th scope="col">Price</th>
                                        <th scope="col">Quantity</th>
                                        <th scope="col">Total</th>
                                        <th scope="col">Date</th>
                                      
                                    </tr>
                                </thead>
                                 <tbody>
                        <%
                                                              Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("select * from order_table ot inner join orderdetail_table as ord on ot.Orderid=ord.Orderid inner join product_table as pt on ord.Productid=pt.Productid");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {   
                        %>
                        <tr>
                            <td><%=rs.getString("Orderid")%></td>
                            <td><%=rs.getString("BillNo")%></td>
                            <td><%=rs.getString("ProductName")%></td>
                            <td><%=rs.getString("Price")%></td>
                            <td><%=rs.getString("TotalQuantity")%></td>
                            <td><%=rs.getString("TotalAmount")%></td>
                            <td><%=rs.getString("entrydate")%></td>
                           
                        </tr>
                        <%
                            }
                            
                        %>
                    </tbody>

                            </table>
                        </div>
                    </div>
                </div>
                <!-- [ sample-page ] end -->
            </div>
            <!-- [ Main Content ] end -->
        </form>
    </body>
</html>
