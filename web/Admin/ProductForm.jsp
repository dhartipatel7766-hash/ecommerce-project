<%-- 
    Document   : ProductForm
    Created on : 4 Jun 2025, 12:19:50 pm
    Author     : dhart
--%>
<%@page import="java.sql.*"%>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;

    //INSERT VARIABLES
    String Category = "", ProductName = "", Product_price = "", Product_Descr = "", SubCategory = "", Brand_name = "", Thirdcategory = "", status = "";
    //    EDIT vARIABLES
    String product_EditQS = "", BrandName_Edit = "", ProductName_Edit = "", Product_price_Edit = "", product_edit = "", Status_edit = "", Category_Edit = "", Subcategory_Edit = "", Thirdcategory_Edit = "", Product_Descr_Edit = "";

    //updated variables
    String Category_updated = "", Thirdcategory_Updated = "", Subcategory_updated = "", Thirdcategory_updated = "", BrandName_updated = "", ProductName_updated = "", Product_price_updated = "", Product_Descr_updated = "", Status_updated = "", product_EditQS1 = "";
 String DeleteSp = "";
    if (request.getParameter("btnSave") != null) {

        Category = request.getParameter("Categorydropdown");
        SubCategory = request.getParameter("Subcategorydropdown");
        Thirdcategory = request.getParameter("thirdcategorydropdown");
        Brand_name = request.getParameter("Branddropdown");
        ProductName = request.getParameter("ProductName_txt");
        Product_price = request.getParameter("ProductPrice_txt");
        Product_Descr = request.getParameter("Product_Description_txt");
        status = request.getParameter("Statusdropdown");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM product_table WHERE ProductName=?");
        cmd.setString(1, ProductName);

        rs = cmd.executeQuery();

        if (rs.next()) {

            if (rs.getString("productname").equals(ProductName)) {
                out.print("<script>alert('ProductName already Exists!')</script>");
            }
        } else {

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

            cmd = con.prepareStatement("INSERT into product_table values (Null,?,?,?,?,?,?,?,?,NOW())");
            cmd.setString(1, Category);
            cmd.setString(2, SubCategory);
            cmd.setString(3, Thirdcategory);
            cmd.setString(4, Brand_name);
            cmd.setString(5, ProductName);
            cmd.setString(6, Product_price);
            cmd.setString(7, Product_Descr);
            cmd.setString(8, status);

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
    if (request.getParameter("Edit_product") != null) {

        product_EditQS = request.getParameter("Edit_product");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("SELECT * FROM product_table WHERE Productid=?");
        cmd.setString(1, product_EditQS);

        rs = cmd.executeQuery();

        while (rs.next()) {

            Category_Edit = rs.getString("Categoryid");
            Subcategory_Edit = rs.getString("SubCategoryid");
            Thirdcategory_Edit = rs.getString("ThirdCategoryid");
            BrandName_Edit = rs.getString("Brandid");
            ProductName_Edit = rs.getString("ProductName");
            Product_price_Edit = rs.getString("ProductPrice");
            Product_Descr_Edit = rs.getString("Description");
            Status_edit = rs.getString("Status");

        }

        con.close();
    }
//
//**UPDATE STARTS
    if (request.getParameter("btnUpdate") != null) {

        Category_updated = request.getParameter("Categorydropdown");
        Subcategory_updated = request.getParameter("Subcategorydropdown");
        Thirdcategory_updated = request.getParameter("thirdcategorydropdown");
        BrandName_updated = request.getParameter("Branddropdown");
        ProductName_updated = request.getParameter("ProductName_txt");
        Product_price_updated = request.getParameter("ProductPrice_txt");
        Product_Descr_updated = request.getParameter("Product_Description_txt");
        Status_updated = request.getParameter("Statusdropdown");
        product_EditQS1 = request.getParameter("Edit_product");

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        cmd = con.prepareStatement("UPDATE product_table set Categoryid=?,SubCategoryid=?,ThirdCategoryid=?,Brandid=?,ProductName=?,ProductPrice=?,Description=?,Status=? WHERE Productid=?");
        cmd.setString(1, Category_updated);
        cmd.setString(2, Subcategory_updated);
        cmd.setString(3, Thirdcategory_updated);
        cmd.setString(4, BrandName_updated);
        cmd.setString(5, ProductName_updated);
        cmd.setString(6, Product_price_updated);
        cmd.setString(7, Product_Descr_updated);
        cmd.setString(8, Status_updated);
        cmd.setString(9, product_EditQS1);

        int row = cmd.executeUpdate();
        if (row > 0) {
            out.print("<script>alert('Successfully Updated Data!')</script>");
        } else {
            out.print("<script>alert('Something went wrong in updation!')</script>");
        }
    }

//Specificatopn Option Delete
    
    if (request.getParameter("Delete_Specification") != null) {
        DeleteSp = request.getParameter("Delete_Specification");

        Class.forName("com.mysql.cj.jdbc.Driver");
              con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("DELETE FROM productspecification_table WHERE ProductSpecificationid=?");

        cmd.setString(1, DeleteSp);

        int row = cmd.executeUpdate();

        if (row > 0) {
            out.print("<script>alert('Successfully Deleted Data!');</script>");
        } else {
            out.print("<script>alert('Something went wrong!');</script>");

        }
        con.close();

    }


    if (request.getParameter("Delete_ProductImage") != null) {

        String ImageId = request.getParameter("Delete_ProductImage");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
       
        cmd = con.prepareStatement("DELETE FROM productphoto_table WHERE ProductPhotoid=?");
        cmd.setString(1, ImageId);

        int row = cmd.executeUpdate();

        if (row > 0) {
            out.print("<script>alert('Successfully Deleted Data!');</script>");

        } else {
            out.print("<script>alert('Something went wrong!');</script>");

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

        <div class="container">


            <div class="d-flex mb-3 justify-content-between">
                <h2>Product Form</h2>
                <!--                <button type="submit" class="btn btn-primary"><a href="index.jsp?Page=ProductList.jsp" style="color:#fff;">Back</a></button>-->
                <a href="index.jsp?Page=ProductList" class="btn btn-primary"><i class="fa fa-angle-left"></i>&nbsp;Back</a>
            </div>


            <form method="post" class=" py-5 shadow px-4  mb-5 bg-body rounded">



                <!--category dropdown-->
                <div class="mb-3">
                    <label class="form-label mb-2">Category</label>
                    <select name="Categorydropdown" id="Categorydropdown" onchange="dropCategoryChangeEvent()" class="form-control">
                        <option value="--SELECT--Category--">--SELECT--CATEGORY--</option> 
                        <%                             Class.forName("com.mysql.cj.jdbc.Driver");
                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                            cmd = con.prepareStatement("SELECT * FROM category_table");
                            rs = cmd.executeQuery();

                            while (rs.next()) {
                        %>


                        <option value="<%=rs.getString("Categoryid")%>"<%
                            if (Category_Edit.equals(rs.getString("Categoryid"))) {
                                out.print("selected");
                            }
                                %>>

                            <%=rs.getString("Category")%></option>                   

                        <%
                            }
                            con.close();
                        %>
                    </select>                   

                </div>


                <!--Subcategory dropdown-->

                <div class="mb-3">
                    <label class="form-label mb-2">Subcategory</label>
                    <select name="Subcategorydropdown" id="Subcategorydropdown" onchange="dropSubCategoryChangeEvent()" class="form-control">
                        <option value="--SELECT--Category--">--SELECT--SUBCATEGORY--</option> 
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
                    <select name="thirdcategorydropdown" id="thirdcategorydropdown"  class="form-control">
                        <option value="--SELECT--Category--">--SELECT--THIRDCATEGORY--</option> 
                        <%
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                            cmd = con.prepareStatement("SELECT * FROM thirdcategory_table");
                            rs = cmd.executeQuery();

                            while (rs.next()) {
                        %>

                        <option value="<%=rs.getString("ThirdCategoryid")%>"
                                <%
                                    if (Thirdcategory_Edit.equals(rs.getString("ThirdCategoryid"))) {
                                        out.print("selected");
                                    }
                                %>><%=rs.getString("ThirdCategory")%>   </option>                   

                        <%
                            }
                        %>


                    </select>                   

                </div>
                <!--Brand-->
                <div class="mb-3">
                    <label class="form-label mb-2">Brand Name</label>
                    <select name="Branddropdown" class="form-control">
                        <option value="--SELECT--Category--">--SELECT--BRAND--</option> 
                        <%
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                            cmd = con.prepareStatement("SELECT * FROM brand_table");
                            rs = cmd.executeQuery();

                            while (rs.next()) {
                        %>
                        <option value="<%=rs.getString("Brandid")%>"<%
                            if (BrandName_Edit.equals(rs.getString("Brandid"))) {
                                out.print("selected");
                            }
                                %>><%=rs.getString("Brand")%></option>                   

                        <%
                            }
                        %>


                    </select>                   

                </div>

                <div class="mb-3">
                    <label class="form-label mb-2">Product Name</label>
                    <input type="text" class="form-control" name="ProductName_txt" value="<%=ProductName_Edit%>">

                </div>

                <div class="mb-3">
                    <label class="form-label mb-2">Product Price</label>
                    <input type="text" class="form-control" name="ProductPrice_txt" value="<%=Product_price_Edit%>">

                </div>

                <div class="mb-3">
                    <label class="form-label mb-2">Product Description</label>
                    <input type="text" class="form-control" name="Product_Description_txt" value="<%=Product_Descr_Edit%>">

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
                        if (request.getParameter("Edit_product") != null) {
                    %>
                    <button type="submit" class="btn btn-primary" name="btnUpdate">Update</button>
                    <%
                    } else {
                    %>

                    <button type="submit" class="btn btn-success" name="btnSave">Save</button>

                    <%
                        }
                    %>

                    <a href="index.jsp?page=ProductList.jsp" onclick="return confirm('Are You sure you want to cancel?');" class="btn btn-danger">Cancel</a>


                </div>


            </form>


            <%
                if (request.getParameter("Edit_product") != null) {
                    product_EditQS = request.getParameter("Edit_product");
            %>



            <form method="post">
                <!-- [ breadcrumb ] start -->
                <div class="page-header">
                    <div class="page-block d-flex justify-content-between">
                        <div class="page-header-title">
                            <h2 class="m-b-10">Specification form</h2>
                        </div>
                        <button type="button" onclick="window.open('SpecificationsAddFrom.jsp?Edit_product=<%=product_EditQS%>', 'SpecificationsAddForm', 'width=1000,height=600,left=330,top=100');" class="btn btn-info">
                            <i class="fa fa-plus"></i>Add Specification
                        </button>
                    </div>
                </div>
                <!-- [ breadcrumb ] end -->

                <!-- [ Main Content ] start -->
                <div class="row">
                    <!-- [ sample-page ] start -->
                    <div class="col-sm-12">
                        <div class="card">
                            <div class="card-header">
                                <h5>Specification List</h5>
                            </div>
                            <div class="card-body table-reponsive">
                                <table class="table table-bordered" >
                                    <thead>
                                        <tr>
                                            <th scope="col">Id</th>
                                            <th scope="col">Specification Type</th>
                                            <th scope="col">Specification Option</th>

                                            <th scope="col">Status</th>
                                            <th scope="col">Edit</th>
                                            <th scope="col">Delete</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                            cmd = con.prepareStatement("select prodspeci.*, specioption.Value, speci.SpecificationName from productspecification_table as prodspeci left outer join speoption_table as specioption on specioption.SpecificationOptionid = prodspeci.SpecificationOption left outer join specification_table as speci on speci.Specificationid = prodspeci.SpecificationType where productid = ?");
                                            cmd.setString(1, product_EditQS);
                                            rs = cmd.executeQuery();

                                            while (rs.next()) {
                                                String specText = rs.getString("specificationText");
                                        %>
                                        <tr>
                                            <th><%=rs.getString("ProductSpecificationid")%></th>
                                            <td><%=rs.getString("SpecificationName")%></td>
                                            <%
                                                if (specText == null) {

                                            %>

                                            <td><%=rs.getString("Value")%></td>


                                            <%
                                            } else {
                                            %>


                                            <td><%=rs.getString("Specificationtext")%></td>

                                            <%
                                                }
                                            %>

                                            <td><%if (rs.getInt("Status") == 1) {%>
                                                Active
                                                <% } else {%>
                                                Deactive
                                                <% }%></td>
                                            <td><a class="btn btn-primary" onclick="window.open('SpecificationsAddFrom.jsp?Edit=<%=rs.getString("ProductSpecificationid")%>', 'SpecificationsAddForm', 'width=1000,height=600,left=330,top=100');" class="btn btn-info">Edit</a></td>

                                  
                                            <td><a href="index.jsp?Page=ProductForm&Edit_product=<%=product_EditQS%>&Delete_Specification=<%=rs.getString("ProductSpecificationid")%>"  class="btn btn-danger" style="color:#fff" >Delete</a></td>     
                                        </tr>
                                        <%
                                            }
                                            con.close();
                                        %>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    <!-- [ sample-page ] end -->
                </div>
                <!-- [ Main Content ] end -->
            </form>
            <%
                }
            %>

            <%
                if (request.getParameter("Edit_product") != null) {
                    product_EditQS = request.getParameter("Edit_product");
            %>



            <form method="post">
                <!-- [ breadcrumb ] start -->
                <div class="page-header">
                    <div class="page-block d-flex justify-content-between">
                        <div class="page-header-title">
                            <h2 class="m-b-10">Product Image</h2>
                        </div>
                        <button type="button" onclick="window.open('../SpecificationsAddPhoto.jsp?Edit_product=<%=product_EditQS%>', 'SpecificationsAddPhoto', 'width=1000,height=600,left=330,top=100');" class="btn btn-info">
                            <i class="fa fa-plus"></i>Add Image
                        </button>
                    </div>
                </div>
                <!-- [ breadcrumb ] end -->

                <!-- [ Main Content ] start -->
                <div class="row">
                    <!-- [ sample-page ] start -->
                    <div class="col-sm-12">
                        <div class="card">
                            <div class="card-header">
                                <h5>Specification List</h5>
                            </div>
                            <div class="card-body table-reponsive">
                                <table class="table table-bordered" >
                                    <thead>
                                        <tr>
                                            <th scope="col">Id</th>
                                            <th scope="col">Product Id</th>
                                            <th scope="col">Image</th>
                                            <th scope="col">Colour</th>
                                            <th scope="col">Status</th>
                                            <th scope="col">Edit</th>
                                            <th scope="col">Delete</th> 
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
                                            cmd = con.prepareStatement("select pt.ProductName,spo.Value,ppt.* from productphoto_table as ppt inner join product_table as pt on pt.Productid=ppt.Productid inner join speoption_table as spo on spo.SpecificationOptionid=ppt.Color where ppt.Productid=?");
                                            cmd.setString(1, product_EditQS);
                                            rs = cmd.executeQuery();

                                            while (rs.next()) {
                                                String Image_EditQS = rs.getString("ProductPhotoid");
                                        %>
                                        <tr>
                                            <th><%=rs.getString("ProductPhotoid")%></th>
                                            <td><%=rs.getString("ProductName")%></td>

                                            <td><img src="../<%=rs.getString("Image")%>" width="100" height="100" alt="alt" /></td>
                                            <td><%=rs.getString("Value")%></td>

                                            <td><%if (rs.getInt("Status") == 1) {%>
                                                Active
                                                <% } else {%>
                                                Deactive
                                                <% }%></td>

                                            <td><a class="btn btn-primary" onClick="window.open('../SpecificationsAddPhoto.jsp?Edit=<%=rs.getString("ProductPhotoid")%>', 'SpecificationsAddPhoto', 'width=1000,height=600,left=200,top=100');">Edit</a></td>

                                            <td><a href="index.jsp?Page=ProductForm&Edit_product=<%=product_EditQS%>&Delete_ProductImage=<%=Image_EditQS%>"  class="btn btn-danger" style="color:#fff" >Delete</a></td>     
                                            
  </tr>


                                            <%
                                                }
                                                con.close();
                                            %>
                                    </tbody>

                                </table>
                            </div>
                        </div>
                    </div>
                    <!-- [ sample-page ] end -->
                </div>
                <!-- [ Main Content ] end -->
            </form>
            <%
                }
            %>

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


        <script src="AjaxCall/Thirdcategory.js"></script>
        <script>
                                                function dropSubCategoryChangeEvent() {
                                                    var SubCategoryId = Subcategorydropdown.value;
                                                    ThirdCategoryFill(SubCategoryId);
                                                }
        </script>

    </body>   
</html>
