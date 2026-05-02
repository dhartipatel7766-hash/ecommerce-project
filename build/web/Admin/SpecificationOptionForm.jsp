<%-- 
    Document   : SpecificationOptionForm
    Created on : 4 Jun 2025, 9:50:21 pm
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%
    String Specification = "", Value = "", Status = "", value = "", Category_edit = "";
    String SpecificationType_edit = "", SpecificationOptionValue_edit = "", Status_edit = "", EditQS = "";
    String SpecificationOptionValue_updated = "", SpecificationType_updated = "", Status_updated = "";
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;

    if (request.getParameter("btnSubmit") != null) {

        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Select * from speoption_table Where Value=?");
        cmd.setString(1, request.getParameter("txtvalue"));
        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('This value Is Already Exist')</script>");
        } else {
            cmd = con.prepareStatement("Insert into speoption_table values(NULL,?, ?, ?, NOW())");
            cmd.setString(1, request.getParameter("dropSpecificationOption"));
            cmd.setString(2, request.getParameter("txtvalue"));
            cmd.setString(3, request.getParameter("dropStatus"));
            cmd.executeUpdate();
            out.print("<script>alert('Your Data is Successfully Stored in Database.')</script>");
        }

    }

    if (request.getParameter("Edit") != null) {
        String Edit = request.getParameter("Edit");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("SELECT * FROM speoption_table WHERE SpecificationOptionid = ?");
        cmd.setString(1, Edit);
        rs = cmd.executeQuery();

        if (rs.next()) {

            Category_edit = rs.getString("Specificationid");
            Value = rs.getString("Value");
            Status = rs.getString("Status");

        }
//            rs.close();
        cmd.close();
        con.close();
    }

    if (request.getParameter("btnUpdate") != null) {

        SpecificationType_updated = request.getParameter("dropSpecificationOption");
        SpecificationOptionValue_updated = request.getParameter("txtvalue");
        Status_updated = request.getParameter("dropStatus");
        EditQS = request.getParameter("Edit");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM speoption_table WHERE Value=? AND SpecificationOptionid!=?");
        cmd.setString(1, SpecificationOptionValue_updated);
        cmd.setString(2, EditQS);

        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('specification Option Value already exists!');</script>");

        } else {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
            cmd = con.prepareStatement("UPDATE speoption_table SET Specificationid=?,Value=?,Status=? WHERE SpecificationOptionid=?");
            cmd.setString(1, SpecificationType_updated);
            cmd.setString(2, SpecificationOptionValue_updated);
            cmd.setString(3, Status_updated);
            cmd.setString(4, EditQS);

            int row = cmd.executeUpdate();

            if (row > 0) {
                out.print("<script>alert('Successfully Data Updated!');</script>");

            } else {
                out.print("<script>alert('Something went wrong!');</script>");

            }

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
                        <h2 class="m-b-10">Specification</h2>
                    </div>
                    <a href="index.jsp?Page=SpecificationOptionList" class="btn btn-primary"><i class="fa fa-angle-left"></i>&nbsp;Back</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>Specification Form</h5>
                        </div>
                        <div class="card-body">

                            <div class="mb-3">
                                <label for="txtSpecification" class="form-label">Specification </label>
                                <select name="dropSpecificationOption" id="dropSpecificationOption" class="form-select mb-3" aria-label="Default select example">
                                    <option value="">--select Option---</option>
                                    <%                                        Class.forName(
                                                "com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
//                                        cmd = con.prepareStatement("SELECT * FROM specification_table");
                                        cmd=con.prepareStatement("SELECT * FROM specification_table where SpecificationType  = 'Options';");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <option value="<%=rs.getString("Specificationid")%>"

                                            <%if (Category_edit.equals(rs.getString("Specificationid"))) {
                                                    out.print("selected");
                                                }%>
                                            ><%=rs.getString("SpecificationName")%></option>
                                    <%                             }

                                        con.close();
                                    %>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label for="txtSpecification" class="form-label">Value</label>
                                <input type="text" required="" class="form-control" id="txtvalue" name="txtvalue" value="<%=Value%>">
                            </div>

                            <div class="mb-3">
                                <label for="dropStatus" class="form-label">Status</label>
                                <select name="dropStatus" class="form-control">
                                    <option <% if (Status.equals(String.valueOf(1))) {
                                            out.print("selected");
                                        }%> value="1" >Active</option>
                                    <option <% if (Status.equals(String.valueOf(0))) {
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