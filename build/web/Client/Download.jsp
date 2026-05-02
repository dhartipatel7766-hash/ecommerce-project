<%-- 
    Document   : DownloadInvoice
    Created on : 15 Sept 2025
    Author     : dhart
--%>

<%@ page import="com.itextpdf.text.*, com.itextpdf.text.pdf.*" %>
<%@ page import="com.itextpdf.text.pdf.draw.LineSeparator" %>
<%@ page import="java.sql.*" %>

<%
String billNo = request.getParameter("billNo");

// PDF Response
response.setContentType("application/pdf");
response.setHeader("Content-Disposition", "attachment; filename=Invoice_" + billNo + ".pdf");

// Document Setup
Document doc = new Document(PageSize.A4, 40, 40, 50, 50);
PdfWriter.getInstance(doc, response.getOutputStream());
doc.open();

// Font that supports Unicode
BaseFont bf = BaseFont.createFont("C:/Windows/Fonts/arialuni.ttf", BaseFont.IDENTITY_H, BaseFont.EMBEDDED);
Font titleFont = new Font(bf, 18, Font.BOLD, BaseColor.BLACK);
Font boldFont = new Font(bf, 12, Font.BOLD);
Font subFont = new Font(bf, 11, Font.NORMAL);
Font tableHeadFont = new Font(bf, 12, Font.BOLD, BaseColor.WHITE);
Font tableRowFont = new Font(bf, 11, Font.NORMAL);

// HEADER
Paragraph header = new Paragraph("VEMUS STORE ", titleFont);
header.setAlignment(Element.ALIGN_CENTER);
doc.add(header);

Paragraph invoiceTitle = new Paragraph("Invoice", titleFont);
invoiceTitle.setAlignment(Element.ALIGN_CENTER);
doc.add(invoiceTitle);

doc.add(new Paragraph("Bill No: " + billNo, subFont));
doc.add(new Paragraph("Date: " + new java.util.Date().toString(), subFont));
doc.add(new Paragraph(" "));

// Line Separator
LineSeparator ls = new LineSeparator();
doc.add(ls);
doc.add(new Paragraph(" "));

// DB Connection
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/e_shopping", "root", "admin");

// Customer Info
String sid = (String) session.getAttribute("sid");
PreparedStatement ps = con.prepareStatement("SELECT * FROM shipping_table WHERE Shippingid=?");
ps.setString(1, sid);
ResultSet rs = ps.executeQuery();

if(rs.next()){
    PdfPTable custTable = new PdfPTable(2);
    custTable.setWidthPercentage(100);
    custTable.setSpacingBefore(10f);
    custTable.setSpacingAfter(10f);

    PdfPCell left = new PdfPCell();
    left.setBorder(Rectangle.NO_BORDER);
    left.addElement(new Paragraph("Billed To:", boldFont));
    left.addElement(new Paragraph(rs.getString("Name"), subFont));
    left.addElement(new Paragraph("Mobile: +91 " + rs.getString("Mobile"), subFont));
    left.addElement(new Paragraph("Address: " + rs.getString("Address") + ", " + rs.getString("Pincode"), subFont));
    custTable.addCell(left);

    PdfPCell right = new PdfPCell();
    right.setBorder(Rectangle.NO_BORDER);
    right.addElement(new Paragraph("Invoice No: " + billNo, boldFont));
    right.addElement(new Paragraph("Date: " + new java.util.Date().toString(), subFont));
    custTable.addCell(right);

    doc.add(custTable);
    doc.add(ls);
}

// PRODUCT TABLE
PdfPTable table = new PdfPTable(new float[]{1, 4, 2, 2, 2});
table.setWidthPercentage(100);
table.setSpacingBefore(10f);

// Table Header
BaseColor headerColor = new BaseColor(138, 182, 214);
String[] headers = {"#", "Product", "Qty", "Unit Price", "Total"};
for(String h : headers){
    PdfPCell cell = new PdfPCell(new Phrase(h, tableHeadFont));
    cell.setBackgroundColor(headerColor);
    cell.setHorizontalAlignment(Element.ALIGN_CENTER);
    cell.setPadding(5);
    table.addCell(cell);
}

// Table Rows
ps = con.prepareStatement(
    "SELECT ot.Quantity, ot.Price, ot.Total, pd.ProductName " +
    "FROM orderdetail_table ot " +
    "INNER JOIN order_table od ON ot.Orderid=od.Orderid " +
    "INNER JOIN product_table pd ON ot.Productid=pd.Productid " +
    "WHERE od.BillNo=?"
);
ps.setString(1, billNo);
rs = ps.executeQuery();

int count = 1;
int subtotal = 0;
while(rs.next()){
    PdfPCell c1 = new PdfPCell(new Phrase(String.valueOf(count++), tableRowFont));
    c1.setHorizontalAlignment(Element.ALIGN_CENTER);
    table.addCell(c1);

    PdfPCell c2 = new PdfPCell(new Phrase(rs.getString("ProductName"), tableRowFont));
    c2.setPaddingLeft(5f);
    table.addCell(c2);

    PdfPCell c3 = new PdfPCell(new Phrase(rs.getString("Quantity"), tableRowFont));
    c3.setHorizontalAlignment(Element.ALIGN_CENTER);
    table.addCell(c3);

    PdfPCell c4 = new PdfPCell(new Phrase(rs.getString("Price"), tableRowFont));
    c4.setHorizontalAlignment(Element.ALIGN_RIGHT);
    c4.setPaddingRight(5f);
    table.addCell(c4);

    PdfPCell c5 = new PdfPCell(new Phrase(rs.getString("Total"), tableRowFont));
    c5.setHorizontalAlignment(Element.ALIGN_RIGHT);
    c5.setPaddingRight(5f);
    table.addCell(c5);

    subtotal += rs.getInt("Total");
}
doc.add(table);

// TOTALS
int dis = 0;
if(subtotal >= 100000) dis = subtotal*35/100;
else if(subtotal >= 40000) dis = subtotal*20/100;
else if(subtotal >= 25000) dis = subtotal*10/100;
else if(subtotal >= 500) dis = subtotal*3/100;

int shipping = (subtotal > 500) ? 0 : 100;
int taxes = 7;
int finalAmount = subtotal - dis + shipping + taxes;

PdfPTable totalTable = new PdfPTable(2);
totalTable.setWidthPercentage(40);
totalTable.setHorizontalAlignment(Element.ALIGN_RIGHT);
out.println("<br>");
String[] labels = {"Subtotal:", "Discount:", "Shipping:", "Taxes:", "Grand Total:"};
int[] values = {subtotal, dis, shipping, taxes, finalAmount};

for(int i=0;i<labels.length;i++){
    PdfPCell leftCell = new PdfPCell(new Phrase(labels[i], boldFont));
    leftCell.setBorder(i==4 ? Rectangle.TOP : Rectangle.NO_BORDER);
    totalTable.addCell(leftCell);

    PdfPCell rightCell = new PdfPCell(new Phrase(String.valueOf(values[i]), boldFont));
    rightCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
    rightCell.setBorder(i==4 ? Rectangle.TOP : Rectangle.NO_BORDER);
    totalTable.addCell(rightCell);
}

doc.add(totalTable);

// Footer
doc.add(new Paragraph(" "));
Paragraph footer = new Paragraph("Thank you for shopping with us!", subFont);
footer.setAlignment(Element.ALIGN_CENTER);
doc.add(footer);

doc.close();
con.close();
%>
