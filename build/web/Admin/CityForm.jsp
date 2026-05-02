<%-- 
    Document   : CityForm
    Created on : 4 Jun 2025, 9:41:16 pm
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%
    String Status = "", Category = "", State = "", Country = "", City = "";
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;

    if (request.getParameter("btnSubmit") != null) {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Select * from city_table Where CityName=?");
        cmd.setString(1, request.getParameter("txtCity"));
        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('This City Is Already Exist')</script>");
        } else {
            cmd = con.prepareStatement("Insert into city_table values(NULL,?,?, ?,?, NOW())");
            cmd.setString(1, request.getParameter("dropCountry"));
            cmd.setString(2, request.getParameter("dropState"));
            cmd.setString(3, request.getParameter("txtCity"));
            cmd.setString(4, request.getParameter("dropStatus"));

            cmd.executeUpdate();
            out.print("<script>alert('Your Data is Successfully Stored in Database.')</script>");
        }
        con.close();
    }

    if (request.getParameter("Edit") != null) {
        String Edit = request.getParameter("Edit");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Select * from city_table Where Cityid=?");
        cmd.setString(1, Edit);
        rs = cmd.executeQuery();

        if (rs.next()) {

            Country = rs.getString("Countryid");
            State = rs.getString("Stateid");
            City = rs.getString("CityName");
            Status = rs.getString("Status");

        }
        con.close();
    }

    if (request.getParameter("btnUpdate") != null) {

        String Country_Updated = request.getParameter("dropCountry");
        String State_Updated = request.getParameter("dropState");
        String City_Updated = request.getParameter("txtCity");
        String status_Updated = request.getParameter("dropStatus");
        String Edit_QS = request.getParameter("Edit");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM city_table WHERE CityName=? AND Cityid!=?");
        cmd.setString(1, City_Updated);
        cmd.setString(2, Edit_QS);

        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('City already exists!');</script>");
        } else {

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
            cmd = con.prepareStatement("UPDATE city_table set Countryid=?,Stateid=?,CityName=?,Status=? WHERE Cityid=?");
            cmd.setString(1, Country_Updated);
            cmd.setString(2, State_Updated);
            cmd.setString(3, City_Updated);
            cmd.setString(4, status_Updated);
            cmd.setString(5, Edit_QS);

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
                        <h2 class="m-b-10">City</h2>
                    </div>
                    <a href="index.jsp?Page=CityList" class="btn btn-primary"><i class="fa fa-angle-left"></i>&nbsp;Back</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>City Form</h5>
                        </div>

                        <div class="card-body">
                            <div class="mb-3">
                                <label for="dropStatus" class="form-label">Country</label>
                                <select name="dropCountry" id="dropCountryid" onchange="dropContryChangeEvent()" class="form-select mb-3"  aria-label="Default select example">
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
                                <label for="dropState" class="form-label">State</label>
                                <select name="dropState" id="dropStateid" class="form-select mb-3" aria-label="Default select example">
                                    <option value="">--select State---</option>
                                    <%
                                        Class.forName(
                                                "com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT * FROM state_table");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <option value="<%=rs.getString("Stateid")%>"

                                            <%if (Country.equals(rs.getString("Stateid"))) {
                                                    out.print("selected");
                                                }%>
                                            ><%=rs.getString("StateName")%></option>
                                    <%                             }

                                        con.close();
                                    %>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="txtCity " class="form-label">City</label>
                                <input type="text" required="" class="form-control" id="txtCity" name="txtCity" value="<%=City%>">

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
                        </div>                    </div>
                </div>
                <!-- [ sample-page ] end -->
            </div>
            <!-- [ Main Content ] end -->
        </form>
                            
                            
                 <script src="AjaxCall/Jquery.js"></script>
                 <script src="AjaxCall/City.js"></script>

        <script>
                            function dropContryChangeEvent()
                            {
                                var contryId = dropCountryid.value;
                                StateFill(contryId);
                            }
        </script>
    </body>
</html>
