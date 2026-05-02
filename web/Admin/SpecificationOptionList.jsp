<%-- 
    Document   : SpecificationOptionList
    Created on : 5 Jun 2025, 10:35:49 am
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
        cmd = con.prepareStatement("Delete from speoption_table Where SpecificationOptionid=?");
        cmd.setString(1, Delete);
        int row = cmd.executeUpdate();
        con.close();
        if (row > 0) {
            out.print("<script>alert('Successfully Delete a Data.');window.location.href='index.jsp?Page=SpecificationOptionList'</script>");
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
                        <h2 class="m-b-10">Specification List</h2>
                    </div>
                    <a href="index.jsp?Page=SpecificationOptionForm" class="btn btn-primary"><i class="fa fa-plus"></i>&nbsp;Add</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>Specification List</h5>
                        </div>
                        <div class="card-body table-reponsive">
                            <table class="table table-bordered" >
                                <thead>
                                    <tr>
                                        <th scope="col">Id</th>
                                        <th scope="col">Specification ID</th>
                                        <th scope="col">Value</th>

                                        <th scope="col">Status</th>
                                        <th scope="col">Edit</th>
                                        <th scope="col">Delete</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("Select * from specification_table as st inner join speoption_table as spt on st.Specificationid=spt.Specificationid;");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <tr>
                                        <td><%=rs.getString("SpecificationOptionid")%></td>
                                        <td><%=rs.getString("SpecificationName")%></td>
                                        <td><%=rs.getString("Value")%></td>
                                        <td><%if (rs.getInt("Status") == 1) {%>
                                            Active
                                            <% } else {%>
                                            Deactive
                                            <% }%></td>
                                        <td><a class="btn btn-primary" href="index.jsp?Page=SpecificationOptionForm&Edit=<%=rs.getString("SpecificationOptionid")%>">Edit</a></td>

                                        <td><a class="btn btn-danger" onclick="return confirm('Are You Sure Want to Delete Data?')" href="SpecificationOptionList.jsp?Delete=<%=rs.getString("SpecificationOptionid")%>">Delete</a></td>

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
