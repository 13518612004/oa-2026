// 查看出门证
function ge_cmz() {
  $.ajax({
    type: "post",
    url: "/oa/queryCmz",
    contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
    data: JSON.stringify({'contractNo':$('#contractNo').val()}),
    dataType: "json",
    success: function (data) {
      // alert(data+'=aa'+data.length+'=='+(undefined === data))
      // console.log(data)
      // alert(data.conNo);

      // 清空表格
      $('#showT tr').remove();

      // 如果为空，则新增，否则显示
      if (data.conNo == null) {
        // $('#showPass').hide();
        // $('#addPass').show();
        alert("无出门证信息!");
      }
      else {
        $('#cmzt tbody tr').remove();
        $('#cmzInfo').dialog({
          title : '出门证',
          width : 600,
          height : 700,
          closed : false,
          cache : false,
          modal : true,
          left : 300,
          top : 120
        });
        $('.cmz-t').textbox("setValue", "");
        $('#rowIndex').val(1);

        $('#showPass').show();
        $('#addPass').hide();
        // 显示出门证
        showCmzUtil(data);

        // 查询合同是否出库
        // data.conNo

        $.ajax({
          type: "post",
          url: "selectForShowUpdate",
          contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          data: JSON.stringify({'contNos': data.conNo}),
          dataType: "json",
          success: function (data) {
            // alert(JSON.stringify(data))
            (data.flag) ? $('#cmzUpdate').show() : $('#cmzUpdate').hide();
          }
        });
      }

      var strData= bshenniu.encode(JSON.stringify(data));
      $('#data').val(strData);
      jsonObj = JSON.parse(bshenniu.decode(strData));
      // alert(jsonObj.ord);
    }
  });
}

// 初始化修改出门证
function initUpdatePass() {

  var data = JSON.parse(bshenniu.decode($('#data').val()));
  // alert(data);
  // alert(data.ord)
  // 清空新增选项
  $('#addPass').remove();
  $('#cmzInfo').dialog('close');
  $('#updatePass').dialog(
    {
      title : '修改出门证',
      width : 600,
      height : 700,
      closed : false,
      cache : false,
      modal : true,
      left :300,
      top : 50
    }
  );

  $('#conNo').textbox('setValue', data.conNo);
  $('#ctph').textbox('setValue', data.headNo);
  $('#cwph').textbox('setValue', data.backNo);
  $('#lkdw').textbox('setValue', data.customer);
  $('#syms').textbox('setValue', data.reason);
  // 交付方式
  $('[name="jffs"]').each(function () {
    if ($(this).val() == data.jffs) {
      $(this).attr("checked", true);
    }
  });

  var remark = data.remark;
  // alert(remark);
  if (remark !== '') {
    var remarks = remark.split(';');
    var dInfo = '';
    for (var i = 0; i < remarks.length; i++) {
      var j = remarks[i].split(',');
      var lid = (i+1);
      dInfo +=
          '<tr>' +
            '<td>'+ lid +'</td>' +
            '<td><input type="text" name="cname" style="width: 100%;height:28px;border: none" required value="'+j[0]+'"></td>' +
            '<td><input type="text" name="cdw" style="width: 100%;height:28px;text-align:center;border: none" required value="'+j[1]+'"></td>' +
            '<td><input type="text" name="csl" style="width: 100%;height:28px;text-align:center;border: none" required value="'+j[2]+'"></td>' +
          '</tr>';
      $('#rowIndex').val(parseInt(lid)+1);
    }

    $('#cmzt tbody').append(dInfo);
    $('#passId').val(data.ord);
  }
}

// 修改客服出门证
function updateCmz() {

  var remark = '';
  var index = 0;
  $('[name="cname"]').each(function (i) {
    var wname = $.trim($(this).val());
    if (wname !== '') {
      var fh = (remark.length > 0) ? ';' : '';
      remark += fh + wname + ',' + $('[name="cdw"]').eq(index).val()+ ',' + $('[name="csl"]').eq(index).val();
      index++;
    }
  });

  if (index === 0) {
    alert('明细不能为空！');
  }
  else {
    var uData = {
      "ord" : $('#passId').val(),
      "conNo" : $('#conNo').textbox('getValue'),
      "headNo" : $('#ctph').textbox('getValue'),
      "backNo" : $('#cwph').textbox('getValue'),
      "customer" : $('#lkdw').textbox('getValue'),
      "reason" : $('#syms').textbox('getValue'),
      "jffs" : $('[name="jffs"]:checked').val(),
      "remark" : remark
    };

    $.ajax({
      type: "post",
      url: "updatePass",
      contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
      data: JSON.stringify(uData),
      dataType: "json",
      success: function (rs) {
        if (rs.status) {
          $('#updatePass').dialog('close');
          ge_cmz(); // 打开出门证
        }
        else {
          alert(rs.msg);
        }
      },
      error: function () {
        alert('错误');
      }
    });
  }
}