<%-- 
    Document   : SubcategoryList
    Created on : 4 Jun 2025, 11:20:18 am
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
        cmd = con.prepareStatement("Delete from subcategory_table Where SubCategoryid=?");
        cmd.setString(1, Delete);
        int row = cmd.executeUpdate();
        con.close();
        if (row > 0) {
            out.print("<script>alert('Successfully Delete a Data.');window.location.href='index.jsp?Page=SubcategoryList'</script>");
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
        <form method="post">
            <!-- [ breadcrumb ] start -->
            <div class="page-header">
                <div class="page-block d-flex justify-content-between">
                    <div class="page-header-title">
                        <h2 class="m-b-10"> Sub Category</h2>
                    </div>
                    <a href="index.jsp?Page=SubcategoryForm" class="btn btn-primary"><i class="fa fa-plus"></i>&nbsp;Add</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5> Sub Category List</h5>
                        </div>
                        <div class="card-body table-reponsive">
                            <table class="table table-bordered" >
                                <thead>

                                    <tr>
                                        <th scope="col">#NO</th>
                                        <th scope="col">Category id</th>
                                        <th scope="col">Sub Category</th>
                                        <th scope="col">Status</th>
                                        <th scope="col">Edit</th>
                                        <th scope="col">Delete</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%               
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("Select ct.Category,st.* from subcategory_table as st inner join category_table as ct on st.Categoryid=ct.Categoryid;");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <tr>
                                        <td><%=rs.getString("SubCategoryid")%></td>
                                         <td><%=rs.getString("Category")%></td>
                                        
                                        <td><%=rs.getString("SubCategory")%></td>
                                        <td><%if (rs.getInt("Status") == 1) {%>
                                            Active
                                            <% } else {%>
                                            Deactive
                                            <% }%></td>
                                        <td><a class="btn btn-primary" href="index.jsp?Page=SubcategoryForm&Edit=<%=rs.getString("SubCategoryid")%>">Edit</a></td>

                                        <td><a class="btn btn-danger" onclick="return confirm('Are You Sure Want to Delete Data?')" href="SubcategoryList.jsp?Delete=<%=rs.getString("SubCategoryid")%>">Delete</a></td>

                                    </tr>
                                    <%
                                        }
                                        con.close();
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
