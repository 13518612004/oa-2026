// 查询联系人
recordGetPersons = function(customerId) {

  var list = {"customerId" : customerId};
  $.ajax({
    type: 'POST',
    url: '/oa/contract/getPerson',
    contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
    traditional:true, //传统的方式来序列化数据
    data: JSON.stringify(list),
    success: function(result) {
      // 清空联系人
      //添除选中项
      $("#rperson option").remove();
      $("#rperson").append("<option value=''>请选择</option>");

      // 备案
      $("#bperson option").remove();
      $("#bperson").append("<option value=''>请选择</option>");

      // 循环添加联系人
      var index;
      for(index in result) {
        $("#rperson").append("<option value='"+result[index].ord+"'>" + result[index].name + "-" +result[index].mobile + "</option>");
        $("#bperson").append("<option value='"+result[index].ord+"'>" + result[index].name + "-" +result[index].mobile + "</option>");
      }

      $("#rperson").change();
      $("#bperson").change();
    }
  });
};// getPersons end

// 客户名称点击事件
comClick = function(obj) {
  // 页面显示客户名称
  $("#companyName").val($("#"+obj.id).text());
  // 客户id
  $("#company").val(obj.id);
  // 关闭panel
  $("#overlayPanel").panel("close");

  backTop();
  recordGetPersons(obj.id);
};

// 新增个人返利
function addPerson() {

  // 验证必输项不得为空
  var serId = 0;
  var info = "";

  if (textIsEmpty("bperson")) {
    serId++;
    info += spliceInfo(serId, '备案人');
  }
  if (textIsEmpty("bname")) {
    serId++;
    info += spliceInfo(serId, '个人姓名');
  }
  if (textIsEmpty("bmobile")) {
    serId++;
    info += spliceInfo(serId, '联系方式');
  }
  if (textIsEmpty("idNum")) {
    serId++;
    info += spliceInfo(serId, '身份证号');
  }
  if (textIsEmpty("bankId")) {
    serId++;
    info += spliceInfo(serId, '账号/微信号');
  }
  if (textIsEmpty("pxbfl") || textIsEmpty("pzcfl") || textIsEmpty("pdcfl") || textIsEmpty("pszfl")) {
    serId++;
    info += spliceInfo(serId, '个人返利');
  }

  // 显示提示信息
  if (info.length > 0) {
    $("#data").html(info);
    $("#infoP").click();
  }
  else {
    var pid = new Date().getTime();
    var div = "<p style='padding-left: 1em;border: #B0B4B9 1px solid; border-radius: .3em;width: 99%;margin:0 auto;margin-top: 1em' name='person'>"
      +"备案人："+$('#bname').val()+"<br>"
      +"手   机："+$('#bmobile').val()+"<br>"
      +"身份证："+$('#idNum').val()+"<br>"
      +"账户名："+$('#bankId').val()+"<br>"
      +"新标返："+$('#pxbfl').val()+"<br>"
      +"整车返："+$('#pzcfl').val()+"<br>"
      +"单车返："+$('#pdcfl').val()+"<br>"
      +"上装返："+$('#pszfl').val()+"<br>"
      +"<input style='margin: auto' type='button' id='" + pid + "' onclick='pdel(this.id)' value='删除'>"
      +"<input type='hidden' id='person" + pid + "' name='personList' >"
      "</p>";

    $('#personDiv').append(div);

    var jsonObj = {
      "bpId":$('#bpId').val(),
      "bperson":$('#bperson').val(),
      "bname":$('#bname').val(),
      "bmobile":$('#bmobile').val(),
      "idNum":$('#idNum').val(),
      "bankId":$('#bankId').val(),
      "pxbfl":$('#pxbfl').val(),
      "pzcfl":$('#pzcfl').val(),
      "pdcfl":$('#pdcfl').val(),
      "pszfl":$('#pszfl').val()
    };
    $('#person'+pid).val(JSON.stringify(jsonObj));

    // 关闭panel
    $("#addPersonRecord").panel("close");

    var bpId = $('#bpId').val();

    // 若个人备案
    if (bpId != '') {
      $('#prrPerson'+bpId).remove();
    }

    // 清空填写内容
    $('#bperson').val('');
    $('#bperson').selectmenu('refresh');
    $('.rrperson').val('');
  }
}

function pdel(id) {
  $('#person'+id).val('');
  $('#'+id).parent().remove();
}

// 计算personList数量
function countPersonList() {
  $('[name="personList"]').size()
}

// 点个人备案修改时，带出修改数据
function rrPersonUpdate(id) {
  var dataStr = $('#personJson'+id).val();
  var dataJson = JSON.parse(dataStr);

  if (dataStr != '') {
    $('#bpId').val(dataJson.bpId);
    $('#bperson').val(dataJson.bperson);
    $('#bname').val(dataJson.bname);
    $('#bmobile').val(dataJson.bmobile);
    $('#idNum').val(dataJson.idNum);
    $('#bankId').val(dataJson.bankId);
    $('#pxbfl').val(dataJson.pxbfl);
    $('#pzcfl').val(dataJson.pzcfl);
    $('#pdcfl').val(dataJson.pdcfl);
    $('#pszfl').val(dataJson.pszfl);

    $('#addPersonRecord').panel('open');
  }
}

// 删除备案信息
function rrPersonDel(id) {
  if(confirm("是否确定删除！") == true) {
    $('#del'+id).parent().parent().remove();
  }
}