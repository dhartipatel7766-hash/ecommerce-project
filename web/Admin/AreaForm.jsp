<%-- 
    Document   : AreaForm
    Created on : 4 Jun 2025, 9:44:07 pm
    Author     : dhart
--%>


<%@page import="java.sql.*" %>
<%
    String Status = "", Category = "", SubCategory = "", EditId = "", State = "", city = "", area = "", Country = "", Country_edit = "";
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
    String Stateid = "";
    if (request.getParameter("btnSubmit") != null) {

        Country = request.getParameter("dropCountry");
        State = request.getParameter("dropState");
        city = request.getParameter("dropCity");
        area = request.getParameter("txtArea");
        Status = request.getParameter("Statusdropdown");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM area_table WHERE AreaName=?");
        cmd.setString(1, area);

        rs = cmd.executeQuery();

        if (rs.next()) {

            if (rs.getString("AreaName").equals(area)) {
                out.print("<script>alert('AreaName already Exists!')</script>");
            }
        } else {

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

            cmd = con.prepareStatement("INSERT into area_table values (Null,?,?,?,?,?)");
            cmd.setString(1, Country);
            cmd.setString(2, State);
            cmd.setString(3, city);
            cmd.setString(4, area);
            cmd.setString(5, Status);

            int row = cmd.executeUpdate();

            if (row > 0) {
                out.print("<script>alert('Data Successfully Stored!')</script>");

            } else {
                out.print("<script>alert('Something went wrong')</script>");

            }

        }

        con.close();
    }

    if (request.getParameter("Edit") != null) {
        String Edit = request.getParameter("Edit");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("SELECT * FROM area_table WHERE Areaid = ?");
        cmd.setString(1, Edit);
        rs = cmd.executeQuery();

        if (rs.next()) {
            Country_edit = rs.getString("Countryid");
            State = rs.getString("Stateid");
            city = rs.getString("Cityid");
            area = rs.getString("AreaName");
            Status = rs.getString("Status");

        }
//            rs.close();
        cmd.close();
        con.close();
    }
    if (request.getParameter("btnUpdate") != null) {

        String Edit = request.getParameter("Edit");
        area = request.getParameter("txtArea");
        String Country_update = request.getParameter("dropCountry");
        String State_update = request.getParameter("dropState");
        String city_update = request.getParameter("dropCity");
        Status = request.getParameter("Statusdropdown");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM area_table WHERE AreaName=? AND Areaid!=?");
        cmd.setString(1, area);
        cmd.setString(2, Edit);

        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('Area already exists!');</script>");
        } else {

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
            cmd = con.prepareStatement("Update area_table set Countryid=?,Stateid=?,Cityid=?,AreaName=?,Status=? Where Areaid=?");
            cmd.setString(1, Country_update);
            cmd.setString(2, State_update);
            cmd.setString(3, city_update);
            cmd.setString(4, area);
            cmd.setString(5, Status);
            cmd.setString(6, Edit);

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
        <title>Area Form</title>
    </head>
    <body>

        <form method="post">
            <!-- [ breadcrumb ] start -->
            <div class="page-header">
                <div class="page-block d-flex justify-content-between">
                    <div class="page-header-title">
                        <h2 class="m-b-10">Area</h2>
                    </div>
                    <a href="index.jsp?Page=AreaList" class="btn btn-primary">Back</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>Area Form</h5>
                        </div>
                        <div class="card-body">

                            <!-- State Dropdown -->
                            <div class="mb-3">
                                <label for="dropState" class="form-label">State</label>
                                <select name="dropState" id="dropState" class="form-select mb-3" onchange="dropStateChangeEvent()" aria-label="Default select example">
                                    <option value="">--select State---</option>
                                    <%                                        Class.forName(
                                                "com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT * FROM state_table");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <option value="<%=rs.getString("Stateid")%>"

                                            <%if (State.equals(rs.getString("Stateid"))) {
                                                    out.print("selected");
                                                }%>
                                            ><%=rs.getString("StateName")%></option>
                                    <%                             }


                                    %>
                                </select>
                            </div>

                            <!-- City Dropdown -->
                            <div class="mb-3">
                                <label for="dropCity" class="form-label">City</label>
                                <select name="dropCity" id="dropCityid" class="form-select mb-3" aria-label="Default select example">
                                    <option value="">--select City---</option>
                                    <%                                        Class.forName(
                                                "com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT * FROM city_table");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <option value="<%=rs.getString("Cityid")%>"

                                            <%if (city.equals(rs.getString("Cityid"))) {
                                                    out.print("selected");
                                                }%>
                                            ><%=rs.getString("CityName")%></option>
                                    <%                             }
                                        con.close();

                                    %>
                                </select>
                            </div>

                            <!-- Area Input -->
                            <div class="mb-3">
                                <label for="txtArea" class="form-label">Area</label>

                                <input type="text" class="form-control" name="txtArea" value="<%=area%>">
                            </div>

                            <!-- Status Dropdown -->
                            <div class="mb-3">
                                <label for="dropStatus" class="form-label">Status</label>
                                <select name="Statusdropdown" class="form-control">
                                    <option value="--SELECT--STATUS--">--SELECT--STATUS--</option> 
                                    <option value="Active"<%
                                        if (Status.equals("Active")) {
                                            out.print("selected");
                                        }%>>Active</option>  
                                    <option value="Deactive"<%
                                        if (Status.equals("Deactive")) {
                                            out.print("selected");
                                        }%>>Deactive</option> 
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
            </div>
            <!-- [ Main Content ] end -->
        </form>
        <script src="AjaxCall/Jquery.js"></script>
        <script src="AjaxCall/City.js"></script>





        <script src="AjaxCall/Area.js"></script>
        <script>
                                   function dropStateChangeEvent()
                                   {
                                       var StateId = dropState.value;
                                       AreaFill(StateId);
                                   }
        </script>
    </body>
</html>
