<%-- 
    Document   : StateForm
    Created on : 4 Jun 2025, 9:33:13 pm
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
    String Country = "", Status = "", name = "";
//    if (request.getParameter("btnSubmit") != null) {
//        name = request.getParameter("txtState");
//        Country = request.getParameter("dropCountry");
//        Status = request.getParameter("dropStatus");

//        Class.forName("com.mysql.cj.jdbc.Driver");
//        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
//        cmd = con.prepareStatement("INSERT INTO state_table VALUES (null,?,?,?)");
//
//        cmd.setString(1, name);
//        cmd.setString(2, Country);
//        cmd.setString(3, Status);
//
//        int result = cmd.executeUpdate();
//        if (result > 0) {
//            out.print("<script>alert('State added successfully!'); window.location.href='index.jsp?page=StateForm.jsp';</script>");
//        } else {
//            out.print("<script>alert('Something went wrong!');</script>");
//        }
//        con.close();
//    }
    if (request.getParameter("btnSubmit") != null) {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Select * from state_table Where StateName=?");
        cmd.setString(1, request.getParameter("txtState"));
        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('This State Is Already Exist')</script>");
        } else {
            cmd = con.prepareStatement("Insert into state_table values(NULL,?,?,?)");

            cmd.setString(1, request.getParameter("txtState"));
            cmd.setString(2, request.getParameter("dropCountry"));
            cmd.setString(3, request.getParameter("dropStatus"));

            cmd.executeUpdate();
            out.print("<script>alert('Your Data is Successfully Stored in Database.')</script>");
        }
        con.close();
    }

    if (request.getParameter("Edit") != null) {
        String Edit = request.getParameter("Edit");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Select * from state_table Where Stateid=?");
        cmd.setString(1, Edit);
        rs = cmd.executeQuery();

        if (rs.next()) {
            name = rs.getString("StateName");
            Country = rs.getString("Countryid");
            Status = rs.getString("Status");

        }
        con.close();
    }
    if (request.getParameter("btnUpdate") != null) {

        String Edit = request.getParameter("Edit");
        name = request.getParameter("txtState");
        String Country_Update = request.getParameter("dropCountry");
        Status = request.getParameter("dropStatus");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM state_table WHERE StateName=? AND Stateid!=?");
        cmd.setString(1, name);
        cmd.setString(2, Edit);

        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('State already exists!');</script>");
        } else {

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

            cmd = con.prepareStatement("Update state_table set StateName=?,Countryid=?,Status=? Where Stateid=?");
            cmd.setString(1, name);
            cmd.setString(2, Country_Update);
            cmd.setString(3, Status);
            cmd.setString(4, Edit);

            int row = cmd.executeUpdate();

            if (row > 0) {
                out.print("<script>alert('Successfully Updated Data!');</script>");
            } else {
                out.print("<script>alert('Something went wrong!');</script>");
            }
        }

        con.close();
    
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
                        <h2 class="m-b-10">State</h2>
                    </div>
                    <a href="index.jsp?Page=StateList" class="btn btn-primary"><i class="fa fa-angle-left"></i>&nbsp;Back</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>State Form</h5>
                        </div>
                        <div class="card-body">


                            <div class="mb-3">
                                <label for="dropCountry" class="form-label">Country</label>
                                <select name="dropCountry" class="form-select mb-3" aria-label="Default select example">
                                    <option value="">--select County---</option>
                                    <%                                        Class.forName(
                                                "com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT * FROM country_table");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <option value="<%=rs.getString("Countryid")%>"

                                            <%if (Country.equals(rs.getString("Countryid"))) {
                                                    out.print("selected");
                                                }%>
                                            ><%=rs.getString("Country")%></option>
                                    <%                             }

                                        con.close();
                                    %>
                                </select>

                            </div>
                            <div class="mb-3">
                                <label for="txtCategory" class="form-label">State</label>
                                <input type="text" required="" class="form-control" id="txtState" name="txtState" value="<%=name%>">

                            </div>

                            <div class="mb-3">
                                <label for="dropStatus" class="form-label">Status</label>
                                <select name="dropStatus" class="form-control">
                                    <option  <% if (Status.equals(String.valueOf(1))) {
                                            out.print("selected");
                                        }%> value="1" >Active</option>
                                    <option  <% if (Status.equals(String.valueOf(0))) {
                                            out.print("selected");
                                        }%> value="0">Deactive</option>
                                </select>
                            </div>

                        </div>
                        <div class="card-footer text-center">

                            <%if (request.getParameter("Edit") != null) {
                            %><button type="submit" name="btnUpdate" class="btn btn-lg btn-success"><i class="fa fa-save"></i> Update</button><%
                            } else {
                            %><button type="submit" name="btnSubmit" class="btn btn-lg btn-success"><i class="fa fa-save"></i> Save</button>
                            <%
                                }
                            %>
                            <button type="submit" name="btnCancel" class="btn btn-lg btn-danger">&times; Cancel</button>
                        </div>

                    </div>
                </div>
                <!-- [ sample-page ] end -->
            </div>
            <!-- [ Main Content ] end -->
        </form>
    </body>
</html>
