<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <style type="text/css">
    body {
      font-size: 16px
    }

    .even {
      background: #E9E9E9;
    }

    /*D5EBF9*/

    .odd {
      background: #FFFFEE;
    }

    /*文本居中*/
    .tc {
      text-align: center;
    }

    .v-align {
      margin: 0 auto;
      height: 40px;
      text-align: center;
      line-height: 40px;
      border: 1px solid #ddd;
      color: #000;
      font-weight: bold;
      background-color: #E9E9E9
    }

    .ggxx {
      height: 40px;
      background: #E9E9E9;
      margin: 0 auto;
      text-align: center;
      line-height: 40px
    }

    .ysInput {
        width: 4em;
        float: right;
        border: #DDDDDD .0625em solid;
        border-radius: .5em;
        text-align: right;
    }

    .red {
      color: #bd2130
    }
  </style>
  <script type="text/javascript">

    $(function () {
      $('#cpLi').show(2000);
      // 若为旧车，则删除公告审批
      /*var trans = "${contract.trans}";
      if (trans == 1) {
        $("#xjsp option[value='4-89']").remove();
        alert('删公告');
      }*/
      // 王岩78审 --> 首达区1166 鲁北区1138 河北区1142 山陕区1281 云贵川渝1282 鲁西1137 鲁东1136 蒙阴区1133 网销区1249 销售二部	1317
      var area = "${contract.area}";
      if (area == '1166' || area == '1138' || area == '1142' || area == '1281' || area == '1282' || area == '1137' || area == '1136' || area == '1133' || area == '1249' || area == '1318') {
        $("#xjsp option[value='2-92']").remove();
        $("#xjsp option[value='2-324']").remove();
        $("#xjsp option[value='2-113']").remove();
        $("#xjsp option[value='2-489']").remove();
      }
      // 蒙阴王梓旭324审批-->蒙阴区1133、苏皖区1175 河南区1174 鲁南直辖1277 临沂区1134
      /*else if (area == '1133' || area == '1175' || area == '1174' || area == '1277' || area == '1134') {
        $("#xjsp option[value='2-92']").remove();
        $("#xjsp option[value='2-78']").remove();
        $("#xjsp option[value='2-113']").remove();
        $("#xjsp option[value='2-489']").remove();
      }*/
      // 薛龙92审批-->鲁西1137、川渝A 1259、川渝B 1260、甘肃区 1276 华南直辖	1279
      // else if ( area == '1137' || area == '1259' || area == '1260' || area == '1276' || area == '1279'){
/*      else if ( area == '1137' ){
        $("#xjsp option[value='2-78']").remove();
        $("#xjsp option[value='2-324']").remove();
        $("#xjsp option[value='2-113']").remove();
      }*/
      // 张建113-->鲁东1136 鲁北区1138 河北区1142 内蒙1275 华北直辖 1278
      // else if (area == '1136' || area == '1138' || area == '1142' || area == '1275' || area == '1278'){
      /*else if (area == '1136') {
        $("#xjsp option[value='2-78']").remove();
        $("#xjsp option[value='2-324']").remove();
        $("#xjsp option[value='2-92']").remove();
        $("#xjsp option[value='2-489']").remove();
      }*/
      // 王海青489 网销区
      // else if (area == '1249') {
      //   // $("#xjsp option[value='2-78']").remove(); 保留王岩审批
      //   $("#xjsp option[value='2-324']").remove();
      //   $("#xjsp option[value='2-92']").remove();
      //   $("#xjsp option[value='2-113']").remove();
      // }
      // 外贸区
      // else if (area == '1280') {
      //   $("#xjsp option[value='2-78']").remove();
      //   $("#xjsp option[value='2-324']").remove();
      //   $("#xjsp option[value='2-92']").remove();
      //   $("#xjsp option[value='2-113']").remove();
      // }

      $('#xjsp').change();

      // 给销售内勤审批时提醒
      $("#typeId").change(function () {
        alert("当前所选车型为：\n【" + $("#typeId option:selected").text() + "】\n请再次确认！");
      });

      $("tbody tr:even").addClass("even");

      $("#home").click(function () {
        window.location = "init";
      });

      $("#toTop").click(function () {
        backTop();
      });

      // 给备注字段赋值
      $("#bz").val($.trim($("#bz").val()));
      $("#bgxz").val($.trim($("#bgxz").val()));
      $("#bgqtjl").val($.trim($("#bgqtjl").val()));

      // 转到修改页面
      $("#update").click(function () {
        $("#listId").val("");
        commit2("bzxcck", "initUpdateBzxc");
      });

      // 审批结果事件
      $("[name=spjg]").change(function () {
        // 否决
        if ($(this).val() == 2) {

          // 隐藏公告区域
          $("#ggdiv").hide(200);
          // 团购折算系数、车型、下级审批人隐藏
          $("#spqy").hide(200);

        }
        // 同意
        else if ($(this).val() == 1) {
          $("#ggdiv").show(200);
          // 团购折算系数、车型、下级审批人
          $("#spqy").show(200);
        }
      });

      // 提交审批
      $("#commit").click(function () {

        var serId = 0;
        var info = "";
        // 否决时必须填写审批意见
        if ($("input[name='spjg']:checked").val() == 2 && $.trim($("#remark").val()) == "") {
          serId++;
          info += serId + "、【审批意见】不能为空！\n"
        }

        // 同意必须选系数
        if (($("input[name='spjg']:checked").val() == 1 && $('#priceNum').val() == 0)) {
          serId++;
          info += serId + "、【提成系数】必选！\n"
        }

        // 销售内勤审批必须选择车型
        if ($("input[name='spjg']:checked").val() == 1 && ${empty contract.contractNo} && $("#typeId").val() == "") {
            serId++;
            info += serId + "、【车型】必选！\n"
        }

        // 验证公告信息不为空
        if ($("#checkGgxx").val() == 1) {
          // 验证必输项不得为空

          // 否决不验证
          if ($("[name=spjg]:checked").val() != 2) {

            // 公告型号
            if ($("#ggxh").val().trim() == "") {
              serId++;
              info += serId + "、【公告型号】不能为空！\n"
            }
            // 轴距
            if ($("#zj").val().trim() == "") {
              serId++;
              info += serId + "、【轴距】不能小于零！\n"
            }
            // 后悬
            if ($("#hx").val().trim() == "") {
              serId++;
              info += serId + "、【后悬】不能为空！\n"
            }
            // 外形尺寸
            if ($("#wxcc").val().trim() == "") {
              serId++;
              info += serId + "、【外形尺寸】不能为空！\n"
            }
            // 整备质量
            if ($("#zbzl").val().trim() == "") {
              serId++;
              info += serId + "、【整备质量】不能为空！\n"
            }
            // 车架号
            // if ($("#vin").val().trim() == "") {
            //   serId++;
            //   info += serId + "、【车架号】不能为空！\n"
            // }
          }
        }

        // 显示提示信息
        if (info.length > 0) {
          alert(info);
          return;
        }

        if (($("#xjsp").val()) == "") {
          if (confirm("提交后审批流程结束，确定提交吗？")) {
            commit2("bzxcck", "htsp");
          }
        }
        else {
          var spjg = $("input[name='spjg']:checked").attr("val");

          if (spjg == '否决') {
            if (confirm("审批结果【" + spjg + "】,合同将退回到发起人, 确认提交吗！")) {
              commit2("bzxcck", "htsp");
            }
          }
          else {
            var xjsp = $("#xjsp").find("option:selected").text();

            var chexing = ($("#typeId").val() != undefined) ? "\n所选车型【" + $("#typeId option:selected").text() + "】" : "";
            if (confirm("审批结果【" + spjg + "】,下级审批人【" + xjsp + "】," + chexing + "\n 确认提交吗！")) {
              commit2("bzxcck", "htsp");
            }
          }
        }
      });

      // 返回上一页
      $("#back").click(function () {

        showLoader();
        if ($.trim($("#type").val()) == '') {
          commit2("bzxcck", "init"); // 返回主页
        }
        else if ($.trim($("#type").val()) == 3) {
          commit2("bzxcck", "getKucun");
        }
        else {
          commit2("bzxcck", "getHtList");// 返回上一页
        }
      });

      // 公告变更
      $("#commitGgbg").click(function () {
        showLoader();

        var data = {"ggxh":$("#ggxh").val().trim(),
          "zj":$("#zj").val(),
          "hx":$("#hx").val(),
          "wxcc":$("#wxcc").val(),
          "zbzl":$("#zbzl").val(),
          "ggbz":$("#ggbz").val(),
          "vin":$("#vin").val(),
          "id":$("#ggxxId").val() };

        $.ajax({
          url : "updateGgxx",
          type : "post",
          data : JSON.stringify(data),
          contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          success : function (result) {
            hideLoader();

            // 变更成功
            if (result.status) {
              // 隐藏修改面板
              // $("#ggbg").popup("close");
              // 显示提示信息
              $("#ggbg #content").html(result.msg);
              $("#foot").hide(); // 隐藏页脚

              // 隐藏变更按钮
              $("#bgButton").hide();
              // 显示变更后的内容
              var data = result.data.sdGgxx;
              if (data.status == 0) {
                $("#myStatus").html('(待审批中)');
                $("#myStatus").css('color', 'orange');
              }
              else {
                $("#myStatus").html('(审批通过)');
                $("#myStatus").css('color', 'green');
              }

              $("#myVersion").html('v('+data.version+')');
              $("#s_ggxh").html(data.ggxh);
              $("#s_zj").html(data.zj);
              $("#s_hx").html(data.hx);
              $("#s_wxcc").html(data.wxcc);
              $("#s_zbzl").html(data.zbzl);
              $("#s_vin").html(data.vin);
              $("#s_ggbz").html(data.ggbz);
              $("#s_createDate").html(data.createDateStr);
              $("#s_updateDate").html(data.updateDateStr);
            }

            //alert(result.msg);
          }
        });
      });


      // 跳转到质检页面
      $('#quality').click(function () {
        commit2("bzxcck", "/oa/quality/init");
      });
      // 跳转到终检检页面
      $('#final').click(function () {
        commit2("bzxcck", "/oa/quality/initFinal");
      });

      $('#invoice').click(function () {
        if ($('#invId').val() !== "") {
          commit2("bzxcck", "queryInvoice");
        }
        else {
          commit2("bzxcck", "initInvoice");
        }
      });

      // // 加载图片
      // getImageIds();

      // 复制按钮事件
      $('#copy').click(function () {
        getCompanyYs($('#companyId').val());
        getBaMoney();
      });

      // 定金运算
      $('#companyYs').delegate('.ysInput', 'keyup', function() {
        var cdj = 0;
        $('#yxdj').val('');
        var yxdj = '';
        $('.ysInput').each(function () {
          // 输入金额不能大于可用金额
          console.log($(this).attr('val'));
          if (Number($(this).attr('val')) <= Number($(this).val())) {
            $(this).css('color', 'red');
            $(this).val(Number($(this).attr('val')));
          }
          cdj += Number($(this).val());
          // 生成已选定金串
          yxdj += $(this).attr('id')+'-'+Number($(this).val())+',';
        });
        $('#dj').val(cdj);
        $('#dxdj').html(daxie(cdj));
        if (cdj > 0) {
          $('#yxdj').val(yxdj);
        }
      });

      // 提交复制合同
      $('#commitCopy').click(function () {
        // 已定必须填写定金
        if ($('#salesStatus').val() == 0 && Number($('#dj').val()) == 0) {
          alert("【合同定金】不能为空！");
        }
        else {
          $('#commitCopy').parent().hide();
          $('#commitCopy').prop("disabled", true);
          commit2("bzxcck", "createCopyHt");
        }
      });
    }); // end

    // 定位到batch
    goBatch = function() {
      var target = $('#myTable4');
      if (target.length > 0) {
        // 滚动到目标表格
        $('html,body').animate({
          scrollTop: target.offset().top
        }, 300); // 300ms滚动速度
      }
      else {
        alert('合同号未生成！');
      }
    };

    // 回到页面最顶端
    backTop = function () {
      $('body,html').animate({scrollTop: $('#page1').offset().top}, 200);
    };

    // 合同详情
    htDetail = function (id) {
      $("#conListId").val(id);
      commit2("bzxcck", "getContractDetail");
    }

    // 查询客户名下的预收（定金、尾款）
    function getCompanyYs(companyId) {
      $("#companyYs li").remove();
      $("#dj").val('');

      $.ajax({
        type : 'post',
        url : '/oa/income/getCompanyYs',
        data : JSON.stringify({"companyId": companyId}),
        contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        //traditional:true, //传统的方式来序列化数据
        success : function (data) {
          console.log(data);
          console.log(data.length);
          if (data.length == 0) {
            $("#data").html("该客户无可用定金！");
            // $("#infoP").click();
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
                "<span>"+data[index].zzr + "(转账)</span><br><span>可用："+ data[index].kymoney + "元</span>" +
                "<input type='number' class='ysInput' id='"+ data[index].id +"' val='"+ data[index].kymoney +"'><br>" +
                "<span style='border-right: .15em #FFA500 solid'>"+ type + "&nbsp;</span><span>&nbsp;" + formatDate(data[index].indate) + "</span>" +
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

    // 获取备案信息
    function getBaMoney() {
      // 默认板簧车
      var flag = 1;
      var gcys = $('#gcysName').val();
      // 判断新旧（trans 0新 1旧）
      if ($('#trans').val() == 1) {
        flag = 3;
      }
      else {
        if (gcys.search('新国标') == 0) {
          flag = 0;
        } else if (gcys == '单车') {
          flag = 2;
        }
      }

      var list = {
        "company":$('#companyId').val(),
        "person":$('#person').val().split('-')[0],
        "trans":$('#trans').val(),
        "flag":flag
      }; // 新国标0， 板簧1， 单车2， 置换维修3

      $.ajax({
        type: 'POST',
        url: '/oa/rrecord/getBAMoney',
        contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        traditional: true, //传统的方式来序列化数据
        data: JSON.stringify(list),
        success: function (result) {
          var cMoney = result.cMoney;
          var pMoney = result.pMoney;
          if(cMoney != undefined) {
            $('#cMoney').html(cMoney > 0 ? '最高('+(cMoney)+'元)' : '无备案信息！');
            $('#hcMoney').val(cMoney);
            if (cMoney == 0) {
              $('#khfl').val(cMoney);
              $('#khfl').attr("readonly", true);
            }
          }

          console.log("个人返利："+pMoney);
          if(pMoney != undefined) {
            $('#pMoney').html(pMoney > 0 ? '最高('+(pMoney)+'元)' : '无备案信息！');
            $('#hpMoney').val(pMoney);
            if (pMoney == 0) {
              $('#grfl').val(pMoney);
              $('#grfl').attr("readonly", true);
            }
          }
        }
      });
    }

    // 强制正整数，不大于备案数据
    zzs = function(obj) {
      if(obj.value.length == 1) {
        this.value=obj.value.replace(/[^1-9]/g,'')
      }else{
        obj.value=obj.value.replace(/\D/g,'')
      }
      var curValue = Number(obj.value)
      var jqueryId = $('#'+obj.id).attr('hid')
      // alert($('#'+jqueryId).val());
      if (curValue > Number($('#'+jqueryId).val())) {
        obj.value = Number($('#'+jqueryId).val());
        $('#'+obj.id).css('color', 'red');
      }

      // obj.value = (obj.value == '') ? 0 : obj.value;
     };
  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="bzxcck" data-ajax="false">
    <%-- 		<embed src="<c:url value='/js/my.mp3'/>" autoplay="true" loop="false" name="firstSound"></embed> --%>
    <%-- 	<c:import url='htmodel.jsp'/> --%>
    <div data-role="header" data-position="fixed">
      <a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>合同明细</h1>
      <a href="#" onclick="backTop()" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
    </div>
    <div data-role="content">
      <%--暂无用--%>
      <c:if test="${not empty verInfo and verInfo.size() gt 1}">
        <table data-role="table" data-mode="" class="ui-responsive" id="myTable">
          <tr>
            <td style="width: 25%">版本号：</td>
            <td style="width: 75%">
              <fieldset data-role="controlgroup" data-type="horizontal" style="margin:0;text-align:center;">
                <c:forEach items="${verInfo}" var="ver">
                  <label style="margin-left:5px;padding: 0px 8px;">
                    <input type="radio" style="font-size: 12px;" name="version" id="${ver.id}"
                           onclick="htDetail(${ver.id})" value="${ver.id}"
                           <c:if test="${contract.version eq ver.version}">checked</c:if>
                    >${ver.version}
                  </label>
                </c:forEach>
              </fieldset>
            </td>
          </tr>
        </table>
      </c:if><%--暂无用--%>

      <c:if test="${not empty contract}">
        <input type="hidden" id="funId" value="${contract.contractId}">
        <table data-role="table" data-mode="" class="ui-responsive" id="myTable1">
          <tbody>
          <tr>
            <td style="width: 40%">流水号:</td>
            <td style="width: 60%">${contract.serNum}-${contract.priceNum}</td>
          </tr>
          <c:if test="${not empty contract.prodNo}">
            <tr>
              <td style="width: 40%">生产号:</td>
              <td style="width: 60%">${contract.prodNo}</td>
            </tr>
          </c:if>
          <tr>
            <td>合同号:</td>
            <c:choose>
              <c:when test="${empty contract.contractNo}">
                <c:if test="${contract.status eq -1}">
                  <td style="color:red">审批不通过</td>
                </c:if>
                <c:if test="${contract.status eq 0}">
                  <td style="color:blue">正在审批中</td>
                </c:if>
              </c:when>
              <c:otherwise>
                <td style="font-weight:bold;">${contract.contractNo}
                  <c:if test="${contract.version gt 0}"><span style="color:#FFA500">(v${contract.version})</span></c:if>
                </td>
              </c:otherwise>
            </c:choose>
          </tr>
          <tr class="red">
            <td>数量:</td>
            <%--<td>${contract.count}台</td>--%>
            <td>${contract.batchCount}台
              <c:if test="${contract.batchCount > 1}">
                <a href="#" onclick="goBatch()">查看明细</a>
              </c:if>
            </td>
          </tr>
          <tr>
            <td>销售人员:</td>
            <td>${contract.salesUser}</td>
          </tr>
          <tr>
            <td>销售区域:</td>
            <td>${contract.areaName}</td>
          </tr>

          <c:if test="${requestScope.hasRole}">
            <!-- 有权限查看价格和客户信息 -->
            <tr>
              <td>汽贸(客户):</td>
              <td>${contract.companyName}
                <span class="red">
                  <c:choose>
                    <c:when test="${contract.customerType eq 1}">（公司）</c:when>
                    <c:when test="${contract.customerType eq 2}">（个人）</c:when>
                  </c:choose>
                </span>
              </td>
            </tr>
            <tr>
              <td>联系人:</td>
              <td>${contract.lxrxx}</td>
            </tr>
            <tr>
              <td>个人客户:</td>
              <td>${contract.khmc}-${contract.khdh}</td>
            </tr>
          </c:if>

          <tr>
            <td>合同日期:</td>
            <td><fmt:formatDate value="${contract.htrq}" pattern="yyyy-MM-dd"/></td>
          </tr>

          <tr>
            <td>预提日期:</td>
            <td><fmt:formatDate value="${contract.ccrq}" pattern="yyyy-MM-dd"/></td>
          </tr>

          <tr>
            <td>销售方式:</td>
            <td>
              <c:if test="${contract.salesType eq 0}">零售</c:if>
              <c:if test="${contract.salesType eq 1}"><span class="red">团购</span></c:if>
              <c:if test="${contract.salesType eq 2}">转介绍</c:if>
            </td>
          </tr>

          <c:if test="${contract.gcys ne 11}">
            <tr>
              <td>新旧车:</td>
              <td>
                <c:if test="${contract.trans eq 0}">新车</c:if>
                <c:if test="${contract.trans eq 1}">置换</c:if>
              </td>
            </tr>
          </c:if>

          <!-- 如果置换车显示用的手续 -->
          <c:if test="${contract.trans eq 1}">
            <tr>
              <td>车辆手续:</td>
              <td>
                <c:if test="${contract.xsh eq 0}"><span style="color:#1C62A7">新车公告</span></c:if>
                <c:if test="${contract.xsh eq 1}"><span style="color:#ED1BAA">原车手续</span></c:if>
              </td>
            </tr>
          </c:if>

          <tr>
            <td>活式运输:</td>
            <td>
              <c:if test="${contract.sfhy eq 0}"><span class="red">是</span></c:if>
              <c:if test="${contract.sfhy eq 1}">否</c:if>
            </td>
          </tr>
          <tr>
            <td>销售状态:</td>
            <td>
              <c:if test="${contract.salesStatus eq 0}">已定</c:if>
              <c:if test="${contract.salesStatus eq 1}"><span class="red">样车</span></c:if>
              <c:if test="${contract.tcStatus eq 1}"><span style="color: #3686CA">(调车)</span></c:if>
            </td>
          </tr>
          <tr class="red">
            <td>结算状态:</td>
            <td>
              <c:if test="${contract.jsType eq 1}">001开</c:if>
              <c:if test="${contract.jsType eq 2}">002否</c:if>
            </td>
          </tr>

          <tr>
            <td>牵引车:</td>
            <td>${contract.qyc}
              <c:if test="${contract.qydl eq 1}">(油)</c:if>
              <c:if test="${contract.qydl eq 2}">(LNG)</c:if>
              <c:if test="${contract.qydl eq 3}">(CNG)</c:if>
              <c:if test="${contract.qydl eq 4}">(电)</c:if>
              <c:if test="${contract.qydl eq 5}">(甲醇)</c:if>
              <c:if test="${contract.qydl eq 6}">(氢)</c:if>
            </td>
          </tr>

          <c:choose>
            <%--<c:when test="${contract.gcys eq 11 and contract.trans eq 0}">--%>
<%--            单车--%>
            <c:when test="${contract.gcys eq 11}">
              <tr>
                <td>挂车样式:</td>
                <td>${contract.n1}</td>
              </tr>
              <tr>
                <td>规格型号:</td>
                <td>${contract.ggxx}</td>
              </tr>

              <tr>
                <td>颜色(车厢/底盘):</td>
                <td>${contract.n2}/${contract.n29}</td>
              </tr>

              <%--<tr style="color: #bd2130">--%>
                <%--<td>数量:</td>--%>
                <%--<td>${contract.count}台</td>--%>
              <%--</tr>--%>
              <tr>
                <td>车架号:</td>
                <td>${contract.vin}</td>
              </tr>
              <tr>
                <td>公告型号:</td>
                <td>${contract.ggxh}</td>
              </tr>
              <tr>
                <td>副梁:</td>
                <td>${contract.n31}</td>
              </tr>
              <tr>
                <td>横梁:</td>
                <td>${contract.n8}</td>
              </tr>
              <tr>
                <td>横梁备注:</td>
                <td>${contract.gclbz}<c:if test="${empty contract.gclbz}">无</c:if></td>
              </tr>
              <tr>
                <td>边梁:</td>
                <td>${contract.n9}</td>
              </tr>
              <tr>
                <td>防水槽:</td>
                <td>${contract.n26}</td>
              </tr>
              <tr>
                <td>车厢内尺寸:</td>
                <td>${contract.clbbz}&nbsp;&nbsp;(${contract.n10})</td>
              </tr>
              <tr>
                <td>车厢外尺寸:</td>
                <td>${contract.n25}
                  <%--&nbsp;&nbsp;(${contract.n10})--%>
                </td>
              </tr>
              <tr>
                <td>紧绳器:</td>
                <td>${contract.jsq}
                  <c:if test="${empty contract.jsq}">无</c:if>
                </td>
              </tr>
              <tr>
                <td>车厢底板:</td>
                <td>${contract.n11}
                  <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
                </td>
              </tr>
              <tr>
                <td>栏板高度:</td>
                <td>${contract.lbgd}</td>
              </tr>
              <tr>
                <td>花栏样式:</td>
                <td>${contract.n12}</td>
              </tr>
              <tr>
                <td>后门样式:</td>
                <td>${contract.n13}</td>
              </tr>
              <tr>
                <td>工具箱左:</td>
                <td>${contract.n14}</td>
              </tr>
              <tr>
                <td>工具箱右:</td>
                <td>${contract.n15}</td>
              </tr>
              <tr>
                <td>篷杆数量:</td>
                <td>${contract.pgsl}<c:if test="${empty contract.pgsl}">无</c:if></td>
              </tr>
              <tr>
                <td><span style="color: #FF0000">开篷杆孔数/侧:</span></td>
                <td>${contract.pgksl}<c:if test="${empty contract.pgksl}">无</c:if></td>
              </tr>
              <tr>
                <td>爬梯:</td>
                <td>${contract.n27}</td>
              </tr>
              <tr>
                <td>小框:</td>
                <td>${contract.n24}</td>
              </tr>
              <tr>
                <td>是否起拱:</td>
                <td>
                  <c:if test="${contract.sfqg eq 1}">是</c:if>
                  <c:if test="${contract.sfqg eq 2}">否</c:if>
                </td>
              </tr>
              <tr>
                <td>帽罩样式:</td>
                <td>${contract.n30}</td>
              </tr>
              <tr>
                <td>立柱高度:</td>
                <td>${contract.lzgd}</td>
              </tr>
              <tr>
                <td><span class="red">是否加油:</span></td>
                <td><c:if test="${contract.adoil eq 1}">是</c:if>
                  <c:if test="${contract.adoil eq 2}">否</c:if></td>
              </tr>
            </c:when>

<%--            骨架车--%>
            <c:when test="${(contract.gcys eq 4 or contract.gcys eq 9 or contract.gcys eq 612) and contract.trans eq 0}">
              <tr>
                <td>挂车样式:</td>
                <td>${contract.n1}</td>
              </tr>
              <tr>
                <td>规格型号:</td>
                <td>${contract.ggxx}</td>
              </tr>
              <tr>
                <td>轴数:</td>
                <td>${contract.n32}</td>
              </tr>
              <tr>
                <td>底盘颜色:</td>
                <td>${contract.n29}</td>
              </tr>
              <tr>
                <td>漆面:</td>
                <td>${contract.n48}</td>
              </tr>
              <%--<tr style="color: #bd2130">--%>
                <%--<td>数量:</td>--%>
                <%--<td>${contract.count}台</td>--%>
              <%--</tr>--%>
              <tr>
                <td>是否危险品:</td>
                <td>
                  <c:if test="${contract.wxp eq 1}"><span class="red">是</span></c:if>
                  <c:if test="${contract.wxp eq 2}">否</c:if>
                </td>
              </tr>
              <tr>
                <td>牵引销:</td>
                <td>${contract.n3}</td>
              </tr>
              <tr>
                <td>离地高:</td>
                <td>${contract.ldgd}</td>
              </tr>
              <tr>
                <td>前置距:</td>
                <td>${contract.qzj}</td>
              </tr>
              <tr>
                <td>后置距:</td>
                <td>${contract.hzj}</td>
              </tr>
              <tr>
                <td>中心距:</td>
                <td>${contract.zxj}</td>
              </tr>
              <tr>
                <td>车架:</td>
                <td>${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
              </tr>
              <tr>
                <td>板簧:</td>
                <td>${contract.n7}
                  <c:if test="${contract.trans eq 1}">
                    <c:choose>
                      <c:when test="${contract.bhxz eq 0}">(自备)</c:when>
                      <c:when test="${contract.bhxz eq 1}">(厂配)</c:when>
                    </c:choose>
                  </c:if>
                </td>
              </tr>
              <tr>
                <td>挡泥板:</td>
                <td>${contract.n33}</td>
              </tr>
              <tr>
                <td>继动阀:</td>
                <td>${contract.n18}</td>
              </tr>
              <tr>
                <td>前支腿:</td>
                <td>${contract.n19}</td>
              </tr>
              <tr>
                <td>工具箱左:</td>
                <td>${contract.n14}</td>
              </tr>
              <tr>
                <td>工具箱右:</td>
                <td>${contract.n15}</td>
              </tr>
              <tr>
                <td>青藏线:</td>
                <td>
                  <c:if test="${contract.qzx eq 0}">是</c:if>
                  <c:if test="${contract.qzx eq 1}">否</c:if>
                </td>
              </tr>
              <tr>
                <td>锁具数量:</td>
                <td>${contract.n34}</td>
              </tr>
              <tr>
                <td>后卸货平台:</td>
                <td>${contract.n35}</td>
              </tr>
              <tr>
                <td>悬挂:</td>
                <td>${contract.n36}</td>
              </tr>

              <tr>
                <td>备胎支架:</td>
                <td>${contract.n16}</td>
              </tr>
              <tr>
                <td>升降器:</td>
                <td>${contract.n28}</td>
              </tr>
              <tr>
                <td>轮圈:</td>
                <td>${contract.n21}
                  <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
                </td>
              </tr>
              <tr>
                <td>轮胎:</td>
                <td>${contract.n22}
                  <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if>
                </td>
              </tr>
              <tr>
                <td>ABS:</td>
                <td>${contract.n17}</td>
              </tr>
              <tr>
                <td>车轴:</td>
                <td>
                  <c:choose>
                    <c:when test="${fn:length(contract.n23) gt 20}">
                      ${fn:substring(contract.n23, 0, 16)}<br>
                      ${fn:substring(contract.n23, 16, fn:length(contract.n23))}
                    </c:when>
                    <c:otherwise>${contract.n23}</c:otherwise>
                  </c:choose>
                </td>
              </tr>
              <tr>
              <td>货箱类型:</td>
              <td>${contract.n37}</td>
              </tr>
            </c:when>
<%--新车侧翻--%>
            <c:when test="${(contract.gcys eq 8 or contract.gcys eq 365 or contract.gcys eq 671 or contract.gcys eq 672) and contract.trans eq 0}">
              <tr>
                <td>挂车样式:</td>
                <td>${contract.n1}</td>
              </tr>
              <tr>
                <td>规格型号:</td>
                <td>${contract.ggxx}</td>
              </tr>
              <tr>
                <td>颜色(车厢/大梁):</td>
                <td>${contract.n2}/${contract.n29}</td>
              </tr>
              <tr>
                <td>漆面:</td>
                <td>${contract.n48}</td>
              </tr>
              <%--<tr style="color: #bd2130">--%>
                <%--<td>数量:</td>--%>
                <%--<td>${contract.count}台</td>--%>
              <%--</tr>--%>
              <tr>
                <td>牵引销:</td>
                <td>${contract.n3}</td>
              </tr>
              <tr>
                <td>离地高:</td>
                <td>${contract.ldgd}</td>
              </tr>
              <tr>
                <td>前置距:</td>
                <td>${contract.qzj}</td>
              </tr>
              <tr>
                <td>后置距:</td>
                <td>${contract.hzj}</td>
              </tr>
              <tr>
                <td>中心距:</td>
                <td>${contract.zxj}</td>
              </tr>
              <tr>
                <td>车架:</td>
                <td>${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
              </tr>
              <tr>
                <td>横梁（含翻转梁）:</td>
                <td>${contract.n8}</td>
              </tr>
              <tr>
                <td>横梁备注:</td>
                <td>${contract.gclbz}<c:if test="${empty contract.gclbz}">无</c:if></td>
              </tr>
              <tr>
                <td>翻转方向:</td>
                <td>${contract.n55}</td>
              </tr>
              <tr>
                <td>油缸规格:</td>
                <td>${contract.yggg}</td>
              </tr>
              <tr>
                <td>边梁:</td>
                <td>${contract.n9}</td>
              </tr>
              <tr>
                <td>防水槽:</td>
                <td>${contract.n26}</td>
              </tr>
              <tr>
                <td>车厢尺寸:</td>
                <td>${contract.n25}&nbsp;&nbsp;(${contract.n10})</td>
              </tr>
              <tr>
                <td>车厢底板:</td>
                <td>${contract.n11}
                  <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
                </td>
              </tr>
              <tr>
                <td>侧栏板样式:</td>
                <td>${contract.n12}</td>
              </tr>
              <tr>
                <td>后门样式:</td>
                <td>${contract.n13}</td>
              </tr>
              <tr>
                <td>爬梯:</td>
                <td>${contract.n27}</td>
              </tr>
              <tr>
                <td>小框:</td>
                <td>${contract.n24}</td>
              </tr>
              <tr>
                <td>紧绳器:</td>
                <td>${contract.jsq}
                  <c:if test="${empty contract.jsq}">无</c:if>
                </td>
              </tr>
              <tr>
                <td>ABS:</td>
                <td>${contract.n17}</td>
              </tr>
              <tr>
                <td>继动阀:</td>
                <td>${contract.n18}</td>
              </tr>
              <tr>
                <td>备胎支架:</td>
                <td>${contract.n16}</td>
              </tr>
              <tr>
                <td>升降器:</td>
                <td>${contract.n28}</td>
              </tr>
              <tr>
                <td>工具箱左:</td>
                <td>${contract.n14}</td>
              </tr>
              <tr>
                <td>工具箱右:</td>
                <td>${contract.n15}</td>
              </tr>
              <tr>
                <td>前支腿:</td>
                <td>${contract.n19}</td>
              </tr>
              <tr>
                <td>水包空:</td>
                <td>${contract.n20}</td>
              </tr>
              <tr>
                <td>龙门架:</td>
                <td>${contract.n56}</td>
              </tr>
              <tr>
                <td>板簧:</td>
                <td>${contract.n7}
                  <c:if test="${contract.trans eq 1}">
                    <c:choose>
                      <c:when test="${contract.bhxz eq 0}">(自备)</c:when>
                      <c:when test="${contract.bhxz eq 1}">(厂配)</c:when>
                    </c:choose>
                  </c:if>
                </td>
              </tr>
              <tr>
                <td>车轴:</td>
                <td>
                  <c:choose>
                    <c:when test="${fn:length(contract.n23) gt 20}">
                      ${fn:substring(contract.n23, 0, 16)}<br>
                      ${fn:substring(contract.n23, 16, fn:length(contract.n23))}
                    </c:when>
                    <c:otherwise>${contract.n23}</c:otherwise>
                  </c:choose>
                </td>
              </tr>
              <tr>
                <td>轮圈:</td>
                <td>${contract.n21}
                  <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
                </td>
              </tr>
              <tr>
                <td>轮胎:</td>
                <td>${contract.n22}
                  <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if>
                </td>
              </tr>
              <tr>
                <td>液压油:</td>
                <td>${contract.n57}</td>
              </tr>
              <tr>
                <td>车头件:</td>
                <td>${contract.n58}</td>
              </tr>
              <tr>
                <td>青藏线:</td>
                <td>
                  <c:if test="${contract.qzx eq 0}">是</c:if>
                  <c:if test="${contract.qzx eq 1}">否</c:if>
                </td>
              </tr>
              <tr>
                <td>装货类型:</td>
                <td><c:out value="${contract.zhlx}" default="无"/></td>
              </tr>
              <tr>
                <td>装货吨位:</td>
                <td><c:out value="${contract.zhdw}" default="无"/></td>
              </tr>
            </c:when>


<%--新车低平板243,608,609,611--%>
            <c:when test="${(contract.gcys eq 243 or contract.gcys eq 608 or contract.gcys eq 609 or contract.gcys eq 611) and contract.trans eq 0}">
              <tr>
                <td>挂车样式:</td>
                <td>${contract.n1}</td>
              </tr>
              <tr>
                <td>规格型号:</td>
                <td>${contract.ggxx}</td>
              </tr>
              <tr>
                <td>颜色(车厢/大梁):</td>
                <td>${contract.n2}/${contract.n29}</td>
              </tr>
              <tr>
                <td>漆面:</td>
                <td>${contract.n48}</td>
              </tr>
              <%--<tr style="color: #bd2130">--%>
                <%--<td>数量:</td>--%>
                <%--<td>${contract.count}台</td>--%>
              <%--</tr>--%>
              <tr>
                <td>牵引销:</td>
                <td>${contract.n3}</td>
              </tr>
              <tr>
                <td>双销设计:</td>
                <td>${contract.n49}<c:if test="${empty contract.n49}">无</c:if></td>
              </tr>
              <tr>
                <td>离地高:</td>
                <td>${contract.ldgd}</td>
              </tr>
              <tr>
                <td>前置距:</td>
                <td>${contract.qzj}</td>
              </tr>
              <tr>
                <td>后置距:</td>
                <td>${contract.hzj}</td>
              </tr>
              <tr>
                <td>中心距:</td>
                <td>${contract.zxj}</td>
              </tr>
              <tr>
                <td>车架:</td>
                <td>${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
              </tr>
              <tr>
                <td>前挡样式:</td>
                <td>${contract.n50}<c:if test="${empty contract.n50}">无</c:if></td>
              </tr>
              <tr>
                <td>前平台宽:</td>
                <td>${contract.n51}<c:if test="${empty contract.n51}">无</c:if></td>
              </tr>
              <tr>
                <td>平台拓展:</td>
                <td>${contract.n52}<c:if test="${empty contract.n52}">无</c:if></td>
              </tr>
              <tr>
                <td>横梁:</td>
                <td>${contract.n8}</td>
              </tr>
              <tr>
                <td>横梁备注:</td>
                <td>${contract.gclbz}<c:if test="${empty contract.gclbz}">无</c:if></td>
              </tr>
              <tr>
                <td>边梁:</td>
                <td>${contract.n9}</td>
              </tr>
              <tr>
                <td>车厢尺寸:</td>
                <td>${contract.n25}</td>
              </tr>
              <tr>
                <td>车厢底板:</td>
                <td>${contract.n11}
                  <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
                </td>
              </tr>
              <tr>
                <td>紧绳器:</td>
                <td>${contract.jsq}
                  <c:if test="${empty contract.jsq}">无</c:if>
                </td>
              </tr>
              <tr>
                <td>ABS:</td>
                <td>${contract.n17}</td>
              </tr>
              <tr>
                <td>继动阀:</td>
                <td>${contract.n18}</td>
              </tr>
              <tr>
                <td>备胎支架:</td>
                <td>${contract.n16}</td>
              </tr>
              <tr>
                <td>升降器:</td>
                <td>${contract.n28}</td>
              </tr>
              <tr>
                <td>工具箱左:</td>
                <td>${contract.n14}</td>
              </tr>
              <tr>
                <td>工具箱右:</td>
                <td>${contract.n15}</td>
              </tr>
              <tr>
                <td>前支腿:</td>
                <td>${contract.n19}</td>
              </tr>
              <tr>
                <td>水包空:</td>
                <td>${contract.n20}</td>
              </tr>
              <tr>
                <td>板簧:</td>
                <td>${contract.n7}（${contract.n53}）</td>
              </tr>
              <tr>
                <td>车轴:</td>
                <td>
                  <c:choose>
                    <c:when test="${fn:length(contract.n23) gt 20}">
                      ${fn:substring(contract.n23, 0, 16)}<br>
                      ${fn:substring(contract.n23, 16, fn:length(contract.n23))}
                    </c:when>
                    <c:otherwise>${contract.n23}</c:otherwise>
                  </c:choose>
                </td>
              </tr>
              <tr>
                <td>轮胎:</td>
                <td>${contract.n22}
                  <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if>
                </td>
              </tr>
              <tr>
                <td>轮圈:</td>
                <td>${contract.n21}
                  <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
                </td>
              </tr>
              <tr>
                <td>上挖机:</td>
                <td>${contract.n54}<c:if test="${empty contract.n54}">无</c:if></td>
              </tr>
              <tr>
                <td>青藏线:</td>
                <td>
                  <c:if test="${contract.qzx eq 0}">是</c:if>
                  <c:if test="${contract.qzx eq 1}">否</c:if>
                </td>
              </tr>
              <tr>
                <td>装货类型:</td>
                <td><c:out value="${contract.zhlx}" default="无"/></td>
              </tr>
              <tr>
                <td>装货吨位:</td>
                <td><c:out value="${contract.zhdw}" default="无"/></td>
              </tr>
            </c:when>

            <c:otherwise>
              <c:choose>
<%--新车--%>
                <c:when test="${contract.trans eq 0}">
                  <tr>
                    <td>套餐类型:</td>
                    <td style="color:blue"><c:out value="${contract.pack}" default="定制版" /></td>
                  </tr>
                  <tr>
                    <td>挂车样式:</td>
                    <td>${contract.n1}</td>
                  </tr>
                  <tr>
                    <td>规格型号:</td>
                    <td>${contract.ggxx}</td>
                  </tr>
                  <tr>
                    <td>颜色(车厢/大梁):</td>
                    <td>${contract.n2}/${contract.n29}</td>
                  </tr>
                  <tr>
                    <td>漆面:</td>
                    <td>${contract.n48}</td>
                  </tr>
                  <tr>
                    <td>牵引销:</td>
                    <td>${contract.n3}</td>
                  </tr>
                  <%--<tr>--%>
                    <%--<td>牵引座:</td>--%>
                    <%--<td>--%>
                      <%--<c:if test="${contract.qyz eq 0}">自备</c:if>--%>
                      <%--<c:if test="${contract.qyz eq 1}">购买</c:if>--%>
                    <%--</td>--%>
                  <%--</tr>--%>
                  <tr>
                    <td>离地高:</td>
                    <td>${contract.ldgd}</td>
                  </tr>
                  <tr>
                    <td>前置距:</td>
                    <td>${contract.qzj}</td>
                  </tr>
                  <tr>
                    <td>后置距:</td>
                    <td>${contract.hzj}</td>
                  </tr>
                  <tr>
                    <td>中心距:</td>
                    <td>${contract.zxj}</td>
                  </tr>
                  <tr>
                    <td>车架:</td>
                    <td>${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
                  </tr>
                  <tr>
                    <td>横梁:</td>
                    <td>${contract.n8}</td>
                  </tr>
                  <tr>
                    <td>横梁备注:</td>
                    <td>${contract.gclbz}<c:if test="${empty contract.gclbz}">无</c:if></td>
                  </tr>
                  <tr>
                    <td>边梁:</td>
                    <td>${contract.n9}</td>
                  </tr>
                  <tr>
                    <td>防水槽:</td>
                    <td>${contract.n26}</td>
                  </tr>
                  <tr>
                    <td>车厢尺寸:</td>
                    <td>${contract.n25}&nbsp;&nbsp;(${contract.n10})</td>
                  </tr>
                  <tr>
                    <td>车厢底板:</td>
                    <td>${contract.n11}
                      <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>侧栏板样式:</td>
                    <td>${contract.n12}</td>
                  </tr>
                  <tr>
                    <td>后门样式:</td>
                    <td>${contract.n13}</td>
                  </tr>
                  <tr>
                    <td><span class="red">每侧开篷杆孔:</span></td>
                    <td>${contract.pgksl}<c:if test="${empty contract.pgksl}">无</c:if></td>
                  </tr>
                  <tr>
                    <td>篷杆数量:</td>
                    <td>${contract.pgsl}<c:if test="${empty contract.pgsl}">无</c:if></td>
                  </tr>
                  <tr>
                    <td>爬梯:</td>
                    <td>${contract.n27}</td>
                  </tr>
                  <tr>
                    <td>小框:</td>
                    <td>${contract.n24}</td>
                  </tr>
                  <tr>
                    <td>紧绳器:</td>
                    <td>${contract.jsq}
                      <c:if test="${empty contract.jsq}">无</c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>工具箱左:</td>
                    <td>${contract.n14}</td>
                  </tr>
                  <tr>
                    <td>工具箱右:</td>
                    <td>${contract.n15}</td>
                  </tr>
                  <tr>
                    <td>备胎支架:</td>
                    <td>${contract.n16}</td>
                  </tr>
                  <tr>
                    <td>升降器:</td>
                    <td>${contract.n28}</td>
                  </tr>
                  <tr>
                    <td>ABS:</td>
                    <td>${contract.n17}</td>
                  </tr>
                  <tr>
                    <td>继动阀:</td>
                    <td>${contract.n18}</td>
                  </tr>
                  <tr>
                    <td>前支腿:</td>
                    <td>${contract.n19}</td>
                  </tr>
                  <tr>
                    <td>水包空:</td>
                    <td>${contract.n20}</td>
                  </tr>
                  <tr>
                    <td>板簧:</td>
                    <td>${contract.n7}
                      <c:if test="${contract.trans eq 1}">
                        <c:choose>
                          <c:when test="${contract.bhxz eq 0}">(自备)</c:when>
                          <c:when test="${contract.bhxz eq 1}">(厂配)</c:when>
                        </c:choose>
                      </c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>轮圈:</td>
                    <td>${contract.n21}
                      <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>轮胎:</td>
                    <td>${contract.n22}
                      <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>车轴:</td>
                    <td>
                      <c:choose>
                        <c:when test="${fn:length(contract.n23) gt 20}">
                          ${fn:substring(contract.n23, 0, 16)}<br>
                          ${fn:substring(contract.n23, 16, fn:length(contract.n23))}
                        </c:when>
                        <c:otherwise>${contract.n23}</c:otherwise>
                      </c:choose>
                    </td>
                  </tr>
                  <%--<tr>--%>
                    <%--<td>后边梁4.0:</td>--%>
                    <%--<td>--%>
                      <%--<c:if test="${contract.scc eq 0}">是</c:if>--%>
                      <%--<c:if test="${contract.scc eq 1}">否</c:if>--%>
                    <%--</td>--%>
                  <%--</tr>--%>
                  <tr>
                    <td>青藏线:</td>
                    <td>
                      <c:if test="${contract.qzx eq 0}">是</c:if>
                      <c:if test="${contract.qzx eq 1}">否</c:if>
                    </td>
                  </tr>
                </c:when>

<%--旧车--%>
                <c:when test="${contract.trans eq 1}">
                  <tr>
                    <td>套餐类型:</td>
                    <td style="color:blue"><c:out value="${contract.pack}" default="定制版" /></td>
                  </tr>
                  <tr>
                    <td>挂车样式:</td>
                    <td>${contract.n1}</td>
                  </tr>
                  <tr>
                    <td>规格型号:</td>
                    <td>${contract.ggxx}</td>
                  </tr>

                  <tr>
                    <c:choose>
                      <c:when test="${contract.gcys eq 11}"><td>颜色(车厢/底盘):</td></c:when>
                      <c:otherwise><td>颜色(车厢/大梁):</td></c:otherwise>
                    </c:choose>
                    <td>${contract.n2}/${contract.n29}</td>
                  </tr>

                  <tr>
                    <td>漆面:</td>
                    <td>${contract.n48}</td>
                  </tr>
                  <%--<tr style="color: #bd2130">--%>
                    <%--<td>数量:</td>--%>
                    <%--<td>${contract.count}台</td>--%>
                  <%--</tr>--%>
                  <tr>
                    <td>牵引销:</td>
                    <td>${contract.n3}</td>
                  </tr>
                  <%--<tr>--%>
                    <%--<td>牵引座:</td>--%>
                    <%--<td>--%>
                      <%--<c:if test="${contract.qyz eq 0}">自备</c:if>--%>
                      <%--<c:if test="${contract.qyz eq 1}">购买</c:if>--%>
                    <%--</td>--%>
                  <%--</tr>--%>
                  <tr>
                    <td>离地高:</td>
                    <td>${contract.ldgd}</td>
                  </tr>
                  <tr>
                    <td>前置距:</td>
                    <td>${contract.qzj}</td>
                  </tr>
                  <tr>
                    <td>后置距:</td>
                    <td>${contract.hzj}</td>
                  </tr>
                  <tr>
                    <td>中心距:</td>
                    <td>${contract.zxj}</td>
                  </tr>

                  <!-- 置换车特有配置 -->
                  <tr>
                    <td>空载黄油<br>嘴离地高:</td>
                    <td>${contract.hyz}</td>
                  </tr>
                  <%--原车手续 --%>
                  <tr>
                    <td>前悬:</td>
                    <td>${contract.qx}</td>
                  </tr>
                  <tr>
                    <td>大本轴距:</td>
                    <td>${contract.zj}</td>
                  </tr>
                  <tr>
                    <td>行车证外形尺寸:</td>
                    <td>${contract.xcz}</td>
                  </tr>

                  <tr>
                    <td>车架:</td>
                    <td>${contract.n4}:${contract.sybbz}&nbsp;${contract.n5}:${contract.xybbz}&nbsp;${contract.n6}:${contract.lbbz}</td>
                  </tr>
                  <tr>
                    <td>立柱类型:</td>
                    <td>${contract.n41}</td>
                  </tr>
                  <tr>
                    <td>立柱厚度:</td>
                    <td>${contract.n39}</td>
                  </tr>
                  <tr>
                    <td>立柱在台阶:</td>
                    <td>${contract.n38}</td>
                  </tr>
                  <tr>
                    <td>立柱插库:</td>
                    <td>${contract.n40}</td>
                  </tr>
                  <tr>
                    <td>台阶高度:</td>
                    <td>${contract.tjgd}</td>
                  </tr>
                  <tr>
                    <td>横梁:</td>
                    <td>${contract.n8}</td>
                  </tr>
                  <tr>
                    <td>横梁备注:</td>
                    <td>${contract.gclbz}<c:if test="${empty contract.gclbz}">无</c:if></td>
                  </tr>
                  <tr>
                    <td>边梁:</td>
                    <td>${contract.n9}</td>
                  </tr>
                  <tr>
                    <td>防水槽:</td>
                    <td>${contract.n26}</td>
                  </tr>
                  <tr>
                    <td>车厢尺寸:</td>
                    <td>${contract.n25}</td>
                  </tr>
                  <tr>
                    <td>车厢底板:</td>
                    <td>${contract.n11}
                      <c:if test="${not empty contract.cxdbbz}">(${contract.cxdbbz})</c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>紧绳器:</td>
                    <td>${contract.jsq}
                      <c:if test="${empty contract.jsq}">无</c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>工具箱左:</td>
                    <td>${contract.n14}</td>
                  </tr>
                  <tr>
                    <td>工具箱右:</td>
                    <td>${contract.n15}</td>
                  </tr>
                  <tr>
                    <td>备胎支架:</td>
                    <td>${contract.n16}</td>
                  </tr>
                  <tr>
                    <td>升降器:</td>
                    <td>${contract.n28}</td>
                  </tr>
                  <tr>
                    <td>前支腿:</td>
                    <td>${contract.n19}</td>
                  </tr>
                  <tr>
                    <td>水包空:</td>
                    <td>${contract.n20}</td>
                  </tr>
                  <tr>
                    <td>侧栏板样式:</td>
                    <td>${contract.n12}</td>
                  </tr>
                  <tr>
                    <td>节数:</td>
                    <td><c:out value="${contract.xbjs}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>每层高度:</td>
                    <td><c:out value="${contract.mcgd}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>花栏竖称样式:</td>
                    <td><c:out value="${contract.hlscys}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>花栏竖称数量:</td>
                    <td><c:out value="${contract.hlscsl}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>厢板边框:</td>
                    <td>${contract.n10}</td>
                  </tr>
                  <tr>
                    <td>花栏边框:</td>
                    <td>${contract.n46}</td>
                  </tr>
                  <tr>
                    <td>篷布丝:</td>
                    <td>${contract.n42}</td>
                  </tr>
                  <tr>
                    <td>门芯板样式:</td>
                    <td>${contract.n43}</td>
                  </tr>
                  <tr>
                    <td>侧栏板合页样式:</td>
                    <td><c:out value="${contract.clbhy}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>后门样式:</td>
                    <td>${contract.n13}</td>
                  </tr>
                  <tr>
                    <td>后门竖称数量:</td>
                    <td><c:out value="${contract.hmscsl}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>尾灯样式:</td>
                    <td><c:out value="${contract.wdys}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>后门合页样式:</td>
                    <td><c:out value="${contract.hyys}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>牌照板样式:</td>
                    <td><c:out value="${contract.pzbys}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>推车器样式:</td>
                    <td><c:out value="${contract.tcqys}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>后门合页数量:</td>
                    <td><c:out value="${contract.hysl}" default="无"/></td>
                  </tr>
                  <tr>
                    <td>篷杆数量:</td>
                    <td>${contract.pgsl}<c:if test="${empty contract.pgsl}">无</c:if></td>
                  </tr>
                  <tr>
                    <td>篷杆开孔:</td>
                    <td>${contract.pgksl}<c:if test="${empty contract.pgksl}">无</c:if></td>
                  </tr>
                  <tr>
                    <td>篷杆顺编:</td>
                    <td>${contract.n44}</td>
                  </tr>
                  <tr>
                    <td>爬梯:</td>
                    <td>${contract.n27}</td>
                  </tr>
                  <tr>
                    <td>篷布筐:</td>
                    <td>${contract.n24}</td>
                  </tr>
                  <tr>
                    <td>帽罩样式:</td>
                    <td>${contract.n30}</td>
                  </tr>

                  <tr>
                    <td>ABS:</td>
                    <td>${contract.n17}</td>
                  </tr>
                  <tr>
                    <td>继动阀:</td>
                    <td>${contract.n18}</td>
                  </tr>
                    <td>平衡梁:</td>
                    <td>${contract.n47}</td>
                  </tr>

                  <tr>
                    <td>板簧:</td>
                    <td>${contract.n7}
                      <c:choose>
                        <c:when test="${contract.bhxz eq 0}">(自备)</c:when>
                        <c:when test="${contract.bhxz eq 1}">(购买)</c:when>
                      </c:choose>
                    </td>
                  </tr>
                  <tr>
                    <td>轮圈:</td>
                    <td>${contract.n21}
                      <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>轮胎:</td>
                    <td>${contract.n22}
                      <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>车轴:</td>
                    <td>
                      <c:choose>
                        <c:when test="${fn:length(contract.n23) gt 20}">
                          ${fn:substring(contract.n23, 0, 16)}<br>
                          ${fn:substring(contract.n23, 16, fn:length(contract.n23))}
                        </c:when>
                        <c:otherwise>${contract.n23}</c:otherwise>
                      </c:choose>
                    </td>
                  </tr>
                  <tr>
                    <td>后边梁4.0:</td>
                    <td>
                      <c:if test="${contract.scc eq 0}">是</c:if>
                      <c:if test="${contract.scc eq 1}">否</c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>青藏线:</td>
                    <td>
                      <c:if test="${contract.qzx eq 0}">是</c:if>
                      <c:if test="${contract.qzx eq 1}">否</c:if>
                    </td>
                  </tr>
                  <tr>
                    <td>装货吨位:</td>
                    <td><c:out value="${contract.zhdw}" default="无"/></td>
                  </tr>
                 <%-- <tr>
                    <td>主跑路线:</td>
                    <td><c:out value="${contract.zplx}" default="无"/></td>
                  </tr>--%>
                  <tr>
                    <td>装货类型:</td>
                    <td><c:out value="${contract.zhlx}" default="无"/></td>
                  </tr>
              <%--    <tr>
                    <td>路况等级:</td>
                    <td>${contract.n45}</td>
                  </tr>--%>
                </c:when>
              </c:choose>
            </c:otherwise>
          </c:choose>


          <tr>
            <td>区域做车标准:</td>
            <td class="red">
              <c:choose>
                <c:when test="${not empty contract.qybz}">${contract.qybz}</c:when>
                <c:otherwise>无</c:otherwise>
              </c:choose>
            </td>
          </tr>
          </tbody>
        </table>

        <table data-role="table" data-mode="" class="ui-responsive" id="myTable2">
          <tr>
            <td width="18%">其它<br>选装：</td>
            <td width="82%">
	            <textarea id="bz" style="width: 100%;margin: 0 auto" readonly="readonly">
                  ${conBg.qtxz}
              </textarea>
            </td>
          </tr>
          <c:if test="${not empty conBg.bgjl}">
            <tr>
              <td>变更<br>记录：</td>
              <td>
	              <textarea id="bgqtjl" style="width: 100%;margin: 0 auto" readonly="readonly">
                    ${conBg.bgjl}
                </textarea>
              </td>
            </tr>
          </c:if>
          <c:if test="${not empty conBg.bgxz}">
            <tr>
              <td style="color:red">变更<br>选装:</td>
              <td>
	              <textarea id="bgxz" style="width: 100%;margin: 0 auto;" class="red" readonly="readonly">
                    ${conBg.bgxz}
                </textarea>
              </td>
            </tr>
          </c:if>
        </table>

        <!-- 价格、人员信息 -->
        <table data-role="table" data-mode="" class="ui-responsive" id="myTable3">
          <c:if test="${conBg.kjg}">
            <tr>
              <td width="40%">标准单价(元):</td>
              <td width="60%">
                <fmt:formatNumber value="${contract.price}" type="currency"/>
              </td>
            </tr>
            <tr>
              <td>加配价(元):</td>
              <td><fmt:formatNumber value="${contract.jpj}" type="currency"/><c:if test="${empty contract.jpj}">无</c:if></td>
            </tr>

            <!-- 优惠价格权限 -->
            <c:if test="${hasYhjRole}">
              <tr>
                <td>优惠价(元):</td>
                <td><fmt:formatNumber value="${contract.yhj}" type="currency"/><c:if test="${empty contract.yhj}">无</c:if></td>
              </tr>
              <%--<tr>
                <td>实际优惠价(元):</td>
                <td><fmt:formatNumber value="${contract.sjyh}" type="currency"/><c:if test="${empty contract.sjyh}">无</c:if></td>
              </tr>--%>
            </c:if>

            <tr style="color:blue">
              <td>运杂费(元):</td>
              <td><fmt:formatNumber value="${contract.yf}" type="currency"/><c:if test="${empty contract.yf}">无</c:if>
                <c:if test="${!empty contract.yflx}">（${contract.yflx}）</c:if>
              </td>
            </tr>
            <c:if test="${!empty contract.cjbz}">
              <tr style="color:blue">
                <td>约定汇率:</td>
                <td>${contract.cjbz}（<fmt:formatNumber value="${contract.rate}" pattern="#.##"/>）</td>
              </tr>
            </c:if>
            <tr>
              <td>成交价(元):</td>
              <td><fmt:formatNumber value="${contract.cjj}" type="currency"/></td>
            </tr>
            <tr>
              <td>定金(元):</td>
              <td>
                <c:choose>
                  <c:when test="${empty contract.dj or contract.dj lt 1}">无</c:when>
                  <c:otherwise>
                    <fmt:formatNumber value="${contract.dj}" type="currency"/>
                    <a href="#info" id="infoP" data-rel="popup" data-position-to="window" data-role="none" style="float:right;margin-right: 10px">定金明细</a>
                  </c:otherwise>
                </c:choose>
              </td>
            </tr>
            <tr>
              <td>客户返利(元):</td>
              <td><fmt:formatNumber value="${contract.khfl}" type="currency"/><c:if test="${empty contract.khfl}">无</c:if></td>
            </tr>
            <tr>
              <td>个人返利(元):</td>
              <td><fmt:formatNumber value="${contract.grfl}" type="currency"/><c:if test="${empty contract.grfl}">无</c:if></td>
            </tr>
          </c:if>
          <tr>
            <td>提交人员:</td>
            <td>${contract.createUser}</td>
          </tr>
          <tr>
            <td>新建日期:</td>
            <td><fmt:formatDate value="${contract.createDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
          </tr>
          <tr>
            <td>提报日期:</td>
            <td><fmt:formatDate value="${contract.updateDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
          </tr>
        </table>
      </c:if>

        <div id="info" data-role="popup" style="width: 99%;color: #3388CC">
          <h3 style="text-align: center">定金明细</h3>
          <c:forEach items="${requestScope.djList}" var="dj">
            <p>转账：${fn:substring(dj.zzr, 0, 5)}</p>
            <p>账户：${fn:substring(dj.bankName, fn:length(dj.bankName) - 4, fn:length(dj.bankName))}</p>
            <p>定金：<fmt:formatNumber value="${dj.money}" type="currency"/></p>
            <p style="padding-bottom:8px;border-bottom:dotted #000">到账：<fmt:formatDate value="${dj.indate}" pattern="yyyy-MM-dd"/></p>
          </c:forEach>

          <c:if test="${empty requestScope.djList}">
            <p class="red">系统查无定金明细！</p>
          </c:if>
        </div>

      <!-- 公告信息存在时显示 -->
      <c:if test="${(not empty ggxx) and contract.xsh eq 0}">
        <div class="v-align" style="margin-top:10px">公告信息<c:if test="${ggxx.version gt 1}"><span id="myVersion">(v${ggxx.version})</span></c:if>
          <span style="margin-left: 1em" id="myStatus">
              <c:choose>
                <c:when test="${ggxx.status eq 0}"><span style="color: orange">(待审批中)</span></c:when>
                <c:when test="${ggxx.status eq 1}"><span style="color: green">(审核通过)</span></c:when>
                <c:when test="${ggxx.status eq 2}"><span class="red">(审核不过)</span></c:when>
              </c:choose>
            </span>

          <%--公告人员和录入了公告信息并且是李兆远89/李云523/张龙105--%>
          <c:if test="${(ggxx.status ne 0 ) and isGG and (ggxx.id ne null) and ((gate.ord eq 89) or (gate.ord eq 523) or (gate.ord eq 105) )}">
            <a href="#ggbg" id="bgButton" data-rel="popup" data-position-to="window" data-role="none" style="float:right;margin-right: 10px">变更</a>
          </c:if>
        </div>
        <!-- 公告信息 -->
        <table data-role="table" data-mode="" class="ui-responsive" id="myTable4" style="margin-top:10px">
          <tr>
            <td width="40%">公告型号:</td>
            <td width="60%"><span id="s_ggxh">${ggxx.ggxh}</span></td>
          </tr>
          <tr>
            <td>轴距:</td>
            <td><span id="s_zj">${ggxx.zj}</span></td>
          </tr>
          <tr>
            <td>后悬:</td>
            <td><span id="s_hx">${ggxx.hx}</span></td>
          </tr>
          <tr>
            <td>外形尺寸:</td>
            <td><span id="s_wxcc">${ggxx.wxcc}</span></td>
          </tr>
          <tr>
            <td>整备质量:</td>
            <td><span id="s_zbzl">${ggxx.zbzl}</span></td>
          </tr>
          <tr>
            <td>车架号:</td>
            <td><span id="s_vin">${ggxx.vin}</span></td>
          </tr>
          <tr>
            <td>公告备注:</td>
            <td><span id="s_ggbz">${ggxx.ggbz}<c:if test="${empty ggxx.ggbz}">无</c:if></span></td>
          </tr>
          <tr>
          <td>提交日期:</td>
          <td><span id="s_createDate"><fmt:formatDate value="${ggxx.createDate}" pattern="yyyy-MM-dd HH:mm:ss" /></span></td>
          </tr>
          <tr>
            <td>修改日期:</td>
            <td><span id="s_updateDate"><fmt:formatDate value="${ggxx.updateDate}" pattern="yyyy-MM-dd HH:mm:ss" /><c:if test="${empty ggxx.updateDate}">无</c:if></span></td>
          </tr>
        </table>
      </c:if>

      <c:if test="${fn:length(batchList) > 1}">
        <div class="v-align" style="margin-top:10px">批量单合同信息</div>
        <table data-role="table" data-mode="" class="ui-responsive" id="myTable4" style="margin-top:10px">
          <c:forEach items="${batchList}" var="bacth" varStatus="status">
            <tr>
              <td width="40%">${status.index+1}：${bacth.contractNo}</td>
              <%--<td width="60%">${bacth.contractNo}</td>--%>
            </tr>
          </c:forEach>
        </table>
      </c:if>

      <c:if test="${empty contract}">
        <div>查无资料！</div>
      </c:if>
    </div>
    <!-- 合同列表id隐藏 -->
    <input type="hidden" id="conListId" name="conListId" value="${contract.id}">

    <!-- 审批片段开始 -->
    <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
      <!-- 是审批人并且状态为我的审批 -->
      <c:if test="${isSPR and param.type eq 1}">
        <div class="v-align">合同审批</div>
        <label>审批结果：</label>
        <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
          <label style="margin-left:5px;padding: 1px 8px;">
            <input type="radio" style="font-size: 10px" name="spjg" id="spjg1" value="1" checked val="同意"><span>同意</span></label>
          <label style="margin-left:5px;padding: 1px 8px;">
            <input type="radio" style="font-size: 10px" name="spjg" id="spjg2" value="2"val="否决">
            <span>否决</span>
          </label>
        </fieldset>

        <label>审批意见：</label>
        <textarea rows="1" cols="10" id="remark" name="remark"></textarea>
        <!-- 当前审批流id和合同id -->
        <input type="hidden" id="listId" name="listId" value="${contract.spLid}"/>
        <input type="hidden" id="ord" name="ord" value="${contract.id}"/>
        <input type="hidden" id="name" name="name" value="${contract.spLname}"/>

        <!-- 销售内勤选装团购折扣系数 -->
        <div id="spqy"> <%--审批结果区域 --%>
          <c:if test="${(contract.salesType eq 1) and (contract.version eq 0) and (contract.spLid eq 1)}">
            <label>团购折算系数：<span class="red">（必选）</span></label>
            <select id="tgzs" name="tgzs">
              <option value="1.0">1.0</option>
              <option value="0.9">0.9</option>
              <option value="0.8">0.8</option>
            </select>
          </c:if>

          <%--销服审批修改系数--%>
          <c:if test="${contract.spLid eq 1}">
            <label>提成系数：<span class="red">（必选）</span></label>
            <select id="priceNum" name="priceNum">
              <option value="0">请选择</option>
              <option value="2.5" <c:if test="${contract.priceNum eq 2.5}">selected</c:if>>2.5：加价≥2500元，或返利少返≥2500元</option>
              <option value="2.2" <c:if test="${contract.priceNum eq 2.2}">selected</c:if>>2.2：加价[2000元,2500元)，或返利少返2000元</option>
              <option value="1.9" <c:if test="${contract.priceNum eq 1.9}">selected</c:if>>1.9：价格加价1500元（含）-2000元，或返利少返1500元</option>
              <option value="1.6" <c:if test="${contract.priceNum eq 1.6}">selected</c:if>>1.6：价格加价1000元（含）-1500元，或返利少返1000元</option>
              <option value="1.3" <c:if test="${contract.priceNum eq 1.3}">selected</c:if>>1.3：价格加价500元（含）-1000元，或返利少返500元</option>
              <option value="1.0" <c:if test="${contract.priceNum eq 1.0}">selected</c:if> selected>1.0：不使用权限</option>
              <option value="0.95" <c:if test="${contract.priceNum eq 0.95}">selected</c:if>>0.95：0＜优惠≤500</option>
              <option value="0.90" <c:if test="${contract.priceNum eq 0.90}">selected</c:if>>0.90：500＜优惠≤1000</option>
              <option value="0.85" <c:if test="${contract.priceNum eq 0.85}">selected</c:if>>0.85：1000＜优惠≤1500</option>
              <option value="0.80" <c:if test="${contract.priceNum eq 0.80}">selected</c:if>>0.80：1500＜优惠≤2000</option>
              <option value="0.70" <c:if test="${contract.priceNum eq 0.70}">selected</c:if>>0.70：2000＜优惠≤3000</option>
              <option value="0.50" <c:if test="${contract.priceNum eq 0.50}">selected</c:if>>0.50：优惠＞3000，或申请底价</option>
            </select>
          </c:if>


          <!-- 合同未生成正式版，并且为内勤审批时 -->
          <c:if test="${(contract.version eq 0) and (contract.spLid eq 1)}">
            <!-- 选择车辆类型 -->
            <label>车型：<span class="red">（必选）</span></label>
            <label style="color: red; border: 1px solid #DDDDDD;border-radius:3px;font-size: .8rem;">
              <span style="margin: 2px">挂车样式：${contract.n1}</span><br>
              <span>规格型号：${contract.ggxx}</span><br>
              <span>侧栏板样式：${contract.n12}</span>
            </label>
            <select id="typeId" name="typeId">
              <option value="" class="red">请选择车型</option>
              <c:forEach items="${carTypes}" var="type">
                <option value="${type.id}"><c:out value="${type.name}"/></option>
              </c:forEach>
            </select>
            <label style="color:blue;text-align: center">所选车型提交后无法修改<br><span class="red">请慎重选择！！！</span></label>
          </c:if>

          <label>下级审批人：</label>
          <select id="xjsp" name="xjsp">
            <c:forEach items="${spUsers}" var="spUser">
              <option value="${spUser.spLid}-${spUser.spUid}">${spUser.spName}</option>
              <c:set value="${spUser.spLid}" var="splid"/>
            </c:forEach>
<%--            <option value="">审批阶段-${splid}</option>--%>
            <!-- 新合同到公告审核通过后，可审批通过；变更的合同到生产审核后，可审批通过 -->
            <%--<c:if test="${(contract.version eq 0 and contract.area eq 1280) or (contract.version eq 0 and contract.trans eq 1 and (splid gt 2 or empty splid)) or (contract.version eq 0 and contract.spLid eq 4) or (contract.version gt 0 and contract.spLid eq 5)}">--%>
            <c:if test="${(contract.area eq 1280) or (contract.version eq 0 and contract.trans eq 1 and (splid gt 2 or empty splid)) or (contract.version eq 0 and contract.spLid eq 4) or (contract.version gt 0 and contract.spLid eq 5)}">
              <option value="">所有流程通过</option>
            </c:if>
          </select>
        </div>

        <!-- 如果为公告审批，则显示公告选项并且为新车手续时 -->
        <c:if test="${isGGSP and contract.xsh eq 0 and (contract.gcys ne 11)}">
          <div id="ggdiv">
            <label><span class="red">*</span>公告型号：</label>
            <input type="text" id="ggxh" name="ggxh" value="${ggxx.ggxh}">
            <label><span class="red">*</span>轴距：</label>
            <input type="text" id="zj" name="zj" value="${ggxx.zj}">
            <label><span class="red">*</span>后悬：</label>
            <input type="text" id="hx" name="hx" value="${ggxx.hx}">
            <label><span class="red">*</span>外形尺寸：</label>
            <input type="text" id="wxcc" name="wxcc" value="${ggxx.wxcc}">
            <label><span class="red">*</span>整备质量：</label>
            <input type="text" id="zbzl" name="zbzl" value="${ggxx.zbzl}">
            <label>车架号：</label>
            <input type="text" id="vin" name="vin" value="${ggxx.vin}" placeholder="提车前必须补全">
            <label>公告备注：</label>
            <textarea rows="1" cols="10" id="ggbz" name="ggbz">${ggxx.ggbz}</textarea>
            <!-- 公告id -->
            <input type="hidden" id="ggxxId" name="ggxxId" value="${ggxx.id}">

            <!-- 是否验证公告信息标识 -->
            <input type="hidden" id="checkGgxx" value='1'>
          </div>
        </c:if>

        <div style="text-align: center;margin-top:15px;">
          <a href="#" id="commit" data-role="button" data-ajax="false"
             style="margin:auto;background-color:#3388DC;width:25%">提交</a>
        </div>
      </c:if>
      <div class="v-align" style="margin-top:20px">审批记录</div>
      <table data-role="table" data-mode="" class="ui-responsive" id="myTable2" style="margin-top:5px">
        <c:forEach items="${spDetails}" var="detail">
          <tr>
            <td style="border: 1px solid #DDDDDD">
              <div>
                <div class="ui-grid-a">
                  <div class="ui-block-a" style="width:20%">审批:</div>
                  <div class="ui-block-b" style="width:80%">${detail.spUser}</div>
                </div>
                <div class="ui-grid-a">
                  <div class="ui-block-a" style="width:20%">阶段:</div>
                  <div class="ui-block-b" style="width:80%">${detail.name}</div>
                </div>
                <div class="ui-grid-a">
                  <div class="ui-block-a" style="width:20%">结果:</div>
                  <div class="ui-block-b" style="width:80%">
                    <c:if test="${detail.spjg eq 1}"><span style="color:green">审批通过</span></c:if>
                    <c:if test="${detail.spjg eq 2}"><span class="red">不通过</span></c:if>
                  </div>
                </div>
                <div class="ui-grid-a">
                  <div class="ui-block-a" style="width:20%">时间:</div>
                  <div class="ui-block-b" style="width:80%"><fmt:formatDate value="${detail.date}" pattern="yyyy-MM-dd HH:mm:ss"/></div>
                </div>
                <div class="ui-grid-a">
                  <div class="ui-block-a" style="width:20%">意见:</div>
                  <c:if test="${detail.spjg eq 1}">
                    <div class="ui-block-b" style="width:80%">${detail.remark}</div>
                  </c:if>
                  <c:if test="${detail.spjg eq 2}">
                    <div class="ui-block-b red" style="width:80%;">${detail.remark}</div>
                  </c:if>
                </div>
              </div>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty spDetails}">
          <tr>
            <td>暂无审批记录！</td>
          </tr>
        </c:if>
      </table>
    </div>
    <!-- 审批片段结束-->

<%--      复制段--%>
    <div data-role="panel" id="copyHtPanel" data-display="push" data-position="right" data-position-fixed="true">
      <label style="font-size: 1.2em;font-weight: bold;">合同定金返利：</label>
      <label>销售状态:&nbsp;
        <c:if test="${contract.salesStatus eq 0}">已定</c:if>
        <c:if test="${contract.salesStatus eq 1}"><span class="red">样车</span></c:if>
        <c:if test="${contract.tcStatus eq 1}"><span style="color: #3686CA">(调车)</span></c:if>
      </label>
      <label>可用定金(元):</label>
      <ul id="companyYs" data-role="listview" data-filter="true" data-input="#djFilter" data-autodividers="true" data-inset="true"></ul>

      <label><span class="red">*</span>合同定金(元):&nbsp;&nbsp;<span class="red" id="dxdj"></span></label>
      <input style="text-align:center;" type="number" id="dj" name="dj" placeholder='原合同定金为：<fmt:formatNumber value="${contract.dj}" pattern="##"/>' readonly>
      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户返利(元)：<span class="red" id="cMoney"></span></label>
      <input style="text-align:center;" type="number" id="khfl" name="khfl" hid="hcMoney" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写" value="${contract.khfl}">
      <input style="text-align:center;" type="hidden" id="hcMoney">

      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>个人返利(元)：<span class="red" id="pMoney"></span></label>
      <input style="text-align:center;" type="number" id="grfl" name="grfl" hid="hpMoney" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写" value="${contract.grfl}">
      <input style="text-align:center;" type="hidden" id="hpMoney">

      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>成交价(元)：</label>
      <input style="text-align:center;" type="number" id="cjj" name="cjj" value='<fmt:formatNumber value="${contract.cjj}" pattern="##"/>' readonly>

      <input type="button" id="commitCopy" value="复制合同提交">
    </div>

    <!-- 不为空提示信息 -->
    <a href="#info" id="infoP" data-rel="popup" data-position-to="window" data-role="none"></a>
    <div id="info" data-role="popup">
      <h3>请完善以下数据：</h3>
      <p id="data" style="color:red"></p>
    </div>


    <%--公告修改模块  登录人员是公告并且已经录入了公告信息--%>
    <c:if test="${isGG and (ggxx.id ne null)}">
      <div id="ggbg" data-role="popup">
        <div data-role="header" style="text-align: center">变更公告信息</div>
        <div id="content" data-role="content">
          <label><span class="red">*</span>公告型号：</label>
          <input type="text" id="ggxh" name="ggxh" value="${ggxx.ggxh}">
          <label><span class="red">*</span>轴距：</label>
          <input type="text" id="zj" name="zj" value="${ggxx.zj}">
          <label><span class="red">*</span>后悬：</label>
          <input type="text" id="hx" name="hx" value="${ggxx.hx}">
          <label><span class="red">*</span>外形尺寸：</label>
          <input type="text" id="wxcc" name="wxcc" value="${ggxx.wxcc}">
          <label><span class="red">*</span>整备质量：</label>
          <input type="text" id="zbzl" name="zbzl" value="${ggxx.zbzl}">
          <label>车架号：</label>
          <input type="text" id="vin" name="vin" value="${ggxx.vin}" placeholder="提车前必须补全">
          <label>公告备注：</label>
          <textarea rows="1" cols="10" id="ggbz" name="ggbz">${ggxx.ggbz}</textarea>
          <!-- 公告id -->
          <input type="hidden" id="ggxxId" name="ggxxId" value="${ggxx.id}">
          <!-- 是否验证公告信息标识 -->
          <input type="hidden" id="checkGgxx" value='1'>
        </div>
        <div id="foot" data-role="footer" style="text-align: center">
          <a href="#" id="commitGgbg" data-role="button">提交</a>
        </div>
      </div>
    </c:if>

    <%-- 显示图片区域 --%>
      <c:import url="../common/showImg.jsp"/>
    <%-- 显示图片区域end --%>

    <!-- 页脚b -->
    <div id="footer" data-role="footer" data-position="fixed">
      <div data-role="navbar">
        <ul>
          <li>
            <a href="#overlayPanel" id="sp" data-icon="comment">
              <c:choose>
                <c:when test="${isSPR and param.type eq 1}">审批</c:when>
                <c:otherwise>审批记录</c:otherwise>
              </c:choose>
            </a>
          </li>
          <c:choose>
            <c:when test="${((contract.conStatus ge 1 and contract.status eq -1) or contract.spUid eq -1) and contract.salesUid eq gate.ord}">
              <li>
                <a href="#" id="update" data-icon="gear">变更</a>
                <!-- flag:1 变更 -->
                <input type="hidden" id="flag" name="flag" value="1">
              </li>
            </c:when>
            <c:otherwise>
              <c:if test="${contract.status eq -1 and contract.salesUid eq gate.ord and contract.tcStatus ne 2}">
                <li>
                  <a href="#" id="update" data-icon="gear">修改</a>
                  <!-- flag:2 修改 -->
                  <input type="hidden" id="flag" name="flag" value="2">
                </li>
              </c:if>
              <c:if test="${contract.status eq 1 and contract.salesUid eq gate.ord and contract.tcStatus ne 2}">
                <li>
                  <a href="#" id="update" data-icon="gear">变更</a>
                  <!-- flag:1 变更 -->
                  <input type="hidden" id="flag" name="flag" value="1">
                </li>
              </c:if>
<%--              判断是否可以复制合同--%>
              <c:if test="${contract.conStatus ge 1 and contract.version eq 1 and contract.tempVer eq 1 and contract.salesUid eq gate.ord and contract.count eq 1}">
                <li>
                  <a href="#copyHtPanel" id="copy" data-icon="grid">复制</a>
                </li>
              </c:if>
              <c:if test="${contract.tcStatus eq 2}">
                <li>
                  <a href="#" data-icon="alert" style="color:red;">调车待审中</a>
                </li>
              </c:if>
            </c:otherwise>
          </c:choose>

          <%--<c:if test="${contract.conStatus ge 3 and (not empty role.qualityC or (role.qualityR eq '0' && contract.qualityJd eq 100))}">--%>
          <c:if test="${contract.conStatus ge 3 and (not empty role.qualityC or (role.qualityR eq '0' && contract.qualityJd lt 100))}">
            <li>
              <a href="#" id="quality" data-icon="grid">质检</a>
            </li>
          </c:if>


          <c:if test="${contract.conStatus ge 3 and (not empty role.qualityC or (role.qualityR eq '0' && contract.qualityJd eq 100))}">
          <%--<c:if test="${1==1}">--%>
            <li>
              <a href="#" id="final" data-icon="grid">终检</a>
            </li>
          </c:if>


          <c:if test="${contract.salesUid eq gate.ord}">
            <li>
              <a href="#" id="invoice" data-icon="grid">开票</a>
            </li>
          </c:if>

          <li>
            <a href="#" id="back" data-icon="arrow-l">返回</a>
          </li>
        </ul>
      </div>
    </div>


    <div data-role="panel" id="selectProcessPanel" data-display="push" data-position="right" data-position-fixed="true">
      <!-- 是审批人并且状态为我的审批 -->
      <c:if test="${isSPR and param.type eq 1}">
      <div class="v-align">合同审批</div>
      <label>审批结果：</label>
      <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
        <label style="margin-left:5px;padding: 1px 8px;">
          <input type="radio" style="font-size: 10px" name="spjg" id="spjg1" value="1" checked val="同意"><span>同意</span></label>
        <label style="margin-left:5px;padding: 1px 8px;">
          <input type="radio" style="font-size: 10px" name="spjg" id="spjg2" value="2"val="否决">
          <span>否决</span>
        </label>
      </fieldset>

      <label>审批意见：</label>
      <textarea rows="1" cols="10" id="remark" name="remark"></textarea>
      <!-- 当前审批流id和合同id -->
      <input type="hidden" id="listId" name="listId" value="${contract.spLid}"/>
      <input type="hidden" id="ord" name="ord" value="${contract.id}"/>
      <input type="hidden" id="name" name="name" value="${contract.spLname}"/>
      </c:if>
    </div>
    <!-- 页脚e -->

    <!-- 不为空提示信息 end -->

    <%-- ######回传值##### --%>
      <%--类型--%>
    <input type="hidden" id="type" name="type" value="${param.type}">
    <%--明细状态--%>
    <input type="hidden" id="status" name="status" value="${param.status}">
      <%--合同状态--%>
    <input type="hidden" id="cstatus" name="cstatus" value="${param.cstatus}">
      <%--流水号--%>
    <input type="hidden" id="serNum" name="serNum" value="${param.serNum}">
      <%--合同号--%>
    <input type="hidden" id="contractNo" name="contractNo" value="${param.contractNo}">
    <input type="hidden" id="conNo" name="conNo" value="${contract.contractNo}">
      <%--客户名称--%>
    <input type="hidden" id="companyName" name="companyName" value="${param.companyName}">
      <%--生产进度--%>
    <input type="hidden" id="scjd" name="scjd" value="${param.scjd}">
      <%--合同提交日期b--%>
    <input type="hidden" id="htrqBegin" name="htrqBegin" value="${param.htrqBegin}">
      <%--合同提交日期e--%>
    <input type="hidden" id="htrqEnd" name="htrqEnd" value="${param.htrqEnd}">
      <%--车型id--%>
    <input type="hidden" id="typeId" name="typeId" value="${contract.gcys}">
    <%--    公司id--%>
    <input type="hidden" id="companyId" name="companyId" value="${contract.company}">
    <input type="hidden" id="person" value="${contract.lxrxx}">
    <input type="hidden" id="trans" value="${contract.trans}">
    <input type="hidden" id="gcysName" name="gcysName" value="${contract.n1}">
    <input type="hidden" id="salesStatus" value="${contract.salesStatus}">
    <input type="hidden" id="contractId" name="contractId" value="${contract.contractId}">
    <input type="hidden" id="yxdj" name="yxdj">
    <input type="hidden" id="version" name="version" value="${param.version}">
    <%--最后变更日期b--%>
    <input type="hidden" id="bgrqBegin" name="bgrqBegin" value="${param.bgrqBegin}">
    <%--最后变更日期e--%>
    <input type="hidden" id="bgrqEnd" name="bgrqEnd" value="${param.bgrqEnd}">
    <input type="hidden" id="qualityJd" name="qualityJd" value="${contract.qualityJd}">
    <input type="hidden" id="finalQuality" name="finalQuality" value="${contract.finalQuality}">

    <input type="hidden" id="conLid" name="conLid" value="${contract.id}"/>
    <input type="hidden" id="invId" name="invId" value="${contract.invId}"/>

    <%-- ######回传值##### --%>


    <%--<a href="#page3" data-ajax="true">第二页面</a>--%>
    <%--<div data-role="page" id="page3">--%>
      <%--<div data-role="header">bar</div>--%>
      <%--<div data-role="content">--%>
        <%--<p>Hello World!顶顶顶顶</p>--%>
      <%--</div>--%>
      <%--<div data-role="footer">page footer</div>--%>
    <%--</div>--%>
  </form>
</div>
</body>
</html>