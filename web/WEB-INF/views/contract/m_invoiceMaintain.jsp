<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理-开票申请</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
<link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">
<link rel="stylesheet" href="<c:url value="/css/datebox.css"/>" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/datebox.js'/>"></script>

<style type="text/css">
body {
	font-size: 16px
}

input::-webkit-outer-spin-button,
input::-webkit-inner-spin-button { // chrome
     -webkit-appearance: none;
     appearance: none;
     margin: 0;
}
input::-webkit-inner-spin-button{
      -webkit-appearance:textfield;
}
input[type="number"]{
      -moz-appearance:textfield;
}

</style>
<script type="text/javascript">
	$(function() {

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

    // 初始化日历盒
    $('.datebox').mdater();
		
		$("#home").click(function() {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});

		if ("${msg}") {
		  alert("${msg}");
    }
		
		// 提交
		$("#commit").click(function() {

			// 验证必输项不得为空
			var serId = 0;
			var info = "";
			if ($.trim($("#title").val()) === "") {
				serId++;
				info += spliceInfo(serId, "购买方名称");

			}
      if ($("#appointmentDate").val().trim() === "") {
        serId++;
        info += spliceInfo(serId, "预开票日期"); //serId + "、【客户名称】不能为空！<br>\n"
      }
      if ($("#taxAmount").val().trim() === 0 || $("#taxAmount").val().trim() === "") {
        serId++;
        info += spliceInfo(serId, "开票金额"); // serId + "、【到账日期】不能为空！<br>\n"
      }

      // 显示提示信息
      if (info.length > 0) {
    	  $("#data").html(info);
    	  $("#infoP").click();
      }
      else {
        showLoader();
        // $("#title").val($("#title").val());

        if ($("#id").val() == "") {
          commit2("invoiceMaintain", "createInvoice");
				}
				else {
          commit2("invoiceMaintain", "updateInvoice");
				}
      }
		});

		// 大写显示
		$("#taxAmount").keyup(function () {
			$("#jedx").html(daxie($("#taxAmount").val()));
    });

    // 若taxAmount不为空，显示大写
    if ($("#taxAmount").val() != "") {
      $("#taxAmount").keyup();
    }

		// 如果回传日期不为空，则显示回传日期
		if($("#mydate").val() != "") {
		  $("#indateStr").val($("#mydate").val());
		}
    $('.tqkp').hide();
    // 加载图片
    // getImageIds();
    $('[name="nature"]').change(function () {
      if ($(this).val() == 2) {
        $('.tqkp').show();
      }else {
        $('.tqkp').hide();
      }
    });

    $('#myCustomer').click(function () {
      $('#title').val($('#myCustomer').html());
    });
	});
	// $ end

