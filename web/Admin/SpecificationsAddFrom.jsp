<%-- 
    Document   : SpecificationsAddFrom
    Created on : 24 Jun 2025, 10:33:52 am
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%
    String ProductSpecification = "", SpecificationName = "", SpecificationId = "", Status = "", Edit = "", Specificationtype_edit = "", Specificationtyp = "", Specificationopn = "", Specificationopn_edit = "", SpecificationText = "";
    String Specificationtyp_Update = "", Specificationopn_update = "", Status_update = "", SpecificationText_edit = "";
    PreparedStatement cmd;
    ResultSet rs;
    Connection con;
    String Productid = request.getParameter("Edit_product");
    if (request.getParameter("btnSubmit") != null) {

        Specificationtyp = request.getParameter("dropSpecificatiType");
        Specificationopn = request.getParameter("dropSpecificationOption");
        Status = request.getParameter("dropStatus");
        SpecificationText = request.getParameter("specificationtext");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("INSERT into productspecification_table values (Null,?,?,?,?,?,NOW())");
        cmd.setString(1, Productid);
        cmd.setString(2, Specificationtyp);

        if (!SpecificationText.equals("")) {

            cmd.setString(3, SpecificationText);
            cmd.setString(4, null);

        } else {
            cmd.setString(3, null);
            cmd.setString(4, Specificationopn);

        }
        cmd.setString(5, Status);
        int row = cmd.executeUpdate();

        if (row > 0) {
            out.print("<script>alert('Data Successfully Stored!');</script>");

        } else {
            out.print("<script>alert('Something went wrong')</script>");

        }
        con.close();
    }
    if (request.getParameter("Edit") != null) {

        Edit = request.getParameter("Edit");

        Status = request.getParameter("dropStatus");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM productspecification_table WHERE ProductSpecificationid=?");
        cmd.setString(1, Edit);

        rs = cmd.executeQuery();

        while (rs.next()) {

            Specificationtype_edit = rs.getString("SpecificationType");
            Specificationopn_edit = rs.getString("SpecificationOption");
            Status = rs.getString("Status");
            SpecificationText_edit = rs.getString("Specificationtext");
        }

        con.close();
    }
    if (SpecificationText_edit == null) {
        SpecificationText_edit = "";
    }

   if (request.getParameter("btnUpdate") != null) {
    Edit = request.getParameter("Edit");
    Specificationtyp_Update = request.getParameter("dropSpecificatiType");
    Specificationopn_update = request.getParameter("dropSpecificationOption");
    Status_update = request.getParameter("dropStatus");
    SpecificationText = request.getParameter("specificationtext");

    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

    cmd = con.prepareStatement("UPDATE productspecification_table SET SpecificationType=?, Specificationtext=?, SpecificationOption=?, Status=? WHERE ProductSpecificationid=?");
    cmd.setString(1, Specificationtyp_Update);

    if (!SpecificationText.equals("")) {
        cmd.setString(2, SpecificationText);
        cmd.setString(3, null);
    } else {
        cmd.setString(2, null);
        cmd.setString(3, Specificationopn_update);
    }

    cmd.setString(4, Status_update);
    cmd.setString(5, Edit);

    int row = cmd.executeUpdate();
    con.close();

    if (row > 0) {
        out.print("<script>alert('Successfully Updated Data.')</script>");
    } else {
        out.print("<script>alert('Something went wrong while updating.')</script>");
    }
}


