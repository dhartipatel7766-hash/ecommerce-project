/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package ProductImage;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.*;


/**
 *
 * @author dhart
 */
@WebServlet(name = "ProductImage", urlPatterns = {"/ProductImage"})
@MultipartConfig
public class ProductImage extends HttpServlet {

    private final String UPLOAD_URL = "C:\\Users\\dhart\\OneDrive\\Documents\\NetBeansProjects\\eshopping\\web\\Image";

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


response.setContentType("text/html;charset=UTF-8");
PrintWriter out = response.getWriter();
Connection con;
PreparedStatement cmd;
ResultSet rs;

String ProductId = request.getParameter("productid");
String ImageId = request.getParameter("ProductPhotoid");

try {
Part FileUpload = request.getPart("file1");
if (request.getParameter("btnSubmit") != null) {
String productColor = request.getParameter("dropSpecificationOption");
String status = request.getParameter("dropStatus");

if (FileUpload != null && FileUpload.getSize() > 0) {

String FileName = FileUpload.getSubmittedFileName();
Path FilePath = Paths.get(UPLOAD_URL, FileName);
InputStream Filestream = FileUpload.getInputStream();
Files.copy(Filestream, FilePath);
String dbImagepath = "Image/" + FileName;
//                        response.getWriter().println("<script>alert('Your File is Successfully Uploaded!');window.location.href = 'Admin/index.jsp?Page=ProductForm.jsp';</script>");

Class.forName("com.mysql.cj.jdbc.Driver");
con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
 cmd = con.prepareStatement("INSERT INTO productphoto_table VALUES (NULL,?,?,?,?,NOW())");

cmd.setString(1, ProductId);
cmd.setString(2, dbImagepath);
cmd.setString(3, productColor);
cmd.setString(4, status);

int row = cmd.executeUpdate();
if (row > 0) {
out.print("<script>alert('Successfully Uploaded Data!');history.back();</script>");
} else {
out.print("<script>alert('Something wrong!');</script>");

}
} else {
out.print("<script>alert('File is empty!');history.back();</script>");

}

} else if (request.getParameter("btnUpdate") != null) {
//                                
String colorUpdated = "", statusUpdated = "";

if (FileUpload != null && FileUpload.getSize() > 0) {

String FileName = FileUpload.getSubmittedFileName();
Path FilePath = Paths.get(UPLOAD_URL, FileName);

//if same image exists 
if (Files.exists(FilePath)) {
out.print("<script>alert('Image already exists with this name! Please rename your file and try again.');window.history.back();</script>");
return; // Stop further code execution

}

InputStream Filestream = FileUpload.getInputStream();
Files.copy(Filestream, FilePath);
   String dbImagepath = "Image/" + FileName;

colorUpdated = request.getParameter("dropSpecificationOption");
statusUpdated = request.getParameter("dropStatus");

//                        out.print("<script>alert('Your File is Successfully Uploaded!');window.location.href = 'Admin/index.jsp?Page=ProductForm.jsp';</script>");
Class.forName("com.mysql.cj.jdbc.Driver");
con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
cmd = con.prepareStatement("UPDATE productphoto_table SET Image=?,Color=?,Status=? WHERE ProductPhotoid=?");
cmd.setString(1, ProductId);
cmd.setString(1, dbImagepath);
cmd.setString(2, colorUpdated);
cmd.setString(3, statusUpdated);
cmd.setString(4, ImageId);
int row = cmd.executeUpdate();

if (row > 0) {
out.print("<script>alert('Successfully Updated Data using file!');</script>");
} else {
out.print("<script>alert('Cannot Update Data!');</script>");

}
//                    out.print("<script>alert('File is there!');</script>");

}//file not null and  //file size
else {
colorUpdated = request.getParameter("dropSpecificationOption");
statusUpdated = request.getParameter("dropStatus");
Class.forName("com.mysql.cj.jdbc.Driver");
con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");
cmd = con.prepareStatement("select * from  productphoto_table WHERE ProductPhotoid=?");
cmd.setString(1, ImageId);
rs = cmd.executeQuery();
rs.next();
String dbImagepath = rs.getString("Image");

cmd = con.prepareStatement("UPDATE productphoto_table SET Image=?,Color=?,Status=? WHERE ProductPhotoid=?");
cmd.setString(1, dbImagepath);
cmd.setString(2, colorUpdated);
cmd.setString(3, statusUpdated);
cmd.setString(4, ImageId);
int row = cmd.executeUpdate();
if (row > 0) {
out.print("<script>alert('Successfully Updated Data using img!');</script>");
} else {
out.print("<script>alert('Cannot Update Data!');</script>");

}


}

}
//            update ends

} catch (Exception ex) {
out.println("<script>alert('Error: " + ex.getMessage() + "');</script>");

}
//     
//        response.setContentType("text/html;charset=UTF-8");
//        try (PrintWriter out = response.getWriter()) {
//            /* TODO output your page here. You may use following sample code. */
//            out.println("<!DOCTYPE html>");
//            out.println("<html>");
//            out.println("<head>");
//            out.println("<title>Servlet ProductImages</title>");
//            out.println("</head>");
//            out.println("<body>");
//            out.println("<h1>Servlet ProductImages at " + request.getContextPath() + "</h1>");
//            out.println("</body>");
//            out.println("</html>");
//        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
