<%@ page language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
<script>

  // 查询联系人
  getPersons = function(customerId) {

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
  comClick = function(obj) {
    // 页面显示客户名称
    $("#companyName").val($("#"+obj.id).text());
    // 客户id
    $("#company").val(obj.id);
    // 关闭panel
    $("#overlayPanel").panel("close");

    backTop();
    getPersons(obj.id);
  };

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
            "<input type='number' class='ysInput' id='"+ data[index].id +"' val='"+ data[index].kymoney +"'><br>" +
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
    console.log($(this).val());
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


  // 关闭定金选项
  $("#close").click(function () {
    $('#djPanel').panel('close');
    // 如果所选定金大于0，则返回优惠价锚点
    // (Number($('#dj').val()) > 0) ? back("yhj") : backTop();
  });
</script>
<body>
  <!-- 客户列表开始 -->
  <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
    <h2>我的客户</h2>
    <div class="ui-filterable">
      <input id="myFilter" data-type="search" placeholder="根据名称搜索..">
    </div>

    <ul data-role="listview" data-filter="true" data-input="#myFilter" data-autodividers="true" data-inset="true">
      <c:forEach items="${requestScope.customers}" var="customer">
        <li>
          <a href="#" onclick="comClick(this);" id="${customer.ord}">${customer.name}</a>
        </li>
      </c:forEach>
    </ul>
    <c:if test="${empty requestScope.customers}">
      <div>查无资料！<p style="color:red;font-weight:bold;">请到ERP中添加客户信息！</p></div>
    </c:if>
  </div>
  <!-- 客户列表结束-->


  <!-- 客户可用定金 -->
  <div data-role="panel" id="djPanel" data-display="push" data-position="right" data-position-fixed="true">
    <div style="border: .1em #DDDDDD solid;border-radius: .3em;padding: 0em .3em">
      <p>已选：<span style="color: #3388CC" id="yxje">0</span><span style="color: #3388CC">元</span></p>
      <p>大写：<span style="color: #3388CC" id="dxdj"></span></p>

      <p style="font-size: .8em;color: red">定金一旦提交不可修改，请慎重选择!</p>
    </div>
    <div class="ui-filterable">
      <input id="djFilter" data-type="search" placeholder="根据转账人搜索..">
    </div>
    <ul id="companyYs" data-role="listview" data-filter="true" data-input="#djFilter" data-autodividers="true" data-inset="true"></ul>
    <a href="#" id="close" data-role="button">关闭</a>
  </div>

  <%--已选定金--%>
  <input type="hidden" id="yxdj" name="yxdj" value="">
</body>
</html>