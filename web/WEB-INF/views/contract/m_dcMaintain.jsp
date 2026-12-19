<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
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
<script type="text/javascript" src="<c:url value='/js/oa/contract.js?v=240516'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/oa/contract/contractBg.js?v=240522'/>"></script>
<style type="text/css">
body {
	font-size: 16px
}

.ysInput {
	width: 4em;
	float: right;
  border: #DDDDDD .0625em solid;
  border-radius: .5em;
  text-align: right;
}

.red {
	color: red
}

/*文本居中*/
.tc {text-align:center;}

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

    // $("#adoil").attr("checked","checked");

	  // 预提日期初始化日历盒
	  $('.ccrq').mdater();
	  // daxie();

	  // 若明细id不为空，说明是修改，则隐藏相应的内容
    if ($('#conListId').val() != '') {
      $('.createDc').remove();
      // 标准价的change事件删除
      $('#price').off('change');
      // 相关价格、金额设为只读
      $('.xgdc').attr('readonly', true);
    }

	  //判断预提日期是否为空
    if ($('#htrq').val() != '') {
      $('#htrqStr').val($('#htrq').val());
    }else {
      // 合同日期初始化日历盒
      $('.htrq').mdater();
    }

    // 是否起拱选择
    if  ($('#sfqg').val() != '') {
      $('[name="sfqg"]').each(function () {
        if ($(this).val() == $('#sfqg').val()) { $(this).attr("checked", true); }
      });
    }

    // 销售方式选择
    if  ($('#salesType').val() != '') {
      $('[name="salesType"]').each(function () {
        if ($(this).val() == $('#salesType').val()) { $(this).attr("checked", true); }
      });
    }

    // 是否活运选择
    if  ($('#sfhy').val() != '') {
      $('[name="sfhy"]').each(function () {
        if ($(this).val() == $('#sfhy').val()) { $(this).attr("checked", true); }
      });
    }
    // 销售状态选择
    if  ($('#salesStatus').val() != '') {
      $('[name="salesStatus"]').each(function () {
        if ($(this).val() == $('#salesStatus').val()) { $(this).attr("checked", true); }
      });
    }

		$('.guige').change(function() {
			$('#ggxxText').html($('#lang').val()+"*"+$('#wide').val()+"*"+$('#high').val());
			$('#ggxx').val($('#ggxxText').html());
		});
      // 提交
      $("#commit").click(function() {

				if ($('#flag').val() == 1) {
					// 生成变更数据
					geBgzc();
				}

        // 已选定金统计的数据
        var yxdj = $("#yxdj");
        // 清空数据
        yxdj.val('');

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

        // 验证必输项不得为空
        var serId = 0;
        var info = "";
        var myFlag = $('#flag').val(); // 若状态=2，则为修改

        // 修改时不验证
        if (myFlag == 0) {
          // 销售区域
          if ($.trim($("#aid").val()) == "") {
            //serId++;
            info += validateInfo(++serId, '销售区域'); // serId + "、【销售区域】不能为空！<br>\n"
          }
          // 客户名称
          if ($("#company").val() == "") {
            info += validateInfo(++serId, '客户名称');
          }
          // 联系人
          if ($("#person").val() == "") {
            info += validateInfo(++serId, '联系人');
          }
        }

        // 合同日期
        if ($.trim($("#htrqStr").val()) == "") {
          info += validateInfo(++serId, '合同日期');
        }
        // 预提日期
        if ($("#ccrqStr").val().trim() == "") {
          // serId++;
          info += validateInfo(++serId, '预提日期');
        }
        // 牵引车
        if ($("#qyc").val().trim() == "") {
          info += validateInfo(++serId, '牵引车');
        }
        // 公告型号
        if ($("#ggxh").val().trim() == "") {
          info += validateInfo(++serId, '公告型号');
        }
        // 车架号
        if ($("#vin").val().trim() == "") {
          info += validateInfo(++serId, '车架号');
        }
        // 规格型号
        if ($("#ggxx").val().trim() == "") {
          info += validateInfo(++serId, '规格型号');
        }
        // 车厢内尺寸
        if ($("#clbbz").val().trim() == "") {
          info += validateInfo(++serId, '车厢内尺寸');
        }
        // 栏板高度
        if ($("#lbgd").val().trim() == "") {
          info += validateInfo(++serId, '栏板高度');
        }
        // 立柱高度
        if ($("#lzgd").val().trim() == "") {
          info += validateInfo(++serId, '立柱高度');
        }
        //  区域标准
        if ($("#qybz").val().trim() == "") {
          info += validateInfo(++serId, '区域标准');
        }
        // 标准单价
        if ($("#price").val().trim() == "") {
          info += validateInfo(++serId, '标准单价');
        }

        // 成交单价不小于零
        if (($("#cjj").val().trim() == "") || (Number($("#cjj").val().trim()) <= 0)) {
          info += validateInfo(++serId, '成交单价');
        }
        // 如果销售状态为已定（0）, 则定金必须大于零
        if ($("[name='salesStatus']:checked").val() == '0' && Number($("#dj").val()) == 0) {
          info += validateInfo(++serId, '定金');
        }
        var salesStatus = $('input[name="salesStatus"]:checked').val();
        if (salesStatus === '0' && $('#count').val() > 1) {
          serId++;
          info += serId + "、【非样车不能下批量单】！<br>\n"
        }
        if (myFlag == 0) {
          if (Number($("#khfl").val().trim()) > Number($("#hcMoney").val().trim())) {
            info += validateInfo(++serId, '客户返利', '返利不能大于备案');
          }
          if (Number($("#grfl").val().trim()) > Number($("#hpMoney").val().trim())) {
            info += validateInfo(++serId, '个人返利', '返利不能大于备案');
          }
        }

				$('[name="bzList"]').each(function(i) {
					$(this).val($.trim($(this).val()));
					console.log("价格："+$('[name="cpriceList"]').eq(i).val());
					if ($(this).val() == '' && $('[name="cpriceList"]').eq(i).val() != 0) {
						serId++;
						info += spliceInfo(serId, '差价'+$('[name="cpriceList"]').eq(i).val()+'元', '备注为空不允许填差价')
					}
				});

        // 显示提示信息
        if (info.length > 0) {
          $("#data").html(info);
          $("#infoP").click();
        }
        else {
          showLoader();
          commit2("contract", (myFlag == 0) ? "createNewStand" : "updateHt");
        }
      });

    if ($('#conListId').val() != '') {
      // $('#pack').change();
      // addDefault("pack", $('#pack').val(), 1);
      // 分解规格型号
      if ($('#ggxx').val().length > 0) {
        var data = ($('#ggxx').val()).split("*");
        $('#lang').val(data[0]);
        $('#wide').val(data[1]);
        $('#high').val(data[2]);
      }
    }
  });

