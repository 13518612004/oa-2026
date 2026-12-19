$(function () {

  $('form').on('focus', 'input[type=number]', function (e) {
    $(this).on('mousewheel.disableScroll', function (e) {
      e.preventDefault();
    });
  });

  $('form').on('blur', 'input[type=number]', function (e) {
    $(this).off('mousewheel.disableScroll');
  });

  $("input[type='number']").each(function(i) {
    $(this)[0].addEventListener('DOMMouseScroll', MouseWheel, false);
    function MouseWheel(event) {
      event = event || window.event;
      event.preventDefault();
    }
  });

  // 返回主页面
  $("#home").click(function() {
    $("body").mLoading();
    window.location = "/oa/contract/init";
  });

  // 动态计算成交价
  $("#price").keyup(function() {calcCjj();checkCjj();});
  $("#jpj").keyup(function() {calcCjj();checkCjj();});
  $("#yhj").keyup(function() {calcCjj();checkCjj();});
  $("#yf").keyup(function() {calcCjj();checkCjj();});

  // 动态计算加配价
  $("body").delegate(".cprice_input", "keyup", function() {
    if($("#price").val() == "") {
      alert("请输入【标准单价】！");
      $("#price").focus();
      $(this).val("0");
    }
    // var sumPrice = 0;
    // 新增原加配件价格计算 231125
    var sumPrice = ($('#flag').val() == 1) ? Number($('#jpj_last').val()) : 0;
    $("input[name='cpriceList']").each(function() {
      sumPrice += Number($(this).val());
    });

    $("#jpj").val(sumPrice);
    $("#jpj").keyup();
  });

  // 挂车样式变化，清空成交价和标准价
  $("#gcys").change(function () {
    $("#price").val('');
    $("#cjj").val('');
  });

  // 联系人变化，清空成交价和标准价
  $("#person").change(function () {
    $("#price").val('');
    $("#cjj").val('');
  });

  // 标准单价
  $("#price").change(function () {

    $('#grfl').attr("readonly", false);
    $('#khfl').attr("readonly", false);

    // 验证必输项不得为空
    var serId = 0;
    var info = "";

    // 客户名称
    if (checkEmpty('company')) {
      serId++;
      info += spliceInfo(serId, '客户名称');
    }
    // 联系人
    if (checkEmpty('person')) {
      serId++;
      info += spliceInfo(serId, '联系人');
    }

    // 显示提示信息
    if (info.length > 0) {
      $("#data").html(info);
      $("#infoP").click();
      $(this).val('');
    }
    else {
      var list = {"company" : $('#company').val(),
        "person":($('#person').find('option:selected').text()).split('-')[0],
        "trans":$('#trans').val(),
        "flag":$('#baFlage').val()}; //  TODO：flag暂时用0标识，后续加入单车会加1

      $.ajax({
        type: 'POST',
        url: '/oa/rrecord/getBAMoney',
        contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        traditional: true, //传统的方式来序列化数据
        data: JSON.stringify(list),
        success: function (result) {
          // alert(result.cMoney);
          var cMoney = result.cMoney;
          var pMoney = result.pMoney;
          if(cMoney != undefined) {
            $('#cMoney').html(cMoney > 0 ? '最高('+formatMoney(cMoney)+')' : '无备案信息！');
            $('#hcMoney').val(cMoney);
            if (cMoney == 0) {
              $('#khfl').val(cMoney);
              $('#khfl').attr("readonly", true);
            }
          }

          if(pMoney != undefined) {
            $('#pMoney').html(pMoney > 0 ? '最高('+formatMoney(pMoney)+')' : '无备案信息！');
            $('#hpMoney').val(pMoney);
            if (pMoney == 0) {
              $('#grfl').val(pMoney);
              $('#grfl').attr("readonly", true);
            }
          }
        }
      });
    }
  });

  // 关闭定金选项
  $("#djClose").click(function () {
    $('#djPanel').panel('close');
    // 如果所选定金大于0，则返回优惠价锚点
    // (Number($('#dj').val()) > 0) ? back("yhj") : backTop();
  });

  // 统计填写金额不为空的数据
  $(".ysInput").each(function () {
    // 填写金额
    var txje = $(this).val();
    // 可用金额
    var kyje = $(this).attr("val");

    // 统计填写金额不为空的数据
    if (txje != '') {
      // 填写金额大于可用金提示
      if (Number(txje) > Number(kyje)) {
        alert("所选金额["+txje+"]不得大于可用金额["+kyje+"]");
        return false;
      }
      else {
        var djObj = $(this).attr("id") +'-'+txje;
        if (yxdj.val() == '') {
          yxdj.val(djObj);
        }
        else {
          yxdj.val(yxdj.val() + ',' + djObj);
        }
      }
    }
  });


// 定金选择逻辑处理
  $("#companyYs").on("keyup", "li input", function () {
  //  console.log($(this).val());
    // var yxdj = Number($("#yxdj").html());

    // 只能输入整整数
    $(this).val(numberCheck(this.value,0));
    // 如果所选定金数量超过可用金额，则提示
    if (Number($(this).val()) > Number($(this).attr("val"))) {
      $(this).val($(this).attr("val"));
      $(this).css('color', 'red');
    }
    else {
      $(this).css('color', 'black');
    }

    var yxdj = 0;
    $("#companyYs li input").each(function () {
      yxdj += ($(this).val() == '') ? 0 : Number($(this).val());
    });

    // 显示已选定金
    $("#yxje").html(yxdj);
    // 大写
    $("#dxdj").html(daxie(yxdj));
    // 定金字段
    $("#dj").val(yxdj);
  });


});
// document ready end

