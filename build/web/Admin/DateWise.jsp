<%-- 
    Document   : DateWise
    Created on : 6 Jun 2025
    Author     : dhart
--%>

<%@page import="java.sql.*"%>
<%
    Connection con ;
    PreparedStatement cmd ;
    ResultSet rs ;
    String reportDate = request.getParameter("reportDay");
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Date Wise Report</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    </head>
    <body>
        <div class="container mt-4">
            <form method="post">
                <div class="d-flex align-items-left align-items-md-center flex-column flex-md-row pt-2 pb-4">
                    <div>
                        <h3 class="fw-bold mb-3">Report Date</h3>
                        <h6 class="op-7 mb-2">Add or Update Report Date Here</h6>
                    </div>
                    <div class="ms-md-auto py-2 py-md-0">
                        <a href="index.jsp?page=DateWise.jsp" class="btn btn-primary btn-round">
                            <i class="fa fa-angle-left"></i> Back
                        </a>
                    </div>
                </div>

                <div class="card">
                    <div class="card-header">
                        Report Date
                    </div>
                    <div class="card-body">        
                        <div class="mb-3">
                            <label for="daySelect" class="form-label">Select Date</label>
                            <input type="date" name="reportDay" class="form-control"
                                   <%
                                       if (reportDate != null) {
                                   %>
                                   value="<%= reportDate%>"
                                   <%
                                       }
                                   %>>
                        </div>
                    </div>
                    <div class="card-footer text-body-secondary text-center">
                        <button type="submit" name="btnSubmit" class="btn btn-primary btn-lg">
                            <i class="fa fa-search"></i> Show
                        </button>
                    </div>
                </div>
            </form>

            <br>

            <table class="table table-bordered">
                <thead class="table-light">
                    <tr>
                        <th>Order Number</th>
                        <th>Price</th>
                        <th>Bill No</th>
                        <th>Quantity</th>
                        <th>Entry Date</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (reportDate != null && !reportDate.isEmpty()) {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                            cmd = con.prepareStatement(
                                    "SELECT ot.Orderid, od.Price, ot.BillNo, od.Quantity, ot.EntryDate "
                                    + "FROM order_table ot "
                                    + "INNER JOIN orderdetail_table od ON ot.Orderid = od.Orderid "
                                    + "WHERE DATE(ot.EntryDate) = ?"
                            );
                            cmd.setString(1, reportDate);
                            rs = cmd.executeQuery();
                            rs = cmd.executeQuery();

                            while (rs.next()) {

                    %>
                    <tr>
                        <td><%= rs.getInt("Orderid")%></td>
                        <td><%= rs.getInt("Price")%></td>
                        <td><%= rs.getString("BillNo")%></td>
                        <td><%= rs.getInt("Quantity")%></td>
                        <td><%= rs.getString("EntryDate")%></td>
                    </tr>
                    <%
                            }

                            rs.close();
                            cmd.close();
                            con.close();
                        }
                    %>
                </tbody>
            </table>
        </div>
    </body>
</html>
