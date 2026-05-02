<%-- 
    Document   : Subcategory
    Created on : 25 Jun 2025, 10:15:49 am
    Author     : dhart
--%>
<%@page import="java.sql.*"%>
<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
    String Data = "";
    String CatId = request.getParameter("cId");
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
    cmd = con.prepareStatement("Select * from subcategory_table Where Categoryid=?");
    cmd.setString(1, CatId);
    rs = cmd.executeQuery();
    while (rs.next()) {
        Data += "," + rs.getString("SubCategoryid") + "|" + rs.getString("SubCategory");
    }
    Data = Data.replaceFirst(",", "");
    out.print(Data.trim());
    

%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

