<%-- 
    Document   : ProductList
    Created on : 4 Jun 2025, 12:20:05 pm
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
    if (request.getParameter("Delete") != null) {
        String Delete = request.getParameter("Delete");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Delete from product_table Where Productid=?");
        cmd.setString(1, Delete);
        int row = cmd.executeUpdate();
        con.close();
        if (row > 0) {
            out.print("<script>alert('Successfully Delete a Data.');window.location.href='index.jsp?Page=ProductList'</script>");
        } else {
            out.print("<script>alert('Something Wrong in Database.')</script>");
        }
    }

%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <div class="container " >


            <div class="d-flex mb-3 justify-content-between">
                <h2>Product List</h2>

                <a href="index.jsp?Page=ProductForm" class="btn btn-primary"><i class="fa fa-plus"></i>&nbsp;Add</a>
            </div>

            <div style="overflow: scroll; max-width:100%;">


                <table class="table shadow bg-body rounded">
                    <thead>
                        <tr>


                            <th>Id</th>
                            <th>Category</th>
                            <th>Sub Category</th>
                            <th>Third Category</th>
                            <th>Brand</th>
                            <th>Product Name</th>
                            <th>Price</th>
                            <th>Discription</th>
                            <th>Status</th>
                            <th>Edit</th>
                            <th>Delete</th>

                        </tr>


                    </thead>
                    <tbody>
                        <%                                
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                            cmd = con.prepareStatement("SELECT ct.Category, st.SubCategory, tt.ThirdCategory, bt.Brand, pt.* FROM product_table AS pt INNER JOIN category_table AS ct ON ct.Categoryid = pt.Categoryid INNER JOIN subcategory_table AS st ON st.SubCategoryid = pt.Subcategoryid INNER JOIN thirdcategory_table AS tt ON tt.ThirdCategoryid = pt.ThirdCategoryid INNER JOIN brand_table AS bt ON bt.Brandid = pt.Brandid");

                            rs = cmd.executeQuery();

                            while (rs.next()) {
                        %>

                        <tr>

                        <tr>
                            <td><%=rs.getString("Productid")%></td>  
                            <td><%=rs.getString("Category")%></td>
                            <td><%=rs.getString("SubCategory")%></td>

                            <td><%=rs.getString("ThirdCategory")%></td>
                            <td><%=rs.getString("Brand")%></td>

                            <td><%=rs.getString("ProductName")%></td>
                            <td><%=rs.getString("ProductPrice")%></td>
                            <td><%=rs.getString("Description")%></td>

                            <td><%=rs.getString("Status")%>
                              



                            <td><a class="btn btn-primary" href="index.jsp?Page=ProductForm&Edit_product=<%=rs.getString("Productid")%>">Edit</a></td>

                            <td><a class="btn btn-danger" onclick="return confirm('Are You Sure Want to Delete Data?')" href="ProductList.jsp?Delete=<%=rs.getString("Productid")%>">Delete</a></td>

                        </tr>
                        <%
                            }
                        %>

                    </tbody>
                </table>
            </div> 


        </div>
    </body>
</html>