</script>
</head>
<body>
	<div data-role="page" id="page1">	
		<form id="invoiceMaintain"  data-ajax="false">
		<div data-role="header" data-position="fixed">
			<a href="#myConfirm" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
			<h1>开票申请</h1>
			<a href="#" onclick="backTop()" data-position-to="window"  data-rel="popup" data-icon="arrow-u" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
		</div>
		
    <!-- 提示信息开始 -->
		<div data-role="popup" id="myConfirm" data-dismissible="false" data-transition="slideup" data-overlay-theme="b">
	    <div data-role="header"><h1>温馨提示</h1></div>
	    <div data-role="main" class="ui-content">
				<h3>您确定要返回主页吗？</h3>
				<p style="color:red;float:right;margin-right:20px">若返回，未保存数据会丢失！ </p>
	    </div>
	    <div class="ui-grid-a" style="width: 100%">
	      <div class="ui-block-a" style="width:50%;text-align:center;">
			    <a data-rel="back" class="ui-btn ui-btn-inline ui-corner-all">取消</a>	  			
	      </div>
				<div class="ui-block-b" style="width:50%;text-align:center;">
	        <a id="home" class="ui-btn ui-btn-inline">确定</a>
	      </div>
	    </div>
		</div>
		<!-- 提示信息结束 -->
		
		<a href="#info" id="infoP" data-rel="popup" data-position-to="window" data-role="none"></a>
    <div id="info" data-role="popup">
      <h3>请完善以下数据：</h3>
      <p id="data" style="color:red"></p>
    </div>
			
		<div data-role="main">
			<div class="ui-field-contain">

	      <label style="width:100%;">合同编号：${invoice.contractNo}</label>
	      <label style="width:100%;">挂车样式：${invoice.pname}</label>
        <label style="width:100%;">客户名称：<span id="myCustomer">${invoice.customer}</span></label>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>开票名称：</label>
				<input type="text" id="title" name="title" placeholder="和营业执照一字不差，不能简称/个人身份证名字" value="${invoice.title}">

				<div class="ui-grid-a datebox">
	        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>预开票日期：</label>
        	<input type="text" id="appointmentDate" name="appointmentDate" readonly value='<fmt:formatDate value="${invoice.appointmentDate}" pattern="yyyy-MM-dd"/>'>
				</div>

        <div class="ui-field-contain">
          <label style="margin-top:.8em;width:100%;float: left">办临牌：</label>
          <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
            <label><input type="radio" name="blp" id="blp1" value="1" checked>是</label>
            <label><input type="radio" name="blp" id="blp2" value="2" <c:if test="${invoice.blp eq 2}">checked</c:if>>否</label>
          </fieldset>
        </div>

        <c:if test="${invoice.trans eq 1}">
          <div class="ui-field-contain">
            <label style="margin-top:.8em;width:100%;float: left">开票信息：</label>
            <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
              <label><input type="radio" name="detail" id="detail1" value="1" checked>厢体</label>
              <label><input type="radio" name="detail" id="detail2" value="2" <c:if test="${invoice.detail eq 2}">checked</c:if>>轮胎</label>
              <label><input type="radio" name="detail" id="detail3" value="3" <c:if test="${invoice.detail eq 3}">checked</c:if>>其它</label>
            </fieldset>
          </div>
        </c:if>
        <div class="ui-field-contain">
          <label style="margin-top:.8em;width:100%;float: left">开票性质：</label>
          <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
            <label><input type="radio" name="nature" id="nature1" value="1" checked>正常开票</label>
            <label><input type="radio" name="nature" id="nature2" value="2" <c:if test="${invoice.nature eq 2}">checked</c:if>>提前开票</label>
          </fieldset>
        </div>

        <div class="ui-field-contain tqkp">
          <label style="margin-top:.8em;width:100%;float: left">开票押金：</label>
          <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
            <label><input type="radio" name="deposit" id="deposit1" value="1" checked>有押金</label>
            <label><input type="radio" name="deposit" id="deposit2" value="2" <c:if test="${invoice.deposit eq 2}">checked</c:if>>无押金</label>
          </fieldset>
        </div>

        <label style="margin-top:.8em;width:100%;" class="tqkp">提前开票描述：</label>
        <textarea id="beforeRemark" name="beforeRemark" class="tqkp">${invoice.beforeRemark}</textarea>


        <div class="ui-field-contain">
          <label style="margin-top:.8em;width:100%;float: left">开票类型：</label>
          <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
            <label><input type="radio" name="type1" id="type11" value="1" checked>机动车销售统一发票-上户票</label>
            <label><input type="radio" name="type1" id="type12" value="2" <c:if test="${invoice.type1 eq 2}">checked</c:if>>山东增值税专用发票-增值税</label>
          </fieldset>
        </div>

        <label style="margin:.8em 0;width:100%;"><span class="red">*</span>定金额：
          <span style="color: #b31a06;font-weight:bold"><fmt:formatNumber value="${invoice.dj}" type="currency"/></span></label>
        <label style="margin:.8em 0;width:100%;"><span class="red">*</span>成交价：&nbsp;&nbsp;<span id="" style="color: #b31a06;font-weight:bold"><fmt:formatNumber value="${invoice.cjj}" type="currency"/></span></label>
        <label style="margin:.8em 0;width:100%;"><span class="red">*</span>开票金额：<span id="jedx" style="color: #b31a06;font-weight:bold"></span></label>
        <input type="number" id="taxAmount" name="taxAmount" onkeydown="if(value.length>7) value=value.slice(0,7)" placeholder="人民币" onkeyup="zzs(this)"
               value='<fmt:formatNumber value="${invoice.taxAmount}"  pattern="##"/>'>

        <div class="ui-field-contain">
          <label style="margin-top:.8em;width:100%;float: left">证件交接方式：</label>
          <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
            <label><input type="radio" name="handover" id="handover1" value="1" checked>邮寄合格证</label>
            <label><input type="radio" name="handover" id="handover2" value="2" <c:if test="${invoice.handover eq 2}">checked</c:if>>客户带走</label>
            <label><input type="radio" name="handover" id="handover3" value="3" <c:if test="${invoice.handover eq 3}">checked</c:if>>其它</label>
          </fieldset>
        </div>


        <label style="margin-top:.8em;width:100%;">邮寄地址：</label>
        <textarea id="address" name="address">${invoice.address}</textarea>

        <label style="margin-top:.8em;width:100%;">备注信息：</label>
        <textarea id="remark" name="remark" placeholder="填写开票信息和选项中的备注信息">${invoice.remark}</textarea>

        <%--<label style="margin-top:.8em;width:100%;">客服备注信息：</label>--%>
        <%--<textarea id="remark" name="remark" placeholder="开票完成后">${""}</textarea>--%>

        <%--日期变更事件--%>
        <%--<script type="text/javascript">
          document.getElementById("appointmentDate").onchange = function() {
            var appointmentDate = $("#appointmentDate").val();
            if (appointmentDate == '') {
              $("#data").html('1、请选择【到账日期】！');
              $("#infoP").click();
            }
            else {
              $("#title").val($("#title").val()+appointmentDate.replace(/-/g, ''));
            }
          }
        </script>--%>
        <label style="margin-top:.8em;width:100%;color: #f365a6">上传营业执照或身份证信息</label>
				<%--上传图片组件--%>
				<c:import url="../common/uploadImg.jsp"/>
				<%--上传图片组件结束--%>

				<a style="margin-top:.8em;" href="#" id="commit"  data-role="button" data-ajax="false">提交</a>
			  <div style="height:20px;"></div>
	    </div>
      <label style="width:100%;color: #f365a6">注意：<br>
        1、提前开票一定注意告知客户，发票一旦开出，就不能再办理临牌。<br>
        2、开票人名称一定要准确，个人上户票一定问清楚是个体工商户还是个人名字的上户票。</label>
	  </div>

			<%--用于带出图片--%>
			<input type="hidden" id="funId" value="${invoice.id}">
			<%--开票id--%>
			<input type="hidden" id="id" name="id" value="${invoice.id}">
			<input type="hidden" id="contractId" name="contractId" value="${invoice.contractId}">
	</form>

 </div>
</body>
</html>