<%-- 
    Document   : Thirdcategory
    Created on : 30 Jun 2025, 12:05:21 pm
    Author     : dhart
--%>
<%@page import="java.sql.*"%>
<%
   Connection con;
    PreparedStatement cmd;
    ResultSet rs;
    String Data = "";
    
  String subCategoryId = request.getParameter("sId");
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
    cmd = con.prepareStatement("SELECT * FROM thirdcategory_table WHERE SubCategoryid = ?");
    cmd.setString(1, subCategoryId);
     rs = cmd.executeQuery();

    while (rs.next()) {
        Data +=","+ rs.getString("ThirdCategoryid") + "|" + rs.getString("ThirdCategory") ;
    }

   
     Data = Data.replaceFirst(",", "");
    out.print(Data.trim());
    
    

%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

