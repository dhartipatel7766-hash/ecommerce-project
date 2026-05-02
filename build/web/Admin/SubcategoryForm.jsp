<%-- 
    Document   : SubcategoryForm
    Created on : 4 Jun 2025, 11:19:53 am
    Author     : dhart
--%>

<%@page import="java.sql.*" %>
<%
    String Status = "", Category = "", SubCategory = "", EditId = "", Category_edit = "";
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;

    if (request.getParameter("btnSubmit") != null) {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Select * from subcategory_table Where SubCategory=?");
        cmd.setString(1, request.getParameter("txtSubCategory"));
        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('This SubCategory Is Already Exist')</script>");
        } else {
            cmd = con.prepareStatement("Insert into subcategory_table values(NULL,?, ?,?, NOW())");
            cmd.setString(1, request.getParameter("dropCategory"));
            cmd.setString(2, request.getParameter("txtSubCategory"));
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
        cmd = con.prepareStatement("SELECT * FROM subcategory_table WHERE SubCategoryid = ?");
        cmd.setString(1, Edit);
        rs = cmd.executeQuery();

        if (rs.next()) {

            Category_edit = rs.getString("Categoryid");
            SubCategory = rs.getString("SubCategory");
            Status = rs.getString("Status");

        }
//            rs.close();
        cmd.close();
        con.close();
    }
    if (request.getParameter("btnUpdate") != null) {

        String Category_update = request.getParameter("dropCategory");
        String Edit = request.getParameter("Edit");
        SubCategory = request.getParameter("txtSubCategory");
        Status = request.getParameter("dropStatus");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM subcategory_table WHERE SubCategory=? AND SubCategoryid!=?");
        cmd.setString(1, SubCategory);
        cmd.setString(2, Edit);

        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('SubCategory already exists!');</script>");
        } else {

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

            cmd = con.prepareStatement("Update subcategory_table set Categoryid=?, SubCategory=?, Status=? Where SubCategoryid=?");
            cmd.setString(1, Category_update);
            cmd.setString(2, SubCategory);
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
                        <h2 class="m-b-10">SubCategory</h2>
                    </div>
                    <a href="index.jsp?Page=SubcategoryList" class="btn btn-primary"><i class="fa fa-angle-left"></i>&nbsp;Back</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>SubCategory Form</h5>
                        </div>
                        <div class="card-body">

                            <div class="mb-3">
                                <label for="dropStatus" class="form-label">Category</label>
                                <select name="dropCategory" class="form-select mb-3" aria-label="Default select example">
                                    <option value="">--select category---</option>
                                    <%                                        Class.forName(
                                                "com.mysql.cj.jdbc.Driver");
                                        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                        cmd = con.prepareStatement("SELECT * FROM category_table");
                                        rs = cmd.executeQuery();

                                        while (rs.next()) {
                                    %>
                                    <option value="<%=rs.getString("Categoryid")%>"

                                            <%if (Category_edit.equals(rs.getString("Categoryid"))) {
                                                    out.print("selected");
                                                }%>
                                            ><%=rs.getString("Category")%></option>
                                    <%                             }

                                        con.close();
                                    %>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="txtSubCategory" class="form-label"> Sub Category</label>
                                <input type="text" required="" class="form-control" id="txtSubCategory" name="txtSubCategory" value="<%=SubCategory%>">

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
