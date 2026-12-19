<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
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
<script type="text/javascript" src="<c:url value='/js/clipboard.min.js'/>"></script>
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
/* FFF38F */
.even {
	background: #D5EBF9;
}

.odd {
	background: #FFFFEE;
}

.selected {
	background: #FF9900;
}

table tr:HOVER {
	background: #FFFFEE;
}

.table tr:hover {
	 background: #fff;
}
.table tr td {
	background: #fff;
	border: 0px;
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
	  var clipborad = new Clipboard('.clip');
	  clipborad.on('success', function (e) {
				// console.log(e);
				alert('复制成功');
    });


		// 		$("tr:odd").addClass("odd");
		<%--<c:if test="${flag eq 1}">
			jeDate("#planDateStr",{isinitVal:true, format: "YYYY-MM-DD"});
		</c:if>--%>
		$("tr:odd").addClass("even");

		$("#contractNo").focus();

		// 全选
		$("#all").click(function() {
			if ($("#all").attr("checked")) {

				$("[name='contractIds']").attr("checked", "checked");
			} else {

				$("[name='contractIds']").removeAttr("checked");
			}
		});

		// 取消全选
		$("[name='contractIds']").click(function() {
			if ($("[name='contractIds']:checked").length < $("[name='contractIds']").length) {

				$("#all").removeAttr("checked");
			} else {
				$("#all").attr("checked", "checked");
			}
		});
		
		// 新增验证
		$("#commit").click(
			function() {
				// 验证产品名称不为空、产品分类不为空	
				if ($("[name='contractIds']:checked").length > 0) {
					$("#countContracts").val(
							$("[name='contractIds']:checked").length);
					commit("newPlan", "createNewPlan");
				} else {
	
					alert("请选择需要【下计划】的合同号！");
				}
			});
	});

	// 发起签署
	function eSign(conList, conId, signType) {
		/*alert($('#contractIds'+conList).html());
		$('#contractIds'+conList).empty();
		$('#contractIds'+conList).append('<input type="checkbox" name="contractIds" value="'+conId+'">');*/

		// 清空签署数据
		$('.qianshu').empty();

		$('#contractIds'+conList).hide();
		$.ajax({
			type: 'POST',
			url: 'eSign',
			contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
			traditional: true, //传统的方式来序列化数据
			data: JSON.stringify({"conListId" : conList, "signType": signType}),
			// dataType: "json",
			success: function (result) {
				console.log("签署返回："+JSON.stringify(result));
				console.log("签署返回code："+result.code);
				console.log("签署返回data："+result.data);
				if (result.code == 0) {
					alert('发起签署成功！');
				}
				else {
					alert(result.data);
				}
				window.location = "initNewPlan";
			}
		});
	}

  function jumpESign(conList) {
	  if (confirm("请确认是否跳过E签宝线上签署！！")) {
      $.ajax({
        type: 'POST',
        url: 'jumpESign',
        contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        traditional: true, //传统的方式来序列化数据
        data: JSON.stringify({"conListId": conList}),
        // dataType: "json",
        success: function (result) {
          console.log("签署返回：" + JSON.stringify(result));
          console.log("签署返回status：" + result.status);
          console.log("签署返回msg：" + result.msg);
          if (result.status) {
            alert('跳过E签宝线上签署成功！');
            window.location = "initNewPlan";
          }
          else {
            alert(result.msg);
          }
        }
      });
    }
  }
