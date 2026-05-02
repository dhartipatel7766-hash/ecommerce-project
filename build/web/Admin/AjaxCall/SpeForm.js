/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */

function SpecificationopnFill(specificationopnId) {

    var TransferSpecType = {
        sopnId: specificationopnId
    };
    $.post("Ajaxjsp/SpeForm.jsp", TransferSpecType, function (response) {

//        console.log(response);

        var parts = response.trim().split("@@Type@@");
// console.log(parts);
        var optionparts = parts[0];
        var spectype = parts[1];

        if (spectype !== 'Options') {

            $("#idspecificationtext").show();
            $("#dropSpecificationOption").hide();
        } else {
            $("#idspecificationtext").hide();
            $("#dropSpecificationOption").show();
            $("#dropSpecificationOption").empty();
            $("#dropSpecificationOption").append(`<option value="">--SELECT-SPECIFICATION-OPTION--</option>`);


            var datalist = optionparts.trim().split(",");
            for (var items of datalist) {
                var Singlespo = items.trim().split("|");
                $("#dropSpecificationOption").append(`<option value="${Singlespo[0]}">${Singlespo[1]}</option>`);

            }

        }
//console.log(spectype);
        console.log(optionparts);

//        console.log(optionparts+"-"+spectype);




        });
}