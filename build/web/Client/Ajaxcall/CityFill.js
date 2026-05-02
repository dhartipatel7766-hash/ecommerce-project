/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */


 function CityFill(Cityid) {
     
            var TransferObj = { CtId: Cityid };

            $.post("Ajaxjsp/CityFill.jsp", TransferObj, function (response) {
                $("#dropCityid").empty();
                $("#dropCityid").append(`<option value="">SELECT CITY</option>`);

                var DataList = response.trim().split(",");
                for (var item of DataList) {
                    var SingleData = item.trim().split("|");
                    
                        $("#dropCityid").append(`<option value="${SingleData[0]}">${SingleData[1]}</option>`);
                    console.log(SingleData);

                }
                console.log(DataList);
            });
        }