</script>
</head>
<body>
	<form id=newPlan>
		<div class="main">
			<c:import url='../main/top.jsp' />
			<div style="width: 100%; text-align: center; margin: auto;">
				<p style="text-align: left;" class="grad">生产管理 > 下计划</p>
			</div>
			<div class="red" style="margin: 0 auto;">${message}</div>
			<div style="margin-top: 3px;">
				<c:import url="../main/left.jsp"/>
				<c:if test="${flag eq 1}">
					<div>
	           <table class="table" style="margin: 0 auto;">
	             <tr>
	               <%--<td style="border: 0px">下计划日期：</td>--%>
	               <%--<td style="border: 0px">--%>
	               	<%--<input class="text" type="text" id="planDateStr" name="planDateStr"--%>
										<%--value='<c:out value="${param.planDateStr}" default="${planDateStr}"/>' readonly="readonly">--%>
								 <%--</td>--%>
	               <td><input type="button" id="commit" name="commit" value="下计划"></td> 
	             </tr>
	           </table>
	         </div>
         </c:if>
				<div class="detail">
					<table id="" style="width: 95%; margin: auto;">
						<tr>
							<td class="vert" width="3%">序号</td>
							<td class="vert" width="4%">区域</td>
							<td class="vert" width="12%">客户</td>
							<td class="vert" width="8%">合同号</td>
							<td class="vert" width="10%">车型</td>
							<td class="vert" width="4%">新旧</td>
							<td class="vert" width="4%">销售状态</td>
							<td class="vert" width="6%">预提日期</td>
							<td class="vert" width="5%">预提天数</td>
							<td class="vert" width="5%">提交日期</td>
							<td class="vert" width="7%">签署状态</td>
							<td class="vert" width="10%">签署备注</td>
							<td class="vert" width="5%">签署用时</td>
							<c:if test="${flag eq 1}">
								<td class="vert" width="6%">操作
									<input type="checkbox" id="all" name="all">
								</td>
							</c:if>
							<td class="vert" width="6%">签署</td>
						</tr>
						<jsp:useBean id="nowDate" class="java.util.Date"/>
						<c:if test="${!empty requestScope.contractList}">
							<c:forEach items="${requestScope.contractList}" var="contract"
								varStatus="status">
								<c:set var="toKuoutDays" value='${contract.toKuoutDays}' />
								<tr <c:if test="${toKuoutDays < 10}">class="red" </c:if>>
									<td align="center">${status.index+1}</td>
									<td align="center">${contract.areaName}</td>
									<td align="left">${fn:substring(contract.companyName, 0, 12)}
										<span>
											<c:choose>
												<c:when test="${contract.customerType eq 1}">（公司）</c:when>
												<c:when test="${contract.customerType eq 2}">（个人）</c:when>
											</c:choose>
										</span>
									</td>
									<td align="center">
										<a href="#" onclick="showModel(${contract.listId})">${contract.contractNo}</a>
										<c:if test="${contract.batchCount > 1}"><span class="red">(${contract.batchCount}台)</span></c:if>
									</td>
									<td align="left">${contract.typeName}</td>
									<td align="center">
									 <c:if test="${contract.trans eq 0}">全新车</c:if>
									 <c:if test="${contract.trans eq 1}">置换车</c:if>
									</td>
									<td align="center">
                   <c:if test="${contract.salesStatus eq 0}">已定</c:if>
                   <c:if test="${contract.salesStatus eq 1}">样车</c:if>
                  </td>
									<td align="center"><fmt:formatDate value="${contract.ccrq}" pattern="yyyy-MM-dd"/></td>
									<td align="center">${contract.toKuoutDays}天</td>
									<td align="center"><fmt:formatDate value="${contract.createDate}" pattern="yyyy-MM-dd"/></td>
									<td style="text-align:center">
											<%--${contract.signText}--%>
										<c:choose>
											<c:when test="${not empty contract.signText}">
												${contract.signText}
											</c:when>
												<%-- 签署通过或外贸区或客户为山东首达汽车有限公司的不需要签署--%>
											<c:when test="${contract.area eq 1280 or contract.company eq 2100 or contract.signStatus eq 2}">
												<c:if test="${empty contract.signText}">无需签署</c:if>
											</c:when>
											<c:when test="${empty contract.signText}">待签署</c:when>
										</c:choose>
									</td>

									<td style="text-align:center">
                    <c:choose>
                      <c:when test="${empty contract.signUrl}">${contract.signRemark}</c:when>
                      <c:otherwise><a class="clip" title="复制签署链接" data-clipboard-text="${contract.signUrl}" conNo="${contract.contractNo}">${contract.signRemark}</a></c:otherwise>
                    </c:choose>
                  </td>
									<td style="text-align: center">
										<c:if test="${not empty contract.startTime}">
											<c:choose>
												<c:when test="${not empty contract.finishTime}">
													<c:set var="interval" value="${contract.finishTime.time - contract.startTime.time}"/>
												</c:when>
												<c:otherwise><c:set var="interval" value="${nowDate.time - contract.startTime.time}"/></c:otherwise>
											</c:choose>
											<fmt:formatNumber value="${interval/1000/60/60}" pattern="#.#"/>h
										</c:if>
									</td>

									<c:if test="${flag eq 1}">
										<td align="center">
											<div class="qianshu" id="contractIds${contract.listId}">

												<%--20250321 暂时关闭E签宝签署--%>
												<%--<input type="checkbox" id="contractId${status.index+1}" name="contractIds" value="${contract.id}">--%>

													<c:choose>
														<%--													签署通过或外贸区或客户为山东首达汽车有限公司的不需要签署--%>
														<c:when test="${contract.area eq 1280 or contract.company eq 2100 or contract.signStatus eq 2}">
															<input type="checkbox" id="contractId${status.index+1}" name="contractIds" value="${contract.id}">
														</c:when>
														<%--<c:when test="${empty contract.signStatus or (contract.signStatus eq 0) or (contract.signStatus eq 3) or (contract.signStatus eq 5) or (contract.signStatus eq 7)}">--%>
														<c:when test="${contract.signStatus ne 2}">
															<a href="#" onclick="eSign(${contract.listId}, ${contract.id}, ${contract.customerType})">
																<c:choose>
																	<c:when test="${contract.customerType eq 1}">公司签署</c:when>
																	<c:when test="${contract.customerType eq 2}">个人签署</c:when>
																	<c:otherwise><span class="red">数据异常</span></c:otherwise>
																</c:choose>
															</a>
														</c:when>
													</c:choose>
											</div>
										</td>
									</c:if>

									<td align="center">
										<c:if test="${contract.company ne 2100 and contract.area ne 1280 and contract.signStatus ne 2}">
											<a href="#" onclick="jumpESign(${contract.listId})">免签E签宝</a>
										</c:if>
									</td>
								</tr>
							</c:forEach>
						</c:if>
						<c:if test="${empty requestScope.contractList}">
							<tr>
								<td align="left" colspan="20">查无资料！</td>
							</tr>
						</c:if>
					</table>
					<div style="margin-top: 10px;">&nbsp;</div>
				</div>
			</div>
		</div>
		<input type="hidden" id="countContracts" name="countContracts">
	</form>
</body>
</html>