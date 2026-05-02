<%-- 
    Document   : ThirdcategoryForm
    Created on : 4 Jun 2025, 11:37:51 am
    Author     : dhart
--%>

<%@page import="java.sql.*"%>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;

    //INSERT VARIABLES
    String Category_id = "", SubCategory_id = "", ThirdCategory = "", status = "";

    //    EDIT vARIABLES
    String Thirdcategory_EditQS = "", Thirdcategory_edit = "", Status_edit = "", Categoryid_Edit = "", Subcategory_Edit = "";

    //updated variables
    String Thirdcategory_Updated = "", Status_updated = "", Thirdcategory_EditQS1 = "";

    if (request.getParameter("btnSave") != null) {

        Category_id = request.getParameter("Categorydropdown");
        SubCategory_id = request.getParameter("Subcategorydropdown");
        ThirdCategory = request.getParameter("Thirdcategory_txt");
        status = request.getParameter("Statusdropdown");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM thirdcategory_table WHERE ThirdCategory=?");
        cmd.setString(1, ThirdCategory);

        rs = cmd.executeQuery();

        if (rs.next()) {

            if (rs.getString("ThirdCategory").equals(ThirdCategory)) {
                out.print("<script>alert('Thirdcategory already Exists!')</script>");
            }
        } else {

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

            cmd = con.prepareStatement("INSERT into thirdcategory_table values (Null,?,?,?,?,NOW())");
            cmd.setString(1, Category_id);
            cmd.setString(2, SubCategory_id);
            cmd.setString(3, ThirdCategory);
            cmd.setString(4, status);

            int row = cmd.executeUpdate();

            if (row > 0) {
                out.print("<script>alert('Data Successfully Stored!')</script>");

            } else {
                out.print("<script>alert('Something went wrong')</script>");

            }

        }

        con.close();
    }

//**EDIT STARTS
    if (request.getParameter("Edit_thirdcategory") != null) {
        Thirdcategory_EditQS = request.getParameter("Edit_thirdcategory");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM thirdcategory_table WHERE ThirdCategoryid=?");
        cmd.setString(1, Thirdcategory_EditQS);
        rs = cmd.executeQuery();

        if (rs.next()) {
            Subcategory_Edit = rs.getString("SubCategoryid");
            Categoryid_Edit = rs.getString("Categoryid");

            Thirdcategory_edit = rs.getString("ThirdCategory");
            Status_edit = rs.getString("Status");
        }

        con.close();
    }

//**Update starts
    if (request.getParameter("btnUpdate") != null) {

        String category_Upadate = request.getParameter("Categorydropdown");
        String Subcategory_Upadate = request.getParameter("Subcategorydropdown");
        Thirdcategory_Updated = request.getParameter("Thirdcategory_txt");
        Status_updated = request.getParameter("Statusdropdown");
        Thirdcategory_EditQS1 = request.getParameter("Edit_thirdcategory");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM thirdcategory_table WHERE ThirdCategory=? AND ThirdCategoryid!=?");
        cmd.setString(1, Thirdcategory_Updated);
        cmd.setString(2, Thirdcategory_EditQS1);

        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('ThirdCategory already exists!');</script>");
        } else {

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

            cmd = con.prepareStatement("UPDATE thirdcategory_table set Categoryid=?,SubCategoryid=?, ThirdCategory=?,Status=? WHERE ThirdCategoryid=?");
            cmd.setString(1, category_Upadate);
            cmd.setString(2, Subcategory_Upadate);
            cmd.setString(3, Thirdcategory_Updated);
            cmd.setString(4, Status_updated);
            cmd.setString(5, Thirdcategory_EditQS1);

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

        <div class="container ">


            <div class="d-flex mb-3 justify-content-between">
                <h2>Third category</h2>
<!--                <button type="submit" class="btn btn-primary"><a href="index.jsp?page=ThirdcategoryList.jsp" style="color:#fff;">Back</a></button>-->
  <a href="index.jsp?Page=ThirdcategoryList" class="btn btn-primary"><i class="fa fa-angle-left"></i>&nbsp;Back</a>
            </div>


            <form method="post" class=" py-5 shadow px-4  mb-5 bg-body rounded">



                <!--category dropdown-->
                <div class="mb-3">
                    <label class="form-label mb-2">Category</label>
                    <select name="Categorydropdown" id="Categorydropdown" onchange="dropCategoryChangeEvent()" class="form-control">
                        <option value="--SELECT--CATEGORY--">--SELECT--CATEGORY--</option> 

                        <%                            Class.forName("com.mysql.cj.jdbc.Driver");
                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                            cmd = con.prepareStatement("SELECT * FROM category_table");
                            rs = cmd.executeQuery();

                            while (rs.next()) {
                        %>

                        <option value="<%=rs.getString("Categoryid")%>" 
                                <%
                                    if (Categoryid_Edit.equals(rs.getString("Categoryid"))) {
                                        out.print("selected");
                                    }
                                %>>
                            <%=rs.getString("Category")%>
                        </option>                   
                        <%
                            }
                            con.close();
                        %>

                    </select>                   

                </div>


                <!--Subcategory dropdown-->

                <div class="mb-3">
                    <label class="form-label mb-2">Subcategory</label>
                  
                    <select name="Subcategorydropdown" id="Subcategorydropdown" class="form-control" value="Subcategoryid_Edit">
                        <option value="--SELECT--SUBCATEGORY--">--SELECT--SUBCATEGORY--</option> 
                        <%
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                            cmd = con.prepareStatement("SELECT * FROM subcategory_table");
                            rs = cmd.executeQuery();

                            while (rs.next()) {
                        %>

                        <option value="<%=rs.getString("SubCategoryid")%>"<%
                            if (Subcategory_Edit.equals(rs.getString("SubCategoryid"))) {
                                out.print("selected");
                            }
                                %>

                                ><%=rs.getString("SubCategory")%></option>                   

                        <%
                            }
                        %>
  
                    </select>                   

                </div>

                <!--Thirdcategory-->

                <div class="mb-3">
                    <label class="form-label mb-2">Thirdcategory</label>
                    <input type="text" class="form-control" name="Thirdcategory_txt" value="<%=Thirdcategory_edit%>">

                </div>

                <div class="mb-3">
                    <label class="form-label mb-2">Status</label>

                    <select name="Statusdropdown" class="form-control">
                        <option value="--SELECT--STATUS--">--SELECT--STATUS--</option> 
                        <option value="Active"<%
                            if (Status_edit.equals("Active")) {
                                out.print("selected");
                            }%>>Active</option>  
                        <option value="Deactive"<%
                            if (Status_edit.equals("Deactive")) {
                                out.print("selected");
                            }%>>Deactive</option> 
                    </select>
                </div>

                <div class="mb-3 text-center">


                    <%

                        if (request.getParameter("Edit_thirdcategory") != null) {


                    %>
                    <button type="submit" class="btn btn-primary" name="btnUpdate">Update</button>
                    <%                    } else {
                    %>

                    <button type="submit" class="btn btn-success" name="btnSave">Save</button>

                    <%
                        }
                    %>

                    <a href="index.jsp?page=ThirdcategoryList.jsp" onclick="return confirm('Are You sure you want to cancel?');" class="btn btn-danger">Cancel</a>


                </div>


            </form>
        </div>
                    <script src="AjaxCall/Jquery.js"></script>
                    <script src="AjaxCall/Subcat.js"></script>

        <script>
                            function dropCategoryChangeEvent()
                            {
                                var CategoryId = Categorydropdown.value;
                                SubcategoryFill(CategoryId);
                            }
        </script>
    </body>   
</html>
