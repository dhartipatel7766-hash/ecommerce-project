<%-- 
    Document   : CityList
    Created on : 4 Jun 2025, 9:41:26 pm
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
        cmd = con.prepareStatement("Delete from city_table Where Cityid=?");
        cmd.setString(1, Delete);
        int row = cmd.executeUpdate();
        con.close();
        if (row > 0) {
            out.print("<script>alert('Successfully Delete a Data.');window.location.href='index.jsp?Page=CityList'</script>");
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
                        <h2 class="m-b-10">City List</h2>
                    </div>
                    <a href="index.jsp?Page=CityForm" class="btn btn-primary"><i class="fa fa-plus"></i>&nbsp;Add</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>City List</h5>
                        </div>
                        <div class="card-body table-reponsive">
                          <table class="table table-bordered" >
                    <thead>
                        <tr>
                            <th scope="col">Id</th>
                            <th scope="col">Country Id</th>
                            <th scope="col">State</th>
                            <th scope="col">City</th>
                            <th scope="col">Status</th>
                            <th scope="col">Edit</th>
                            <th scope="col">Delete</th>
                        </tr>
                    </thead>
                      <tbody>
                                    <%                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("Select * from city_table as ct inner join country_table as cnt on ct.Countryid=cnt.Countryid inner join state_table as st on st.Stateid=ct.Stateid");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <tr>
                                        <td><%=rs.getString("Cityid")%></td>
                                        <td><%=rs.getString("Country")%></td>
                                        <td><%=rs.getString("StateName")%></td>
                                        <td><%=rs.getString("CityName")%></td>
                                        <td><%if (rs.getInt("Status") == 1) {%>
                                            Active
                                            <% } else {%>
                                            Deactive
                                            <% }%></td>
                                        <td><a class="btn btn-primary" href="index.jsp?Page=CityForm&Edit=<%=rs.getString("Cityid")%>">Edit</a></td>

                                        <td><a class="btn btn-danger" onclick="return confirm('Are You Sure Want to Delete Data?')" href="CityList.jsp?Delete=<%=rs.getString("Cityid")%>">Delete</a></td>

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
