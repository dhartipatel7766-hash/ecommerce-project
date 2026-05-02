<%-- 
    Document   : ThirdcategoryList
    Created on : 4 Jun 2025, 11:38:15 am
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
        cmd = con.prepareStatement("Delete from thirdcategory_table Where ThirdCategoryid=?");
        cmd.setString(1, Delete);
        int row = cmd.executeUpdate();
        con.close();
        if (row > 0) {
            out.print("<script>alert('Successfully Delete a Data.');window.location.href='index.jsp?Page=ThirdcategoryList'</script>");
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
                        <h2 class="m-b-10"> Third Category</h2>
                    </div>
                    <a href="index.jsp?Page=ThirdcategoryForm" class="btn btn-primary"><i class="fa fa-plus"></i>&nbsp;Add</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5> Third Category List</h5>
                        </div>
                        <div class="card-body table-reponsive">
                            <table class="table table-bordered" >
                                <thead>
                                    <tr>
                                        <th scope="col">#NO</th>
                                        <th scope="col">Category</th>
                                        <th scope="col">Sub Category</th>
                                        <th scope="col">Third categoty</th>
                                        <th scope="col">Status</th>
                                        <th scope="col">Edit</th>
                                        <th scope="col">Delete</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("Select ct.Category,st.SubCategory,tt.* from thirdcategory_table as tt inner join category_table as ct on tt.Categoryid=ct.Categoryid inner join subcategory_table as st on st.SubCategoryid=tt.SubCategoryid");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <tr>
                                        <td><%=rs.getString("ThirdCategoryid")%></td>
                                        <td><%=rs.getString("Category")%></td>
                                        <td><%=rs.getString("SubCategory")%></td>
                                        <td><%=rs.getString("ThirdCategory")%></td>
                                        <td><%=rs.getString("Status")%></td>
                                        
                                        <td><a class="btn btn-primary" href="index.jsp?Page=ThirdcategoryForm&Edit_thirdcategory=<%=rs.getString("ThirdCategoryid")%>">Edit</a></td>
                                        <td><a class="btn btn-danger" onclick="return confirm('Are You Sure Want to Delete Data?')" href="ThirdcategoryList.jsp?Delete=<%=rs.getString("ThirdCategoryid")%>">Delete</a></td>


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
