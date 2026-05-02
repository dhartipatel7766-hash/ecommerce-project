<%-- 
    Document   : SpeForm
    Created on : 2 Jul 2025, 12:19:34 pm
    Author     : dhart
--%>
<%@page import="java.sql.*"%>
<%
   Connection con;
    PreparedStatement cmd;
    ResultSet rs;
    String Data = "",Dataspectype="";
    
  String specificationOpnId = request.getParameter("sopnId");
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
    cmd = con.prepareStatement("select  spt.SpecificationType,spo.* from speoption_table as spo inner join specification_table as spt on spt.Specificationid=spo.Specificationid where spt.Specificationid =?");
    cmd.setString(1, specificationOpnId);
     rs = cmd.executeQuery();

    while (rs.next()) {
        Data +=","+ rs.getString("SpecificationOptionid") + "|" + rs.getString("Value") ;
        Dataspectype=rs.getString("SpecificationType");
    }

   
     Data = Data.replaceFirst(",", "");
      Data+="@@Type@@"+Dataspectype;
    out.print(Data.trim());
    
    

%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

