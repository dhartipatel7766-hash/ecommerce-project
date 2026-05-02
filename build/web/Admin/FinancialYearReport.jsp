<%-- 
Document   : FinancialYearReport
Created on : 6 Jun 2025
Author     : dhart
--%>
<%@page import="java.util.Calendar"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;

    // Get selected year from request
    String selectedYear = request.getParameter("financialYear");

    // Database variables
    String startDate = "";
    String endDate = "";
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Financial Year Report</title>
    <script>
        // Auto submit form when dropdown changes
        function submitForm() {
            document.getElementById('financialForm').submit();
        }
    </script>
</head>
<body>
    <form method="post" id="financialForm">
        <div class="d-flex align-items-left align-items-md-center flex-column flex-md-row pt-2 pb-4">
            <div>
                <h3 class="fw-bold mb-3">Financial Year Report</h3>
                <h6 class="op-7 mb-2">Select Financial Year to View Report</h6>
            </div>
            <div class="ms-md-auto py-2 py-md-0">
                <a href="index.jsp?page=FinancialYearReport.jsp" class="btn btn-primary btn-round">
                    <i class="fa fa-angle-left"></i> Back
                </a>
            </div>
        </div>

        <div class="card">
            <div class="card-header">Financial Year</div>
            <div class="card-body">        
                <div class="mb-3">
                    <label for="financialYear" class="form-label">Financial Year</label>
                    <select class="form-control" id="financialYear" name="financialYear" onchange="submitForm()">
                        <%
                            Calendar cal = Calendar.getInstance();
                            int year = cal.get(Calendar.YEAR);

                            for (int i = 2021; i <= year; i++) {
                                String fullYear = i + " - " + (i + 1);
                        %>
                             <option value="<%= fullYear %>"><%= fullYear %></option>
                        <%
                            }
                        %>
                    </select>
                </div>
            </div>
        </div>

        <%
            if (selectedYear != null && !selectedYear.isEmpty()) {
                String[] years = selectedYear.split(" - ");
                startDate = years[0] + "-04-01";
                endDate = years[1] + "-03-31";

                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                cmd = con.prepareStatement("SELECT * FROM order_table WHERE EntryDate BETWEEN ? AND ?");
                cmd.setString(1, startDate);
                cmd.setString(2, endDate);
                rs = cmd.executeQuery();
        %>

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
                    while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("Orderid") %></td>
                    <td><%= rs.getString("BillNo") %></td>
                    <td><%= rs.getInt("Userid") %></td>
                    <td><%= rs.getInt("TotalAmount") %></td>
                    <td><%= rs.getInt("TotalQuantity") %></td>
                    <td><%= rs.getString("OrderStatus") %></td>
                    <td><%= rs.getString("PaymentType") %></td>
                    <td><%= rs.getString("PaymentStatus") %></td>
                    <td><%= rs.getDate("EntryDate") %></td>
                </tr>
                <%
                    }
                    con.close();
                %>
            </tbody>
        </table>
        <%
            }
        %>
    </form>
</body>
</html>
