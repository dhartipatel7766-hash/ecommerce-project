/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */


 function StateFill(Stateid) {
     
            var TransferObj = { stId: Stateid };

            $.post("Ajaxjsp/City.jsp", TransferObj, function (response) {
                $("#dropStateid").empty();
                $("#dropStateid").append(`<option value="">--- SELECT STATE ---</option>`);

                var DataList = response.trim().split(",");
                for (var item of DataList) {
                    var SingleData = item.trim().split("|");
                    
                        $("#dropStateid").append(`<option value="${SingleData[0]}">${SingleData[1]}</option>`);
                    console.log(SingleData);

                }
                console.log(DataList);
            });
        }