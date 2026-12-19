<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<%--<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css">--%>
<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<style type="text/css">
input:HOVER {
	cursor: pointer;
}

.even {
	background: #D5EBF9;
}

.odd {
	background: #FFFFEE;
}

.selected {
	background: #FF9900;
}

table tbody tr:HOVER {
	background: #FFFFEE;
}
input[type=text], input[type=button] {
	border:none;
	border:1px solid #95B8E7;
	height: 25px;
	border-radius: 5px
}
</style>
<script type="text/javascript">
	$(function() {

		jeDate("#kuinDateStr",{format: "YYYY-MM-DD"});

		$("tbody tr:odd").addClass("even");
		onFocus("contractNo");

		// 入库
		$("#commit").click(function() {
			var obj = $("[name='contractIds']:checked");
			if (obj.length == 0) {
				showMsg("请勾选需要入库的车辆！");
				return;
			}

			// 计算勾选的数量
			$("#countContracts").val(obj.length);
			if (confirm("你确定将以下【"+obj.length+"】台车入库吗？")) {
				commit("kuin", "createKuin");
	    } 
		});

		//查看进度明细
		$("a")
				.click(
						function() {
							var top = (screen.availHeight - 600) / 2;
							var left = (screen.availWidth - 1400) / 2;
							var contractId = $(this).attr("val");
							window.open(
											"getProgress?contractId="
													+ contractId,
											"生产进度查询明细",
											"height=600,width=1400,top="
													+ top
													+ ",left="
													+ left
													+ ",toolbar=no,menubar=no,scrollbars=no, resizable=no,location=no, status=no");
						});
	});
</script>
</head>
<body>
	<form id="kuin">
		<div class="main">
			<c:import url='../main/top.jsp' />
			<div style="width: 100%; text-align: center; margin: auto;">
				<p style="text-align: left;" class="grad">生产管理 > 生产成品入库</p>
			</div>
			<div id="message" class="msg">${message}</div>
			<div style="margin-top: 3px;">
				<c:import url="../main/left.jsp"/>
				<div>
					<table style="border: 1px #fff; margin: 0 auto; border: 0px">
						<thead>
							<td style="border: 0px">入库日期： 
								<input class="text" type="text" id="kuinDateStr" name="kuinDateStr" value='<c:out value="${kuinDateStr}" default="${param.kuinDateStr}"/>' 
									readonly="readonly" style="border-radius: 3px"></td>
							<td style="border: 0px"><input type="button" id="commit" name="commit" value="入库"></td>
						</thead>
					</table>
				</div>
				<div class="detail">
					<table style="width: 90%; margin: auto;">
						<thead>
							<td class="vert">序号</td>
							<td class="vert">合同号</td>
							<td class="vert">新旧</td>
							<td class="vert">颜色</td>
							<td class="vert">车型</td>
							<td class="vert">状态</td>
							<td class="vert">完成进度</td>
							<td class="vert">更新日期</td>
							<td class="vert">底漆</td>
							<td class="vert">面漆</td>
							<td class="vert">全选<input type="checkbox" id="all" name="all" onclick="checkAll('all','contractIds');" />
							</td>
						</thead>
						<c:if test="${!empty requestScope.contracts}">
							<c:forEach items="${requestScope.contracts}" var="contract" varStatus="status">
								<c:set var="planDays" value='${contract.planDays}' />
								<tbody <c:if test="${planDays > 5}">style='color: red'</c:if>>
									<td align="center" width="10%">${status.index+1}</td>
									<td align="center" width="12%">${contract.contractNo}</td>
										<td align="center" width="8%">
										<c:choose>
											<c:when test="${contract.trans eq 0}">新</c:when>
											<c:when test="${contract.trans eq 1}">旧</c:when>
										</c:choose>
									</td>
									<td align="center" width="10%">${contract.dlxx}</td>
									<td align="center" width="14%">${contract.typeName}</td>
									<td align="center" width="10%"><c:choose>
											<c:when test="${contract.status eq 0}">审核未通过</c:when>
											<c:when test="${contract.status eq 1}">审核通过</c:when>
											<c:when test="${contract.status eq 2}">计划完成</c:when>
											<c:when test="${contract.status eq 3}">派工完成</c:when>
											<c:when test="${contract.status eq 4}">生产完成</c:when>
										</c:choose></td>
									<td align="center" width="10%"><a href="#" title="点击查看详情" val="${contract.id}">${contract.degree}%</a></td>
									<td align="center" width="10%">
										<fmt:formatDate value="${contract.updateDate}" pattern="yyyy-MM-dd" /></td>
									<td align="center"><c:if test="${fn:contains(contract.processIds, 12)}">完成</c:if></td>
									<td align="center"><c:if test="${fn:contains(contract.processIds, 13)}">完成</c:if></td>
									<td align="center" width="10%"><input type="checkbox" id="contractIds" name="contractIds"
										onclick="cancelAll('all','contractIds')" value="${contract.id}">
									</td>
								</tbody>
							</c:forEach>
						</c:if>
						<c:if test="${empty requestScope.contracts}">
							<tr>
								<td colspan="20">查无资料！</td>
							</tr>
						</c:if>
					</table>
				</div>
			</div>
		</div>

		<!-- 隐藏用于储存选中的数量 -->
		<input type="hidden" id="countContracts" name="countContracts">
	</form>
</body>
</html>