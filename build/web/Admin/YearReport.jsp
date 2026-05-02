<%-- 
    Document   : YearReport
    Created on : 6 Jun 2025
    Author     : dhart
--%>

<%@page import="java.sql.*" %>
<%@page import="java.time.Year"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Year Report</title>
    </head>
    <body>
        <form method="post">
            <div class="d-flex align-items-left align-items-md-center flex-column flex-md-row pt-2 pb-4">
                <div>
                    <h3 class="fw-bold mb-3">Report Year</h3>
                    <h6 class="op-7 mb-2">Select Year to View Report</h6>
                </div>
                <div class="ms-md-auto py-2 py-md-0">
                    <a href="index.jsp?page=YearReport.jsp" class="btn btn-primary btn-round">
                        <i class="fa fa-angle-left"></i> Back
                    </a>
                </div>
            </div>

            <div class="card">
                <div class="card-header">Report Year</div>
                <div class="card-body">        
                    <div class="mb-3">
                        <label for="reportYear" class="form-label">Select Year</label>
                        <select class="form-control" id="reportYear" name="reportYear">
                            <%
                                int currentYear = Year.now().getValue();
                                String selectedYear = request.getParameter("reportYear");
                                if (selectedYear == null) {
                                    selectedYear = String.valueOf(currentYear);
                                }

                                for (int year = 2010; year <= currentYear; year++) {
                            %>
                            <option value="<%= year%>" 
                                    <%
                                        if (String.valueOf(year).equals(selectedYear)) {
                                            out.print("selected");
                                        }
                                    %>>
                                <%= year%>
                            </option>

                            <%
                                }
                            %>
                        </select>
                    </div>
                </div>
                <div class="card-footer text-body-secondary text-center">
                    <button type="submit" name="btnSubmit" class="btn btn-primary btn-lg">
                        <i class="fa fa-search"></i> Show
                    </button>
                </div>
            </div>

            <table class="table table-bordered mt-4">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Bill No</th>
                        <th>User ID</th>
                        <th>Amount</th>
                        <th>Quantity</th>
                        <th>Order Status</th>
                        <th>Payment Type</th>
                        <th>Payment Status</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        String reportYear = request.getParameter("reportYear");
                        if (reportYear != null) {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

                            cmd = con.prepareStatement("SELECT * FROM order_table WHERE YEAR(entrydate) = ?");
                            cmd.setString(1, reportYear);
                            rs = cmd.executeQuery();

                            while (rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("Orderid")%></td>
                        <td><%= rs.getString("BillNo")%></td>
                        <td><%= rs.getInt("Userid")%></td>
                        <td><%= rs.getDouble("TotalAmount")%></td>
                        <td><%= rs.getInt("TotalQuantity")%></td>
                        <td><%= rs.getString("OrderStatus")%></td>
                        <td><%= rs.getString("PaymentType")%></td>
                        <td><%= rs.getString("PaymentStatus")%></td>
                        <td><%= rs.getDate("entrydate")%></td>
                    </tr>
                    <%
                            }
                            con.close();
                        }
                    %>
                </tbody>
            </table>
        </form>
    </body>
</html>