</script>
</head>
<body>
	<div data-role="page" id="page1">	
		<form id="contract"  data-ajax="false">
      <div data-role="header" data-position="fixed">
        <a href="#myConfirm" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
        <h1>车单车合同</h1>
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
	      <label style="width:100%;">销售区域：${detail.areaName}</label>
			  <select id="aid" name="aid" class="createDc">
					<c:if test="${not empty ywqy}">
	          <c:forEach items="${ywqy}" var="yw">
	            <option value="${yw.aid}">${yw.qy}</option>
	          </c:forEach>
	        </c:if>
			  </select>
			  
			  <label style="margin-top:.8em;width:100%;">销售人员：${detail.salesUser}</label>
			  <select id="salesUid" name="salesUid" class="createDc">
			    <option value="${user.ord}">${user.name}</option> 
			  </select>

				<div class="ui-grid-a">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户名称：${detail.companyName}</label>
					<div class="ui-block-a createDc" style="width:85%">
						<input type="text" name="companyName" id="companyName" readonly placeholder="点击右侧查询按钮选择客户">
						<input type='hidden' id="company" name="company">
					</div>
					<div class="ui-block-b createDc" style="width:15%">
						<a href="#overlayPanel" data-role="button" data-icon="search" data-iconpos="notext"></a>
					</div>
				</div>

				<a href="#mypop" id="showm" style="display:none;" data-rel="popup" data-position-to="#person"></a>
				<div data-role="popup" id="mypop" class="ui-content" data-arrow="t">
					<p style="color:red">请选择联系人！</p>
				</div>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>联系人：${detail.lxrxx} </label>
				<select id="person" name="person" class="createDc"><option value=''>请选择</option></select>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户类型：<span class="red">(自动带出，根据实际情况变更)</span></label>
				<select id="customerType" name="customerType" class="createDc red" onchange="customerTypeChange()">
					<option value='1'>公司</option>
					<option value='2'>个人</option>
				</select>
				<input type="hidden" id="customerTypeHid">