%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>  
        <link rel="stylesheet" href="assets/css/bootstrap.min.css" />

    </head>
    <body class="container">
        <form method="post">

            <div class="d-flex align-items-left align-items-md-center flex-column flex-md-row pt-2 pb-4">
                <div>
                    <h3 class="fw-bold mb-3">Specifications Add Form</h3>
                </div>
                <div class="ms-md-auto py-2 py-md-0">
                    <a href="index.jsp?page=SubCategoryList.jsp" class="btn btn-primary btn-round">
                        <i class="fa fa-angle-left"></i> Back
                    </a>
                </div>
            </div>
            <div class="card">
                <div class="card-header">Specifications Add Form<%=Specificationopn_edit%></div>
                <div class="card-body">
                    <!-- Specification Type Dropdown -->
                    <div class="mb-3">
                        <label for="dropSpecificatiType" class="form-label">Specification Type</label>
                        <select  id="dropSpecificatiType" name="dropSpecificatiType"  onchange="dropSpecificationtypChangeEvent()" class="form-select mb-3">
                            <option value="0">--- Select Specification Type---</option>   

                            <%                                        Class.forName(
                                        "com.mysql.cj.jdbc.Driver");
                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                cmd = con.prepareStatement("SELECT * FROM specification_table");
                                rs = cmd.executeQuery();

                                while (rs.next()) {
                            %>
                            <option value="<%=rs.getString("Specificationid")%>"

                                    <%if (Specificationtype_edit.equals(rs.getString("Specificationid"))) {
                                            out.print("selected");
                                        }%>
                                    ><%=rs.getString("SpecificationName")%></option>
                            <%                             }

                                con.close();
                            %>
                        </select>
                    </div>


                    <div class="mb-3">

                        <label for="dropSpecificationOption" class="form-label">Select Option</label>
                        <select  id="dropSpecificationOption" name="dropSpecificationOption" class="form-select mb-3">
                            <option value="0">--- Select Specification Option---</option> 
                            <%                                        Class.forName(
                                        "com.mysql.cj.jdbc.Driver");
                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                cmd = con.prepareStatement("SELECT * FROM speoption_table");
                                rs = cmd.executeQuery();

                                while (rs.next()) {
                            %>
                            <option value="<%=rs.getString("SpecificationOptionid")%>"

                                    <%
                                        if (Specificationopn_edit != null && Specificationopn_edit.equals(rs.getString("SpecificationOptionid"))) {
                                            out.print("selected");
                                        }
                                    %>><%=rs.getString("Value")%></option>
                            <%                             }

                                con.close();
                            %>
                        </select>
                        

                        <input type="hidden" id="hiddenSpecOption" value="<%=Specificationopn_edit%>">
                        <input type="text" class="form-control" name="specificationtext" value="<%=SpecificationText_edit%>" id="idspecificationtext" style="display:none;">
                    </div>

                    <div class="mb-3">
                        <label for="dropStatus" class="form-label mb-3">Status</label>
                        <select name="dropStatus" class="form-control">
                            <option  <% if (Status.equals(String.valueOf(1))) {
                                    out.print("selected");
                                }%> value="1" >Active</option>
                            <option  <% if (Status.equals(String.valueOf(0))) {
                                    out.print("selected");
                                }%> value="0">Deactive</option>
                        </select>                    </div>
                </div>

                <div class="card-footer text-body-secondary text-center">

                    <%if (request.getParameter("Edit") != null) {
                    %><button type="submit" name="btnUpdate" class="btn btn-lg btn-success"><i class="fa fa-save"></i> Update</button><%
                    } else {
                    %>                    <button type="submit" name="btnSubmit" class="btn btn-success btn-lg"><i class="fa fa-save"></i> Save</button>

                    <%
                        }
                    %>
                    <button type="submit" name="btnCancel" class="btn btn-secondary btn-lg">&times; Cancel</button>
                </div>
            </div>
        </form>

        <script src="AjaxCall/Jquery.js"></script>
        <script src="AjaxCall/SpeForm.js"></script>

        <script>
                            function dropSpecificationtypChangeEvent()
                            {
                                var SpeopnId = dropSpecificatiType.value;
                                SpecificationopnFill(SpeopnId);
                            }


                            window.onload = function () {

                                const specificationText = "<%= SpecificationText_edit%>";
                                const textInput = document.getElementById("idspecificationtext");
                                const dropdown = document.getElementById("dropSpecificationOption");

                                if (specificationText !== "") {
                                    textInput.style.display = "block";
                                    dropdown.style.display = "none";
                                } else {
                                    textInput.style.display = "none";
                                    dropdown.style.display = "block";
                                }
                            };

        </script>

    </body>
</html>
w