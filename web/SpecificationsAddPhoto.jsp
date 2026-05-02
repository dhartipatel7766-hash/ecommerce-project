<%-- 
    Document   : SpecificationsAddPhoto
    Created on : 24 Jun 2025, 2:58:24 pm
    Author     : dhart
--%>
<%@page import="java.sql.*"%>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
    String Specificationopn_edit = "", Image = "", Color_edit = "", Status = "", Productid_edit = "", ProductId = "";//
    ProductId = request.getParameter("Edit_product");
     
    String ImageId = request.getParameter("Edit");
//    if (request.getParameter("btnSubmit") != null) {
//
//       
//        img = request.getParameter("file1");
//        color = request.getParameter("dropSpecificationOption");
//        Status = request.getParameter("dropStatus");
//       
//        Class.forName("com.mysql.cj.jdbc.Driver");
//        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
//        cmd = con.prepareStatement("INSERT into productphoto_table values (Null,?,?,?,NOW())");
//        
//        cmd.setString(1, ProductId);
//        cmd.setString(2, img);
//        cmd.setString(3, color);
//        cmd.setString(4, Status);
//        int row = cmd.executeUpdate();
//
//        if (row > 0) {
//            out.print("<script>alert('Data Successfully Stored!')</script>");
//
//        } else {
//            out.print("<script>alert('Something went wrong')</script>");
//
//        }
//        con.close();
//        
//    }

    if (request.getParameter("Edit") != null) {

        String Edit = request.getParameter("Edit");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM productphoto_table WHERE ProductPhotoid=?");
        cmd.setString(1, Edit);

        rs = cmd.executeQuery();

        while (rs.next()) {

            Image = rs.getString("Image");
            Color_edit = rs.getString("Color");
            Status = rs.getString("Status");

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
        <link rel="stylesheet" href="Admin/assets/css/bootstrap.min.css" />

    </head>
    <body>
    <body class="container">
        <form method="post" action="ProductImage" enctype="multipart/form-data" >
            <div class="d-flex align-items-left align-items-md-center flex-column flex-md-row pt-2 pb-4">
                <div>
                    <h3 class="fw-bold mb-3">Specifications Add Image</h3>

                </div>

            </div>
            <div class="card">
                <div class="card-header">Specifications Add Image</div>
                <div class="card-body">
                    <!-- Specification Type Dropdown -->

                    <div class="row">
                        <div class="col-sm-8">
                            <div class="mb-3">
                                <label for="exampleInputEmail1" class="form-label">Icon</label>
                                <input type="file" class="form-control" name="file1">
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <img src="<%=Image%>" height="200" width="200">
                        </div>
                        <input type="hidden" name="productid" value="<%=ProductId%>"> 
                        <input type="hidden" name="ProductPhotoid" value="<%=ImageId%>">  
                        <input type="hidden" name="Imagepath" value="<%=Image%>"
                    </div>

                    <div class="mb-3">

                        <label for="dropSpecificationOption" class="form-label">Color</label>
                        <select  id="dropSpecificationOption" name="dropSpecificationOption" class="form-select mb-3">
                            <option value="0">--- Select Specification color---</option>  
                            <%
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                cmd = con.prepareStatement("SELECT * FROM speoption_table");
                                rs = cmd.executeQuery();

                                while (rs.next()) {
                            %>
                            <option value="<%=rs.getString("SpecificationOptionid")%>"

                                    <%if (Color_edit.equals(rs.getString("SpecificationOptionid"))) {
                                            out.print("selected");
                                        }%>
                                    ><%=rs.getString("Value")%></option>
                            <%                             }

                                con.close();
                            %>

                            %>
                        </select>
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
                        </select>
                    </div>
                </div>
                <div class="card-footer text-body-secondary text-center">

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
        </form>

    </body>
</body>
</html>