<%--				<a style="margin-top: .5em; float: right;margin-right: .2em" href="#djPanel" data-role="button" class="createDc">查看客户定金</a>--%>
				<a style="margin-top: .5em;" href="#djPanel" data-role="button" class="createDc">查看客户定金</a>
				<label style="margin-top:.8em;width:100%;">个人客户：</label>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width: 25%">
						<input type="text" name="khmc" id="khmc" placeholder="客户名" value="${detail.khmc}" lname="客户名称" autocomplete="off">
					</div>
					<div class="ui-block-b" style="margin-left: 5px;width: 70%">
						<input type="text" name="khdh" id="khdh" maxlength="11" placeholder="电话" value="${detail.khdh}" lname='客户电话' autocomplete="off">
					</div>
				</div>

				<div data-role="popup" id="popupView" class="ui-content" data-overlay-theme="b" data-position-to="window" data-dismissible="true">
					<p>请输入工期天数：</p>
					<input id="limitDay" type="text" placeholder="正整数">
					<div class="ui-grid-a">
						<div class="ui-block-a" style="width: 48%">
							<a href='#' data-rel="back" class="ui-btn">取消</a>
						</div>
						<div class="ui-block-b" style="margin-left: 5px;width: 48%">
							<a href='#' onclick="calCcDate()" class="ui-btn">确定</a>
						</div>
					</div>
				</div>
				<div class="ui-grid-a datebox htrq">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>合同日期：</label>
					<input type="text" id="htrqStr" name="htrqStr" readonly value="${currentDate}">
        </div>
				<a href="#popupView" data-rel="popup" data-transition="flip" class="ui-btn ui-corner-all" style="color: blue">计算预提日期</a>

				<div class="ui-grid-a datebox ccrq">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>预提日期：</label>
					<input type="text" id="ccrqStr" name="ccrqStr" readonly lname="预提日期：" value='<fmt:formatDate value="${detail.ccrq}" pattern="yyyy-MM-dd"/>'>
				</div>

				<!-- 客户列表开始 -->
				<div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
					<h2>我的客户</h2>
					<div class="ui-filterable">
						<input id="myFilter" data-type="search" placeholder="根据名称搜索..">
					</div>

					<ul data-role="listview" data-filter="true" data-input="#myFilter" data-autodividers="true" data-inset="true">
						<c:forEach items="${requestScope.customers}" var="customer">
							<li>
								<a href="#" onclick="comClick(this);" id="${customer.ord}" sort="${customer.sort2}">${customer.name}</a>
							</li>
						</c:forEach>
					</ul>
					<c:if test="${empty requestScope.customers}">
						<div>查无资料！<p style="color:red;font-weight:bold;">请到ERP中添加客户信息！</p></div>
					</c:if>
				</div>
				<!-- 客户列表结束-->

				<%--客户可用定金--%>
				<div data-role="panel" id="djPanel" class="createDc" data-display="push" data-position="right" data-position-fixed="true">
					<div style="border: .1em #DDDDDD solid;border-radius: .3em;padding: 0em .3em">
						<p>已选：<span style="color: #3388CC" id="yxje">0</span><span style="color: #3388CC">元</span></p>
						<p>大写：<span style="color: #3388CC" id="dxdj"></span></p>

						<p style="font-size: .8em;color: red">定金一旦提交不可修改，请慎重选择!</p>
					</div>
					<div class="ui-filterable">
						<input id="djFilter" data-type="search" placeholder="根据转账人搜索..">
					</div>
					<ul id="companyYs" data-role="listview" data-filter="true" data-input="#djFilter" data-autodividers="true" data-inset="true"></ul>
					<a href="#" id="djClose" class="ui-btn">关闭</a>
				</div>

				<%--已选定金--%>
				<input type="hidden" id="yxdj" name="yxdj">
				<%--客户可用定金 end--%>


        <%--客户列表panel--%>
		    <%--<c:import url="../common/companyPanel.jsp"/>--%>
		    <%--<c:import url="../common/htHead1.jsp"/>--%>

	      <div data-role="content" style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:16px;">车辆配置信息</div>

        <label style="margin-top:.8em;width:100%;">销售方式：</label>
        <fieldset style="margin-left: 10px" data-role="controlgroup" data-type="horizontal">
          <label><input type="radio" name="salesType" id="salesType0" value="0" lname="销售方式：" checked="checked">零售</label>
          <label><input type="radio" name="salesType" id="salesType1" value="1" lname="销售方式：" <c:if test="${detail.salesType eq 1}">checked="checked"</c:if>>团购</label>
          <label><input type="radio" name="salesType" id="salesType2" value="2" lname="销售方式：" <c:if test="${detail.salesType eq 2}">checked="checked"</c:if>>转介绍</label>
        </fieldset>

        <label style="margin-top:.8em;width:100%;">是否活运：</label>
        <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
          <label><input type="radio" name="sfhy" id="sfhy1" value="0" lname="是否活运：" <c:if test="${detail.sfhy eq 0}">checked="checked"</c:if>>是</label>
          <label><input type="radio" name="sfhy" id="sfhy2" value="1" lname="是否活运：" <c:if test="${detail.sfhy eq 1}">checked="checked"</c:if> <c:if test="${empty detail.sfhy}">checked="checked"</c:if>>否</label>
        </fieldset>

        <label style="margin-top:.8em;width:100%;">销售状态：
          <c:choose>
            <c:when test="${detail.salesStatus eq 1}">样车</c:when>
            <c:when test="${detail.salesStatus eq 0}">已定</c:when>
          </c:choose>
        </label>
        <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal" class="createDc">
          <label><input type="radio" name="salesStatus" id="salesStatus1" lname="销售状态：" value="1">样车</label>
          <label><input type="radio" name="salesStatus" id="salesStatus0" lname="销售状态：" value="0" checked="checked">已定</label>
        </fieldset>


        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>牵引车：</label>
        <input type="text" name="qyc" id="qyc" placeholder="牵引车型号" lname="牵引车：" value="${detail.qyc}" autocomplete="off">
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>车型：</label>
	      <select style="margin-left:.8em" id="gcys" name="gcys" lname="：">
          <option value="11">单车</option>
	      </select>

				<label style="margin-top:.8em;width:100%;color: #bd2130">结算方式：</label>
				<fieldset style="margin-left: 10px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="jsType" id="jsType0" value="1">001开</label>
					<label><input type="radio" name="jsType" id="jsType1" value="2" checked="checked">002否</label>
				</fieldset>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>公告型号：</label>
        <input type="text" style="text-align: center;" id="ggxh" name="ggxh" lname="公告型号：" value="${detail.ggxh}" autocomplete="off">

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>车架号：</label>
        <input type="text" style="text-align: center;" id="vin" name="vin" lname="车架号：" value="${detail.vin}" autocomplete="off">

				<c:choose>
					<c:when test="${not empty detail.ggxx}">
						<label style="margin-top:.8em;width:100%;"><span class="red">*</span>规格型号：</label>
						<input type="text" style="text-align: center;" id="ggxx" name="ggxx" placeholder="长*宽*高" lname="规格型号：" autocomplete="off" value="${detail.ggxx}">
					</c:when>
					<c:otherwise>
						<label style="margin-top:.8em;width:100%;"><span class="red">*</span>规格型号：<span class="red" id="ggxxText"><c:out value="${detail.ggxx}" default="（只需填数字）"/></span></label>
						<input type="hidden" style="text-align: center;" id="ggxx" name="ggxx" placeholder="长*宽*高" value="${detail.ggxx}">
						<div class="ui-grid-a">
							<div class="ui-block-a" style="width: 25%">
								<input type="number" class="guige" id="lang" placeholder="长(mm)" lname="：" value="${detail.khmc}">
							</div>
							<div class="ui-block-b" style="margin-left: 5px;width: 25%">
								<input type="number" class="guige" id="wide" maxlength="11" placeholder="宽(mm)" lname="：" value="${detail.khdh}">
							</div>
							<div class="ui-block-c" style="margin-left: 5px;width: 25%">
								<input type="number" class="guige" id="high" maxlength="11" placeholder="高(mm)" lname="：" value="${detail.khdh}">
							</div>
						</div>
					</c:otherwise>
				</c:choose>

				<label style="margin-top:.8em;width:100%;">车厢颜色：</label>
				<select id="cxys" name="cxys" lname="车厢颜色：">
	        <c:if test="${not empty options.f2}">
	          <c:forEach items="${options.f2}" var="cxys">
	            <option value="${cxys.id}" <c:if test="${detail.cxys eq cxys.id}">selected</c:if>>${cxys.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>

				<label style="margin-top:.8em;width:100%;">底盘颜色：</label>
				<select id="dlys" name="dlys" lname="底盘颜色：">
					<c:if test="${not empty options.f29}">
						<c:forEach items="${options.f29}" var="dlys">
							<option value="${dlys.id}" <c:if test="${detail.dlys eq dlys.id}">selected</c:if>>${dlys.pname}</option>
						</c:forEach>
					</c:if>
				</select>
				<input type="hidden" name="qm" value="601">
				<input type="hidden" name="pack" value="定制版">
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>数量：</label>
	      <input type="number" style="text-align:center;" id="count" lname="数量：" name="count" value="1" placeholder="台数">

        <label style="margin-top:.8em;width:100%;">副梁：</label>
        <select id="fl" name="fl" lname="副梁：">
          <c:if test="${not empty options.f31}">
            <c:forEach items="${options.f31}" var="fl">
              <option value="${fl.id}" <c:if test="${detail.fl eq fl.id}">selected</c:if>>${fl.pname}</option>
            </c:forEach>
          </c:if>
        </select>

	      <label style="margin-top:.8em;width:100%;">横梁：</label>
	      <select id="gcl" name="gcl" lname="横梁：">
	        <c:if test="${not empty options.f8}">
	          <c:forEach items="${options.f8}" var="gcl">
	            <option value="${gcl.id}" <c:if test="${detail.gcl eq gcl.id}">selected</c:if>>${gcl.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">横梁备注：</label>
	      <input type="text" style="text-align:center;" maxlength="10" id="gclbz" name="gclbz" lname="横梁备注：" value="${detail.gclbz}" placeholder="选填" autocomplete="off">
	
	      <label style="margin-top:.8em;width:100%;">边梁：</label>
	      <select id="bl" name="bl" lname="边梁：">
	        <c:if test="${not empty options.f9}">
	          <c:forEach items="${options.f9}" var="bl">
	            <option value="${bl.id}" <c:if test="${detail.bl eq bl.id}">selected</c:if>>${bl.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">防水槽：</label>
	      <select id="fsc" name="fsc" lname="防水槽：">
          <c:if test="${not empty options.f26}">
            <c:forEach items="${options.f26}" var="fsc">
              <option value="${fsc.id}" <c:if test="${detail.fsc eq fsc.id}">selected</c:if>>${fsc.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <%--<label style="margin-top:.8em;width:100%;">车厢外尺寸：</label>--%>
        <%--<input type="text" id="cxwcc" name="cxwcc" placeholder="长*宽*高">--%>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>车厢内尺寸：</label>
        <input type="text" id="clbbz" name="clbbz" placeholder="长*宽*高" lname="车厢内尺寸：" value="${detail.clbbz}" autocomplete="off">
	      
	      <label style="margin-top:.8em;width:100%;">车厢外尺寸：</label>
	      <select id="cxcc" name="cxcc">
	        <c:if test="${not empty options.f25}">
	          <c:forEach items="${options.f25}" var="cxcc">
	            <option value="${cxcc.id}" <c:if test="${detail.cxcc eq cxcc.id}">selected</c:if>>${cxcc.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">方管：</label>
	      <select id="fg" name="fg" lname="方管：">
	        <c:if test="${not empty options.f10}">
	          <c:forEach items="${options.f10}" var="fg">
	            <option value="${fg.id}" <c:if test="${detail.fg eq fg.id}">selected</c:if>>${fg.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">车厢底板：</label>
	      <select id="cxdb" name="cxdb" lname="车厢底板：">
	        <c:if test="${not empty options.f11}">
	          <c:forEach items="${options.f11}" var="cxdb">
	            <option value="${cxdb.id}" <c:if test="${detail.cxdb eq cxdb.id}">selected</c:if>>${cxdb.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">车厢底板备注：</label>
	      <input type="text" style="text-align: center;" name="cxdbbz" id="cxdbbz" lname="车厢底板备注：" maxlength="10" placeholder="备注(不超10个字)" value="${detail.cxdbbz}" autocomplete="off">


        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>栏板高度：</label>
        <input type="text" style="text-align: center;" name="lbgd" id="lbgd" maxlength="10" lname="栏板高度：" placeholder="mm" value="${detail.lbgd}" autocomplete="off">

        <label style="margin-top:.8em;width:100%;">花栏样式：</label>
	      <select id="clbys" name="clbys" lname="花栏样式：">
	        <c:if test="${not empty options.f12}">
	          <c:forEach items="${options.f12}" var="clbys">
	            <option value="${clbys.id}" <c:if test="${detail.clbys eq clbys.id}">selected</c:if>>${clbys.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>

	      <label style="margin-top:.8em;width:100%;">后门样式：</label>
	      <select id="hmys" name="hmys" lname="后门样式：">
	        <c:if test="${not empty options.f13}">
	          <c:forEach items="${options.f13}" var="hmys">
	            <option value="${hmys.id}" <c:if test="${detail.hmys eq hmys.id}">selected</c:if>>${hmys.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>

        <label style="margin-top:.8em;width:100%;">篷杆数量：</label>
        <input type="number" style="text-align: center;" name="pgsl" id="pgsl" onkeyup="zzs(this)" lname="篷杆数量：" onafterpaste="zzs(this)" placeholder="数量" value="${detail.pgsl}">

	      <label style="margin-top:.8em;width:100%;;"><span style="color: #FF0000">开篷杆孔/侧：</span></label>
        <input type="text" style="text-align: center;" name="pgksl" id="pgksl" placeholder="开孔数（可备注）" lname="开篷杆孔/侧：" value="${detail.pgksl}" autocomplete="off">

	      <label style="margin-top:.8em;width:100%;">爬梯：</label>
	      <select id="pt" name="pt" lname="爬梯：">
          <c:if test="${not empty options.f27}">
            <c:forEach items="${options.f27}" var="pt">
              <option value="${pt.id}" <c:if test="${detail.pt eq pt.id}">selected</c:if>>${pt.pname}</option>
            </c:forEach>
          </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">小框：</label>
	      <select id="xk" name="xk" lname="小框：">
	        <c:if test="${not empty options.f24}">
	          <c:forEach items="${options.f24}" var="xk">
	            <option value="${xk.id}" <c:if test="${detail.xk eq xk.id}">selected</c:if>>${xk.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
        
	      <label style="margin-top:.8em;width:100%;">紧绳器：</label>
	      <input type="text" style="text-align: center;" name="jsq" id="jsq" lname="紧绳器：" placeholder="可备注" value="${detail.jsq}" autocomplete="off">
	      
	      <label style="margin-top:.8em;width:100%;">工具箱左：</label>
	      <select id="gjxz" name="gjxz" lname="工具箱左：">
	        <c:if test="${not empty options.f14}">
	          <c:forEach items="${options.f14}" var="gjxz">
	            <option value="${gjxz.id}" <c:if test="${detail.gjxz eq gjxz.id}">selected</c:if>>${gjxz.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>

        <label style="margin-top:.8em;width:100%;">工具箱右：</label>
        <select id="gjxy" name="gjxy" lname="工具箱右：">
          <c:if test="${not empty options.f15}">
            <c:forEach items="${options.f15}" var="gjxy">
              <option value="${gjxy.id}" <c:if test="${detail.gjxy eq gjxy.id}">selected</c:if>>${gjxy.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;">是否起拱：</label>
        <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
          <label><input type="radio" name="sfqg" id="sfqg1" value="1" lname="是否起拱：" <c:if test="${detail.sfqg eq 1}">checked="checked"</c:if>>是</label>
          <label><input type="radio" name="sfqg" id="sfqg2" value="2" lname="是否起拱：" <c:if test="${detail.sfqg eq 2}">checked="checked"</c:if><c:if test="${empty detail.sfqg}">checked="checked"</c:if>>否</label>
        </fieldset>

        <label style="margin-top:.8em;width:100%;">帽罩样式：</label>
        <select id="mzys" name="mzys" lname="帽罩样式：">
          <c:if test="${not empty options.f30}">
            <c:forEach items="${options.f30}" var="mzys">
              <option value="${mzys.id}" <c:if test="${detail.mzys eq mzys.id }">selected</c:if>>${mzys.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>立柱高度：</label>
        <input type="text" style="text-align: center;" name="lzgd" id="lzgd" maxlength="5" lname="立柱高度：" placeholder="mm" value="${detail.lzgd}" autocomplete="off">

        <label style="margin-top:.8em;width:100%;"><span style="color: #FF0000">是否加油：</span></label>
        <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
          <label><input type="radio" name="adoil" id="adoil1" value="1" lname="是否加油：" checked="checked">是</label>
          <label><input type="radio" name="adoil" id="adoil2" value="2" lname="是否加油：" <c:if test="${detail.adoil eq 2}">checked="checked"</c:if>>否</label>
        </fieldset>

	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>区域标准：</label>
	      <input type="text" id="qybz" name="qybz" placeholder="必须带区域/厂标除外" lname="区域标准：" value="${detail.qybz}">

				<div data-role="content" style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:18px;padding:8px">价格及选配</div>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>标准单价(元)：</label>
				<input type="number" style="text-align:center;" id="price" name="price" placeholder="请输入单价" onkeyup="zzs(this)" onafterpaste="zzs(this)" value='<fmt:formatNumber value="${detail.price}" pattern="##"/>'>

				<label style="margin-top:.8em;width:100%;">加配价(元)：</label>
				<input style="text-align:center;" type="number" id="jpj" name="jpj" placeholder="填写下面[其它选装项]的加配价后自动计算" readonly value='<fmt:formatNumber value="${detail.jpj}" pattern="##"/>'>

				<label style="margin-top:.8em;width:100%;">优惠价(元)：</label>
				<input style="text-align:center;" type="number" class="xgdc" id="yhj" name="yhj" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写" value='<fmt:formatNumber value="${detail.yhj}" pattern="##"/>'>

				<%--<label style="margin-top:.8em;width:100%;">运费(元)：</label>--%>
				<%--<input style="text-align:center;" type="number" id="yf" name="yf" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写">--%>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>成交价(元)：</label>
				<input style="text-align:center;" type="number" id="cjj" name="cjj" placeholder="标准单价+加配价-优惠价+运费(自动计算)" readonly value='<fmt:formatNumber value="${detail.cjj}" pattern="##"/>'>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>定金(元)：</label>
				<%--<input style="text-align:center;" type="number" id="dj" name="dj" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="定金(元)">
        onclick="$('#djPanel').panel('open')"--%>
				<input style="text-align:center;" type="number" class="xgdc" id="dj" name="dj" readonly placeholder="样车不用填" onclick="$('#djPanel').panel('open')" value='<fmt:formatNumber value="${detail.dj}" pattern="##"/>'>

				<label style="margin-top:.8em;width:100%;">客户返利(元)：<span class="red" id="cMoney"></span></label>
				<input style="text-align:center;" type="number" class="xgdc" id="khfl" name="khfl" onkeyup="zzs(this)" readonly onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写" value="${detail.khfl}">
				<input style="text-align:center;" type="hidden" id="hcMoney">

				<label style="margin-top:.8em;width:100%;">个人返利(元)：<span class="red" id="pMoney"></span></label>
				<input style="text-align:center;" type="number" class="xgdc" id="grfl" name="grfl" onkeyup="zzs(this)" readonly onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写" value="${detail.grfl}">
				<input style="text-align:center;" type="hidden" id="hpMoney">

				<label style="margin-top:.8em;width:100%;">其它选装项：</label>
				<%--				变更时，显示其它选装项和变更项目--%>
				<c:if test="${flag eq 1}">
					<div class="ui-grid-c">
						<table data-role="table" data-mode="" class="ui-responsive" id="myTable2">
							<tr>
								<td width="18%">其它<br>选装：</td>
								<td width="82%">
								<textarea id="bz" style="width: 100%;margin: 0 auto" readonly="readonly">${conBg.qtxz}</textarea>
								</td>
							</tr>
							<c:if test="${not empty conBg.bgjl}">
								<tr>
									<td>变更<br>记录：</td>
									<td>
										<textarea id="bgqtjl" style="width: 100%;margin: 0 auto" readonly="readonly">${conBg.bgjl}</textarea>
									</td>
								</tr>
							</c:if>
							<c:if test="${not empty conBg.bgxz}">
								<tr>
									<td style="color:red">变更<br>选装:</td>
									<td>
										<textarea id="bgxz" style="width: 100%;margin: 0 auto;color:red" readonly="readonly">${conBg.bgxz}</textarea>
										<p style="color:blue">请重新选择或新增变更项目，以上【红色字体】内容将被完全覆盖！</p>
									</td>
								</tr>
							</c:if>
						</table>
					</div>
				</c:if>
				<script type="text/javascript">
          $(function() {

            $.fn.selectRange = function(start, end) {
              return this.each(function() {
                if (this.setSelectionRange) {
                  this.focus();
                  this.setSelectionRange(start, end);
                } else if (this.createTextRange) {
                  var range = this.createTextRange();
                  range.collapse(true);
                  range.moveEnd('character', end);
                  range.moveStart('character', start);
                  range.select();
                }
              });
            };

            var bgxzListLength = ${fn:length(conBg.bgxzList)};
            var ser = (bgxzListLength != '') ? (Number(bgxzListLength) + 1) : 2;
            // 动态添加备注信息
            $("#addBz").click(function() {
              $("#qtxz").append(
                '<div data-role="content" class="ui-grid-a">' +
                '<div class="ui-block-a" style="width: 80%;padding-left:0">' +
                '<textarea rows="1" cols="50" id="bz'+ser+'" name="bzList" placeholder="不用写序号，系统自动生成"></textarea>' +
                '</div>' +
                '<div class="ui-block-b" style="width:18%;float:right">' +
                '<input type="number" id="cprice'+ser+'" name="cpriceList" class="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">' +
                '</div>' +
                '</div>'
              ).trigger("create");
              // 文字后焦点
              // $("#bz"+ser).selectRange(3,5);
							$("#bz"+ser).focus();
              ser++;
            });
          });
				</script>

        <div id="qtxz" data-role="content">
          <c:set var="serNumb" value="1" />
          <c:if test="${not empty conBg.bgxzList}">
            <c:forEach items="${conBg.bgxzList}" var="bgxz" varStatus="status">
              <div class="ui-grid-a">
                <div class="ui-block-a" style="width: 80%">
									<c:if test="${status.index lt 9}">
										<c:set var="remark" value="${fn:substring(bgxz.remark, 2, 1000)}"/>
									</c:if>
									<c:if test="${status.index ge 9}">
										<c:set var="remark" value="${fn:substring(bgxz.remark, 3, 1000)}"/>
									</c:if>
									<textarea rows="1" cols="50" id="bz1" name="bzList" placeholder="不用写序号，系统自动生成">${remark}</textarea>
<%--                  <textarea rows="1" cols="50" id="bz1" name="bzList">${bgxz.remark}</textarea>--%>
                </div>
                <div class="ui-block-b" style="width:18%;float:right">
                  <input type="text" id="cprice1" name="cpriceList" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价"
                         value="${bgxz.cprice}">
                </div>
              </div>
              <c:set var="serNumb" value="${serNumb+1}" />
            </c:forEach>
          </c:if>
          <c:if test="${empty conBg.bgxzList}">
            <div class="ui-grid-a">
              <div class="ui-block-a" style="width: 80%">
                <textarea rows="1" cols="50" id="bz1" name="bzList" placeholder="不用写序号，系统自动生成"></textarea>
              </div>
              <div class="ui-block-b" style="width:18%;float:right">
                <input type="text" id="cprice1" name="cpriceList" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">
              </div>
            </div>
          </c:if>
        </div>

				<a href="#" id="addBz" style="color: red" class="ui-btn">添加选装</a>

				<%--上传图片组件--%>
				<c:import url="../common/uploadImg.jsp"/>
        <input type="hidden" id="funId" name="funId" value="${detail.contractId}">
				<%--上传图片组件结束--%>

				<a href="#" id="commit" style="margin-top: 20px" data-role="button" data-ajax="false">提交合同</a>
				<div style="height:20px;"></div>

      </div>
    </div>
      <!-- 合同明细id -->
      <input type="hidden" id="id" name="id" value="${detail.id}">
      <!-- flag 修改 变更 -->
      <input type="hidden" id="flag" name="flag" value='<c:out value="${param.flag}" default="0"/>'>
<%--			变更暂存--%>
			<input type="hidden" id="bgzc" name="bgzc" value="${param.bgzc}">
       <%--备案flag， 0：新标 1：整车， 2：单车--%>
      <input type="hidden" id="baFlage" name="baFlage" value="2">
			<%--默认为新车--%>
			<input type="hidden" id="trans" name="trans" value='0'>
    </form>

    <%--是否起拱隐藏--%>
    <input type="hidden" id="sfqg" value="${detail.sfqg}">
    <%--销售方式--%>
    <input type="hidden" id="salesType" value="${detail.salesType}">
    <%--是否活运--%>
    <input type="hidden" id="sfhy" value="${detail.sfhy}">
    <%--销售状态隐藏--%>
    <input type="hidden" id="salesStatus" value="${detail.salesStatus}">
    <%--合同日期--%>
    <input type="hidden" id="htrq" value='<fmt:formatDate value="${detail.htrq}" pattern="yyyy-MM-dd"/>'>
    <%--合同明细id--%>
    <input type="hidden" id="conListId" name="conListId" value='${detail.id}'>
    <%--返回的总选配备注条数--%>
    <input type="hidden" id="sumSer" name="conListId" value='${fn:length(conBg.bgxzList)}'>
		<input type="hidden" id="jpj_last" name="jpj_last" readonly  value='<fmt:formatNumber value="${detail.jpj}" pattern="##"/>'>
  </div>
</body>
</html>