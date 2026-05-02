<%-- 
    Document   : CityFill
    Created on : 28 Aug 2025, 9:53:28 am
    Author     : dhart
--%>
<%@page import="java.sql.*" %>

<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
    String Data = "";
    String stateId = request.getParameter("CtId");
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
    cmd = con.prepareStatement("Select * from city_table Where Stateid=?");
    cmd.setString(1, stateId);
    rs = cmd.executeQuery();
    while (rs.next()) {
        Data += "," + rs.getString("Cityid") + "|" + rs.getString("CityName");
    }
    Data = Data.replaceFirst(",", "");
    out.print(Data.trim());
    

%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

