<%-- 
    Document   : StateList
    Created on : 4 Jun 2025, 9:33:25 pm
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
        cmd = con.prepareStatement("Delete from state_table Where Stateid=?");
        cmd.setString(1, Delete);
        int row = cmd.executeUpdate();
        con.close();
        if (row > 0) {
            out.print("<script>alert('Successfully Delete a Data.');window.location.href='index.jsp?Page=StateList'</script>");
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
                        <h2 class="m-b-10">State List</h2>
                    </div>
                    <a href="index.jsp?Page=StateForm" class="btn btn-primary"><i class="fa fa-plus"></i>&nbsp;Add</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>State List</h5>
                        </div>
                        <div class="card-body table-reponsive">
                            <table class="table table-bordered" >
                                <thead>
                                    <tr>
                                        <th scope="col">Id</th>
                                        <th scope="col">Country </th>
                                        <th scope="col">State</th>

                                        <th scope="col">Status</th>
                                        <th scope="col">Edit</th>
                                        <th scope="col">Delete</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("Select ct.Country,st.* from state_table as st inner join country_table as ct on st.Countryid=ct.Countryid");

                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <tr>
                                        <td><%=rs.getString("Stateid")%></td>
                                        <td><%=rs.getString("Country")%></td>
                                        <td><%=rs.getString("StateName")%></td>

                                        <td><%if (rs.getInt("Status") == 1) {%>
                                            Active
                                            <% } else {%>
                                            Deactive
                                            <% }%></td>
                                        <td><a class="btn btn-primary" href="index.jsp?Page=StateForm&Edit=<%=rs.getString("Stateid")%>">Edit</a></td>

                                        <td><a class="btn btn-danger" onclick="return confirm('Are You Sure Want to Delete Data?')" href="StateList.jsp?Delete=<%=rs.getString("Stateid")%>">Delete</a></td>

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
