/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */



function SubcategoryFill(CategoryId) {

    var TransferObj = {
        cId: CategoryId
    };
    $.post("Ajaxjsp/Subcategory.jsp", TransferObj, function (response) {
        $("#Subcategorydropdown").empty();
        $("#Subcategorydropdown").append(`<option value="">--- Select SubCategory ---</option>`);
        console.log(response);
        var Datalist = response.trim().split(",");
        for (var item of Datalist) {
            var SingleData = item.trim().split("|");
            $("#Subcategorydropdown").append(`<option value="${SingleData[0]}">${SingleData[1]}</option>`);
        }
    });
}