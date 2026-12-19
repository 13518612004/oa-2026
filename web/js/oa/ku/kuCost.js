$(function () {

  $.ajax({
    type: "post",
    url: "queryKuCost",
    contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
    // data: JSON.stringify(d),
    dataType: "json",
    success: function (data) {
      if (data.length > 0) {
        var tr;
        var total = 0;
        for (var i = 0; i < data.length; i++) {
          var listData = data[i].data;
          var len = listData.length;
          var cls = ((i % 2 != 0) ? "even" : "");
          total += data[i].typeTotal;
          var index;
          for (index in listData) {
            if (index == 0) {
              tr += "<tr class='"+cls+"'><td align='center' rowspan='" + len + "'>" + (parseInt(i) + 1) + "</td>"
                  + "<td align='center' rowspan='" + len + "'>" + data[i].title + "</td>"
                  + "<td align='left'>" + listData[index].title + "</td>"
                  + "<td align='right'>" + formatMoney(listData[index].cost) + "</td>"
                  + "<td align='right' rowspan='" + len + "'>" + formatMoney(data[i].typeTotal) + "</td>"
                  + "</tr>";
            }
            else {
              tr += "<tr class='"+cls+"'>"
                  + "<td align='left'>" + listData[index].title + "</td>"
                  + "<td align='right'>" + formatMoney(listData[index].cost) + "</td>"
                  + "</tr>";

            }
          }
        }

        $('#kuList tbody').append(tr);
        $('#kuList tbody').append("<tr class='even' style='font-weight: bold;text-align: center'><td align='center' colspan='4'>汇总</td><td align='right'>"+formatMoney(total)+"</td></tr>");
      }

    },
    error: function (a) {
      alert(a);
      alert('error！'+a.status);
    }
  });
});


//冻结table的表头
function fixupFirstRow(tab) {
  var div=tab.parentNode;

  if(div.className.toLowerCase()=="detail"){
    tab.rows[0].style.zIndex="1";
    tab.rows[0].style.position="relative";
    div.onscroll = function(){
      var tr = tab.rows[0];
      tr.style.top = this.scrollTop-(this.scrollTop==0?1:2);
      tr.style.left=-1;
    }
  }
}
//加载
//by www.jbxue.com
window.onload = function(){
  var tab=document.getElementById("kuList");
  if(tab){
    fixupFirstRow(tab);
  }
}