/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */


function AreaFill(AreaId) {

    var TransferObj = {
        aId: AreaId
    };
    $.post("Ajaxjsp/Area.jsp", TransferObj, function (response) {
        $("#dropCityid").empty();
        $("#dropCityid").append(`<option value="">--- SELECT CITY ---</option>`);
        console.log(response);
        var Datalist = response.trim().split(",");
        for (var item of Datalist) {
            var SingleData = item.trim().split("|");
            $("#dropCityid").append(`<option value="${SingleData[0]}">${SingleData[1]}</option>`);
        }
    });
}