// 计算出车日期
function calCcDate() {
  var dateArr = ($('#htrqStr').val()).split('-');

  var currentDate = new Date();
  currentDate.setFullYear(dateArr[0], dateArr[1], dateArr[2]);
  var newDate = new Date();

  var limitDay = $('#limitDay').val();
  var reg = /^\+?[1-9][0-9]*$/;

  if ($('#htrqStr').val() == '') {
    $('#popupView').append('<p class="red">请选择【合同日期】！</p>');
    return;
  }

  if (!reg.test(limitDay)) {
    $('#popupView').append('<p class="red">输入工期格式错误！</p>');
  }
  else {
    var  date =  $('#htrqStr').val() + ' 00:00:00';
    date = Date.parse(new Date(date))/1000;//转换为时间戳
    date += (86400) * Number(limitDay);//修改后的时间戳
    var newDate = new Date(parseInt(date) * 1000);//转换为时间

    $('#ccrqStr').val(formatDate(newDate));
    $('#popupView').popup('close');
    $('#popupView').children('.red').remove();
  }
}

// 查询联系人
function getPersons(customerId) {

  var list = {"customerId" : customerId};
  $.ajax({
    type: 'POST',
    url: 'getPerson',
    contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
    traditional:true, //传统的方式来序列化数据
    data: JSON.stringify(list),
    success: function(result) {
      // 清空联系人
      //添除选中项
//        $('#lxr option:selected').remove();
      $("#person option").remove();
      $("#person").append("<option value=''>请选择</option>");

      // 循环添加联系人
      var index;
      for(index in result) {
        $("#person").append("<option value='"+result[index].ord+"'>" + result[index].name + "-" +result[index].mobile + "</option>");
      }
      // 刷新selectmenu
      $("#person").selectmenu('refresh');

      // 查询客户名下的预收（定金、尾款）
      getCompanyYs(customerId);
    }
  });
};// getPersons end

// 客户名称点击事件
function comClick(obj) {
  // 页面显示客户名称
  $("#companyName").val($("#"+obj.id).text());
  // 客户id
  $("#company").val(obj.id);
  $("#customerType").val($("#"+obj.id).attr('sort'));
  $("#customerType").selectmenu('refresh');
  $("#customerTypeHid").val($("#"+obj.id).attr('sort'));
  // 关闭panel
  $("#overlayPanel").panel("close");

  backTop();
  getPersons(obj.id);
};

// 提示客户类型变化
function customerTypeChange() {
  var companyId = $("#company").val();
  if (companyId != '') {
    if ($("#customerTypeHid").val() != $("#customerType").val()) {
      alert('客户性质已变更！');
    } else {
      alert('客户性质已恢复！');
    }
  }
}

// 查询客户名下的预收（定金、尾款）
function getCompanyYs(companyId) {
  $("#companyYs li").remove();
  console.log("开始comId："+companyId);
  $.ajax({
    type : 'post',
    url : '/oa/income/getCompanyYs',
    data : JSON.stringify({"companyId":companyId}),
    contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
    //traditional:true, //传统的方式来序列化数据
    success : function (data) {
      console.log(data);
      console.log(data.length);
      if (data.length == 0) {
        $("#data").html("该客户无可用定金！");
        $("#infoP").click();
        $("#companyYs").append('<li><div>查无资料！<p style="color:red;font-weight:bold;">请添加客户定金！</p></div></li>');
        return;
      }

      var index;
      for (index in data) {
        var type;
        if (data[index].type == 1) {
          type = "定金";
        }
        if (data[index].type == 2) {
          type = "尾款";
        }

        $("#companyYs").append(
          "<li>" +
          // "<span>客户：" + data[index].zzr + "</span><br><span>可用："+ data[index].kymoney + "元</span>" +
          "<span>"+data[index].zzr + "(转账)</span><br><span>可用："+ data[index].kymoney + "元</span>" +
          "<input type='text' class='ysInput' id='"+ data[index].id +"' val='"+ data[index].kymoney +"'><br>" +
          "<span style='border-right: .15em #FFA500 solid'>"+ type + "&nbsp;</span><span>&nbsp;" + formatDate(data[index].indate) + "</span>" +
          // "<span style='float: right'>" + type + "</span>" +
          "</li>"
        );
        console.log ("-----");
        console.log (data);
      }
      $("#companyYs").listview("refresh");
    },
    error : function (data) {
      alert('获取定金异常！将影响到提交合同！！');
    }
  });
}

function validateInfo(serId, field, end) {
  return serId + "、【" + field + "】" + ((end === undefined) ? '不能为空' : end) + "！<br>"
}

// 成交价不得小于零
function checkCjj() {
  var cjj = $("#cjj");
  if (cjj.val() <= 0) {
    alert("成交价必须大于零！");
  }
};

