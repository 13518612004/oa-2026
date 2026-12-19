$(function () {
  $('#commit').click(function () {
    // 验证工序报产不能为空
    hideMsg();

    if ($('#yearMonth').val() == '') {
      showMsg('【报产年月】不能为空！');
      return false;
    }

    var flag = true;
    $("[name='pcounts']").each(function (i) {
      if ($(this).val() == '') {
        showMsg('【数量】不能为空！');
        flag = false;
        return false;
      }
    });

    if (flag) {
      $.ajax({
        type: "post",
        url: "createMcost",
        data: JSON.stringify($('#processMonthly').parseForm()),
        contentType: "application/json;charset=utf-8",
        dataType: "json",
        success : function (result) {
          showMsg(result.msg);
          queryProcessNum();
        },
        error: function (xhr,status,error) {
          console.log('请求失败');
        }
      });
    }
  });
});

// 验证最多2位小数的数字
function validD2(obj) {
  var d = obj.val().replace(/[^\d.]/g,"");
  d = d.replace(/^\./g,""); //验证第一个字符是数字而不是.
  d = d.replace(/\.{2,}/g,"."); //只保留第一个. 清除多余的.
  d = d.replace(".","$#$").replace(/\./g,"").replace("$#$",".");//只允许输入一个小数点
  d = d.replace(/^(\-)*(\d+)\.(\d\d).*$/,'$1$2.$3'); //只能输入两个小数
  obj.val(d);
}

// processMonthly
function f(psa) {
  // console.log(psa);
  var ged = x(psa);
  // console.log(ged)
  if (ged == '') {return}
  var ps = JSON.parse(ged);
  $('#sb').append(
      '<table id="mtable" style="width: 80%; margin: auto;">'+
      '<thead>\n' +
      '  <tr>\n' +
      '    <td class="vert" width="25%">'+bshenniu.decode("5bqP5Y+3")+'</td>\n' + // 序号
      '    <td class="vert" width="35%">'+bshenniu.decode("5bel5bqP")+'</td>\n' + // 工序
      '    <td class="vert" width="40%">'+bshenniu.decode("5pWw6YeP77yI5Y+w77yJ")+'</td>\n' + // 数量（台）
      '  </tr>\n' +
      '</thead>'+
      '<tbody></tbody></table>'
  );
  for (var p = 0; p < ps.length; p++) {
    $("#mtable tbody").append(
        "<tr>" +
        "<td align='center'>"+(p+1)+"</td>" +
        "<td align='center'>"+ps[p].name+"</td>" +
        "<td align='center'><input type='text' name='pcounts' onkeyup='validD2($(this))' style='text-align: center;'><input type='hidden' name='pords' value='"+ps[p].id+"'></td>" +
        "</tr>"
    );
  }
  $("#mtable tbody tr:odd").addClass("even");
  $('#sb').append('<p style="color: red">工具箱制作填写数量=工具箱领用数÷2</p>');
  queryProcessNum();
}

// 查询年度工序月报
function queryProcessNum() {
  $.ajax({
    type: "post",
    url: "queryProcessNum",
    data: JSON.stringify($('#processMonthly').parseForm()),
    contentType: "application/json;charset=utf-8",
    // dataType: "json",
    success : function (result) {
      $('#md').html('');
      var ged = x(result);
      ged = JSON.parse(ged);
      var mcostData = ged.mcostData;
      if (mcostData != '') {
        $('#md').append('<div style="font-size: 20px;font-weight: bold;font-family: 微软雅黑;padding: 20px">报产记录明细表</div>');
        var months = ged.mcostMonths;
        var head = '';
        var m;
        for(m in months) {
          head +='<td class="vert">'+months[m]+'</td>';
        }

        $('#md').append('<table id="mdTable" style="width: 99%; margin: auto;text-align: center">' +
            '<thead>' +
            '<tr>' +
            '<td class="vert">工序</td>' +
            head +
            '</tr></thead>' +
            '<tbody></tbody></table>'
        );

        var md = '';
        for(md in mcostData) {
          var mdtr = '<tr>';
          for(var i = 0; i < mcostData[md].length; i++) {
            mdtr += '<td>' + mcostData[md][i] + '</td>';
          }
          mdtr += '</tr>';
          $('#mdTable tbody ').append(mdtr);
        }

        $("#mdTable tbody tr:odd").addClass("even");
      }
    },
    error: function (xhr,status,error) {
      console.log('请求失败xhr:'+xhr);
      console.log('请求失败status:'+status);
      console.log('请求失败error:'+error);
    }
  });
}

function mcostOneTable(data, months) {
  $('#processMcost11 p').html('工序产能/成本');
  $('#tb thead').remove();
  $('#tb tbody').remove();
  $('#tb').append("<thead><tr><td class='vert'>工序</td></tr></thead><tbody></tbody>");
  var m;
  for (m in months) {
    $('#tb thead tr').append("<td class='vert'>" + (parseInt(m) + 1) + "月</td>");
  }

  var d;
  for (var i = 0; i < data.length; i++) {
    var tds = "<td>" + data[i][0] + "</td>";
    var x;
    for (x in months) {
      x = parseInt(x) + 1;
      tds += "<td>" + data[i][x] + "</td>";
    }
    $('#tb tbody ').append("<tr>" + tds +"</tr>");
    tds = '';
  }

  $('#tb tr:even').addClass("even");
  $('#tb').css('border', 0);
  $('#tb tr td').css('border', 0);
  $('#tb tr td').css('border-bottom', "1px solid #e5f7ff");
  $('#tb').show(800);
}

// 查询成本BI
function getMcostBI() {
  $('.costBi').hide();
  $.ajax({
    type: "post",
    url: "queryMcost",
    data: JSON.stringify($('#processMonthly').parseForm()),
    contentType: "application/json;charset=utf-8",
    dataType: "json",
    success : function (result) {
      if (result.lineMap === undefined) {alert("查无资料"); return}

      $('.costBi').show();
      var dom = document.getElementById('processMcost');
      var myChart = echarts.init(dom, 'd', {
        renderer: 'canvas',
        useDirtyRect: false
      });
      console.log(result);
      var option = result.lineMap;
      console.log(JSON.stringify(result.lineMap));

      if (option && typeof option === 'object') {
        myChart.setOption(option);
      }
      window.addEventListener('resize', myChart.resize);

      mcostOneTable(result.details, result.monthList);
      avgMonthly(result.monthList, result.monthlyMcost);
      avgYear(parseInt(result.avgCost));
    },
    error: function (xhr,status,error) {
      console.log('请求失败');
    }
  });
}
