
$(function() {

  /*if ("${message}" != "") {
    $.messager.show({
      title:'提示信息',
      msg:'${message}',
      timeout:5000,
      showType:'slide'
    });
  }*/

  // 加载树
  $.fn.zTree.init($("#treeDemo"), setting, zNodes);

  // 打开、关闭产品分类选项
  $("#sortName").click(function () {
    $(".content_wrap").show(400);
  });

  $("#myClose").click(function () {
    var treeObj = $.fn.zTree.getZTreeObj("treeDemo");
    var node = treeObj.getNodes(); // 获取所有父节点
    var nodes = treeObj.transformToArray(node); // 获取树
    // console.log(nodes);
    var sname = '';
    var sid = '';
    var i = 0;
    for (i in nodes) {
      if (nodes[i].isParent === undefined && nodes[i].checked){
        sname += nodes[i].name + ' ';
        sid += nodes[i].id +','
      }
    }
    $('#sortName').val(sname);
    $('#sortStr').val(sid);
    $(".content_wrap").hide(400);
  });

  $('#myClear').click(function () {
    $('#sortName').val('');
    $('#sortStr').val('');
    $.fn.zTree.init($("#treeDemo"), setting, zNodes);
  });

  $('#query').click(function () {
    var d = $("#dullKuList").parseForm();
    if (isEmpty(d.klb) && isEmpty(d.kle) && isEmpty(d.sortStr) && isEmpty(d.xppj)) {
      alert("请至少选择个查询条件！");
      return;
    }

    $('#query').attr("readonly", true);
    $('#dullList tbody tr').remove();
    $('#dullList tbody').append('<tr><td colspan="15" style="color: green;text-align: center;">正在玩命查询，请稍后。。。</td></tr>');
    $("body").mLoading();
    $.ajax({
      type: "post",
      url: "queryDullKu",
      contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
      data: JSON.stringify(d),
      dataType: "text",
      success: function (data) {
        $('#query').attr("readonly", false);
        $('#dullList tbody tr').remove();
        data = bsjieniu2(data);
        if (data.length > 0) {
          var cb = $('#cb').val();
          var tr = "";
          var pid = "";
          var c = 1;
          var rowIndex = 1;
          // 入库
          var rk = 0.0;
          // 库存
          var count = 0.0;
          // 成本
          var money = 0.0;

          for(var i = 0; i < data.length; i++) {
            if (pid == data[i].order1) {
              c++;
              tr += "<tr class='zhl'><td align='right'>" + data[i].kl + "</td>"
                  + "<td align='right'>" + (data[i].lastOutDay == undefined ? data[i].kl : data[i].lastOutDay) + "</td>"
                  + "<td align='center'>" + (data[i].lastOutDay == undefined ? '<span style="color: #e83e8c">未使用</span>' : '<span style="color: green">已使用</span>') + "</td>"
                  + "<td align='right'>" + formatNum2(data[i].num1) + "</td>"
                  + "<td align='right'>" + formatNum2(data[i].num2) + "</td>"
                  + "<td align='center'>" + data[i].unitName + "</td>";
                  if (cb == 1) {
                    tr += "<td align='right'>" + formatNum2(data[i].price1) + "</td>"
                    + "<td align='right'>" + data[i].cost + "</td>";
                  }
                  tr += "</tr>";
            }
            else {
              // 新增行
              if (tr.length > 0) {
                // console.log(i+"前："+tr);
                tr = tr.replaceAll("rowspan='1'", "rowspan="+c);
                if (rowIndex % 2 == 0) {
                  tr = tr.replaceAll("zhl", "even");
                  // console.log("....")
                }
                // console.log(i+"后："+tr);
                $('#dullList tbody').append(tr);

                tr = "";
                rowIndex++;
                pid = data[i].order1;
                c = 1;
              }

              tr += "<tr class='zhl'><td align='center' rowspan='1'>" + rowIndex + "</td>"
                  + "<td align='center' rowspan='1'>" + data[i].kuName + "</td>"
                  + "<td align='left' rowspan='1'>" + data[i].ptype + "</td>"
                  + "<td align='center' rowspan='1'>" + data[i].order1 + "</td>"
                  + "<td align='left' rowspan='1'>" + data[i].title + "</td>"
                  + "<td align='left' rowspan='1'>" + data[i].type1 + "</td>"
                  + "<td align='right'>" + data[i].kl + "</td>"
                  + "<td align='right'>" + (data[i].lastOutDay == undefined ? data[i].kl : data[i].lastOutDay) + "</td>"
                  + "<td align='center'>" + (data[i].lastOutDay == undefined ? '<span style="color: #e83e8c">未使用</span>' : '<span style="color: green">已使用</span>') + "</td>"
                  + "<td align='right'>" + formatNum2(data[i].num1) + "</td>"
                  + "<td align='right'>" + formatNum2(data[i].num2) + "</td>"
                  + "<td align='center'>" + data[i].unitName + "</td>";
                  if (cb == 1) {
                    tr += "<td align='right'>" + formatNum2(data[i].price1) + "</td>"
                        + "<td align='right'>" + data[i].cost + "</td>";
                  }
                  tr += "</tr>";

            }

            rk += formatNum2(data[i].num1);
            count += formatNum2(data[i].num2);
            if (cb == 1) {
              money += formatNum2(data[i].cost);
            }

            // 最后一行执行
            if (i == data.length-1) {
              tr = tr.replaceAll("rowspan='1'", "rowspan="+c);
              if (rowIndex % 2 == 0) {
                tr = tr.replaceAll("zhl", "even");
              }
              $('#dullList tbody').append(tr);
            }
          }

          var x = "<tr style='font-weight: bold;background-color: #c9e8ff '>" +
              "<td align='center' colspan='9'>汇总</td>"
              + "<td align='right'>" + formatNumber(rk) + "</td>"
              + "<td align='right'>" + formatNumber(count) + "</td>";
              if (cb == 1) {
                x += "<td align='right' colspan='2'></td>"
                + "<td align='right'>" + formatMoney(money) + "</td>";
              }
              else {
                x += "<td align='right'></td>";
              }
              x += "</tr>";
          $('#dullList tbody').append(x);
        }
        else {
          $('#dullList tbody').append("<tr><td colspan='15' style='color: red'>查无资料！</td></tr>");
        }

      },
      error: function (a) {
        alert(a);
        alert('error！'+a.status);
      }
    });

    $("body").mLoading('hide');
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
  var tab=document.getElementById("dullList");
  if(tab){
    fixupFirstRow(tab);
  }
}
