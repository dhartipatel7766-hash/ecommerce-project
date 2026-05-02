<%-- 
    Document   : MonthReport
    Created on : 6 Jun 2025, 9:22:24 am
    Author     : dhart
--%>

<%@page import="java.time.LocalDate"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.sql.*"%>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
//    String reportMonth = request.getParameter("reportMonth");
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
            <div class="d-flex align-items-left align-items-md-center flex-column flex-md-row pt-2 pb-4">
                <div>
                    <h3 class="fw-bold mb-3">Report Month</h3>
                    <h6 class="op-7 mb-2">Add or Update Report month Here</h6>
                </div>
                <div class="ms-md-auto py-2 py-md-0">
                    <a href="index.jsp?page=MonthReport.jsp" class="btn btn-primary btn-round"><i class="fa fa-angle-left"></i> Back</a>
                </div>
            </div>
            <div class="card">
                <div class="card-header">
                    Report Months
                </div>
                <div class="card-body">        
                    <div class="mb-3">
                        <label for="daySelect" class="form-label">Select Month</label>

                        
                        <%
                          
                            String reportMonth = request.getParameter("reportMonth");

                        %>
                         
                        <input type="month" name="reportMonth" class="form-control"
                                   <%
                                       if (reportMonth != null) {
                                   %>
                                   value="<%= reportMonth%>"
                                   <%
                                       }
                                   %>>
                    </div>
                </div>
                <div class="card-footer text-body-secondary text-center">
                    <button type="submit" name="btnSubmit" class="btn btn-primary btn-lg"><i class="fa fa-search"></i> Show</button>
                </div>
            </div>

            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Bill No</th>
                        <th>User id</th>
                        <th>Amount</th>
                        <th>Quantity</th>
                        <th>Order Status</th>
                        <th>Payment Type</th>
                        <th>payment Status</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (reportMonth != null && !reportMonth.isEmpty()) {
                            String queryMonth = reportMonth + "-01";
                            LocalDate monthDate = LocalDate.parse(queryMonth);
                            int selectedMonthVal = monthDate.getMonthValue();
                            int selectedYearVal = monthDate.getYear();
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                            cmd = con.prepareStatement("SELECT * FROM order_table WHERE MONTH(entrydate)=? AND YEAR(entrydate)=?");

                            cmd.setInt(1, selectedMonthVal);
                            cmd.setInt(2, selectedYearVal);
                            rs = cmd.executeQuery();

                            while (rs.next()) {

                    %>
                    <tr>
    <td><%= rs.getInt("Orderid") %></td>
                    <td><%= rs.getString("BillNo") %></td>
                    <td><%= rs.getInt("Userid") %></td>
                    <td><%= rs.getDouble("TotalAmount") %></td>
                    <td><%= rs.getInt("TotalQuantity") %></td>
                    <td><%= rs.getString("OrderStatus") %></td>
                    <td><%= rs.getString("PaymentType") %></td>
                    <td><%= rs.getString("PaymentStatus") %></td>
                    <td><%= rs.getDate("entrydate") %></td>
</tr>
                    <%
                            }

                        }
                    %>
                </tbody>
            </table>
        </form>
    </body>
</html>
