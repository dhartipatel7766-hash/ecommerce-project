<%-- 
    Document   : CountryForm
    Created on : 4 Jun 2025, 12:53:38 pm
    Author     : dhart
--%>
<%@page import="java.sql.*" %>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
    String Country = "", Status = "";
    if (request.getParameter("btnSubmit") != null) {
        Country = request.getParameter("txtCountry");
        Status = request.getParameter("dropStatus");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Select * from country_table Where Country=?");
        cmd.setString(1, request.getParameter("txtCountry"));
        rs = cmd.executeQuery();
        if (rs.next()) {
            out.print("<script>alert('This Country Is Already Exist')</script>");
        } else {
            cmd = con.prepareStatement("Insert into country_table values(NULL,?, ?, NOW())");
            cmd.setString(1, request.getParameter("txtCountry"));
            cmd.setString(2, request.getParameter("dropStatus"));

            cmd.executeUpdate();
            out.print("<script>alert('Your Data is Successfully Stored in Database.')</script>");
        }
        con.close();
    }
    
if (request.getParameter("Edit") != null) {
        String Edit = request.getParameter("Edit");
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
        cmd = con.prepareStatement("Select * from country_table Where Countryid=?");
        cmd.setString(1, Edit);
        rs = cmd.executeQuery();

        if (rs.next()) {
            Country = rs.getString("Country");
            Status = rs.getString("Status");   
            
        }
        con.close();
    }
    
    
if(request.getParameter("btnUpdate")!=null){

          String Edit = request.getParameter("Edit");
        Country = request.getParameter("txtCountry");
        Status = request.getParameter("dropStatus");
        
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

        
        cmd=con.prepareStatement("SELECT * FROM country_table WHERE Country=? AND Countryid!=?");
        cmd.setString(1,Country);
        cmd.setString(2,Edit);
        
        rs=cmd.executeQuery();
        if(rs.next()){
        out.print("<script>alert('Country already exists!');</script>");
    }else{
    
    Class.forName("com.mysql.cj.jdbc.Driver");
 con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

    
    cmd = con.prepareStatement("Update country_table set Country=?,Status=? Where Countryid=?");
        cmd.setString(1, Country);
        cmd.setString(2, Status);
        cmd.setString(3, Edit);
    
    int row=cmd.executeUpdate();
    
    if(row>0){
    out.print("<script>alert('Successfully Updated Data!');</script>");
    }else{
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
                        <h2 class="m-b-10">Country</h2>
                    </div>
                    <a href="index.jsp?Page=CountryList" class="btn btn-primary"><i class="fa fa-angle-left"></i>&nbsp;Back</a>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-header">
                            <h5>Country Form</h5>
                        </div>
                        <div class="card-body">

                            <div class="mb-3">
                                <label for="txtCountry" class="form-label">Country</label>
                                <input type="text" required="" class="form-control" id="txtCountry" name="txtCountry" value="<%=Country%>">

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
