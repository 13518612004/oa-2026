<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>"type="text/css">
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
tr:nth-child(2n) {background:#E9E9E9;}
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

		$("#home").click(function() {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});
		
		// 提交
		$("#commit").click(function() {

			// 验证必输项不得为空
			var serId = 0;
			var info = "";

			// 审批意见必填
			if ($.trim($("#spBz").val()) == "") {
				serId++;
				info += spliceInfo(serId, '审批意见');
			}

      // 显示提示信息
      if (beforCommit(info)) {
        showLoader();
				commit2("ysview", "ysSp");
      }
		});

		// 返回预收列表
		$("#back").click(function () {
      showLoader();
      commit2("ysview", "getYsList");
    });

		// 加载修改
		$("#update").click(function () {
      showLoader();
      commit2("ysview", "getYsToUpdate");
    });

    // // 加载图片
    // getImageIds();
	});
	// $ end

	function beforCommit(info) {
    if (info.length > 0) {
      $("#data").html(info);
      $("#info").popup("open");
      return false;
    }

    return true;
  }
</script>
</head>
<body>
	<div data-role="page" id="page1">	
		<form id="ysview"  data-ajax="false">
			<div data-role="header" data-position="fixed">
				<a href="#" onclick="mHome()" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
				<h1>预收查看</h1>
        <%--有审核权限，并且是为待审状态（未入账）--%>
        <c:if test="${hasRole and ys.status eq 1}">
				  <a href="#review" data-position-to="window"  data-rel="popup" data-icon="arrow-u" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">审核</a>
        </c:if>
			</div>

			<table data-role="table" data-mode="" class="ui-responsive" id="myTable1">
				<tbody>
					<tr>
						<td style="width: 40%">预收主题</td>
						<td style="width: 60%">${ys.title}</td>
					</tr>
					<tr>
						<td>客户名称</td>
						<td>${ys.companyName}</td>
					</tr>
					<tr>
						<td>到账日期</td>
						<td><fmt:formatDate value="${ys.indate}" pattern="yyyy-MM-dd"/></td>
					</tr>
					<tr>
						<td>收款类型</td>
						<td>
							<c:choose>
								<c:when test="${ys.type eq 1}">合同定金</c:when>
								<c:when test="${ys.type eq 2}">合同尾款</c:when>
								<c:when test="${ys.type eq 3}">合作保证金</c:when>
							</c:choose>
						</td>
					</tr>
					<tr>
						<td>收款账号</td>
						<td>${ys.bankName}</td>
					</tr>
					<tr>
						<td>成交币种</td>
						<td>${ys.cjbz}</td>
					</tr>
					<tr>
						<td>汇率</td>
						<td><fmt:formatNumber value="${ys.rate}" pattern="#.##"/></td>
					</tr>
					<tr>
						<td>收款金额</td>
						<td><fmt:formatNumber value="${ys.money}" type="currency"/></td>
					</tr>
					<tr>
						<td>可用金额</td>
						<td>
              <c:choose>
                <c:when test="${empty ys.kymoney}"><span class="red">￥0.00</span></c:when>
								<c:otherwise><span style="color: #00A680"><fmt:formatNumber value="${ys.kymoney}" type="currency"/></span></c:otherwise>
              </c:choose>
            </td>
					</tr>
          <tr>
            <td>记账状态</td>
            <td>
              <c:choose>
                <c:when test="${ys.isuse eq 1}">未记账</c:when>
                <c:when test="${ys.isuse eq 2}">已记账</c:when>
              </c:choose>
            </td>
          </tr>
					<tr>
						<td>转账人</td>
						<td>${ys.zzr}</td>
					</tr>
					<tr>
						<td>备注</td>
						<td>${ys.remark}</td>
					</tr>
          <tr>
            <td>提报人</td>
            <td>${ys.createUser}</td>
          </tr>
          <tr>
            <td>提报时间</td>
            <td><fmt:formatDate value="${ys.createDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
          </tr>
          <tr>
          <tr>
            <td>修改时间</td>
            <td><fmt:formatDate value="${ys.updateDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
          </tr>

          <tr class="border-top">
            <td>审批状态</td>
            <td>
              <c:choose>
                <c:when test="${ys.status eq 1}"><span class="red">未入账</span></c:when>
                <c:when test="${ys.status eq 2}"><span style="color: #00A680">已入账</span></c:when>
                <c:when test="${ys.status eq 3}"><span class="red">不通过</span></c:when>
              </c:choose>
            </td>
          </tr>
          <tr>
            <td>审核人</td>
            <td><c:out value="${ys.spName}" default="未审核"/></td>
          </tr>
          <tr>
            <td>审核日期</td>
            <td><fmt:formatDate value="${ys.spDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
          </tr>
          <tr class="border-bottom">
            <td>审核备注</td>
            <td>${ys.spBz}</td>
          </tr>
				</tbody>
			</table>

			<%--查看图片组件--%>
			<c:import url="../common/showImg.jsp"/>
			<div style="height:20px;"></div>

      <!-- 页脚b -->
      <div id="footer" data-role="footer" data-position="fixed">
        <div data-role="navbar">
          <ul>
						<li>
							<c:choose>
								<c:when test="${ys.status eq 3 and ys.createUid eq gate.ord}">
									<a href="#" id="update" data-icon="edit"></a>
								</c:when>
								<c:otherwise><a href="#" onclick="backTop()" data-icon="arrow-u"></a></c:otherwise>
							</c:choose>
						</li>
            <li>
              <a href="#" id="back" data-icon="arrow-l"></a>
            </li>
          </ul>
        </div>
      </div>

      <%--审批模块--%>
      <div id="review" data-role="panel" data-position="right">
        <h3 style="text-align: center">预收审核</h3>
        <label id="spjgStr">审核结果</label>
        <fieldset data-role="controlgroup" data-type="horizontal">
          <label style="margin-left:5px;padding: 1px 8px;">
            <input type="radio" style="font-size:10px" name="spjg" id="spjg1" value="2" checked><span>同意</span>
          </label>
          <label style="margin-left:5px;padding: 1px 8px;">
            <input type="radio" style="font-size:10px" name="spjg" id="spjg2" value="3"><span>否决</span>
          </label>
        </fieldset>
        <label><span class="red">*</span>审批意见：</label>
        <textarea rows="1" id="spBz" name="spBz"></textarea>
        <a href="#" id="commit" data-role="button">提交</a>
      </div>

      <%--不为空提示信息--%>
      <a href="#info" id="infoP" data-rel="popup" data-position-to="window" data-role="none"></a>
      <div id="info" data-role="popup">
        <h3>请完善以下数据：</h3>
        <p id="data" style="color:red"></p>
      </div>

      <%--返回传值--%>
      <input type="hidden" name="status" value="${ys.status}">
			<input type="hidden" name="titleQ" value="${param.titleQ}">
			<input type="hidden" name="bankName" value="${param.bankName}">
			<input type="hidden" name="zzrQ" value="${param.zzrQ}">

      <%--用于显示图片--%>
      <input type="hidden" id="funId" value="${ys.id}">
      <%--预收id--%>
      <input type="hidden" id="id" name="id" value="${ys.id}">
		</form>
	</div>
</body>
</html>