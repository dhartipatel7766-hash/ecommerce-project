/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */


 function ThirdCategoryFill(SubCategoryid) {
     
            var TransferObj = { sId: SubCategoryid };

            $.post("Ajaxjsp/Thirdcategory.jsp", TransferObj, function (response) {
                $("#thirdcategorydropdown").empty();
                $("#thirdcategorydropdown").append(`<option value="">--- Select ThirdCategory ---</option>`);

                var DataList = response.trim().split(",");
                for (var item of DataList) {
                    var SingleData = item.trim().split("|");
                    
                        $("#thirdcategorydropdown").append(`<option value="${SingleData[0]}">${SingleData[1]}</option>`);
                    console.log(SingleData);

                }
                console.log(DataList);
            });
        }