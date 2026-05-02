<%-- 
    Document   : State
    Created on : 26 Aug 2025, 4:19:22 pm
    Author     : dhart
--%>
<%@page import="java.sql.*" %>

<%
    Connection con;
    PreparedStatement cmd;
    ResultSet rs;
    String Data = "";
    String stateId = request.getParameter("stId");
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
    cmd = con.prepareStatement("Select * from state_table Where Countryid=?");
    cmd.setString(1, stateId);
    rs = cmd.executeQuery();
    while (rs.next()) {
        Data += "," + rs.getString("Stateid") + "|" + rs.getString("StateName");
    }
    Data = Data.replaceFirst(",", "");
    out.print(Data.trim());
    

%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

