<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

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

		// 		$("tr:odd").addClass("odd");
<%--		<c:if test="${flag ne 1}">--%>
			// jeDate("#pushDateStr",{isinitVal:true, format: "YYYY-MM-DD"});
<%--		</c:if>--%>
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
					commit("createPush", "createPush");
				} else {
					alert("请选择需要派工的合同号！");
				}
			});
	});

	// 刷新当前页面
	function toLocal() {
		window.location = "/oa/task/initPush";
	}
	// 派工单页面调用的函数
	window.BBBB = function(){
		setTimeout('toLocal()',2000);
	}

	// 通过合同生成派工单
	showDispatch2 = function(listId, status, cId, psRole, type) {
	  if (type === 1 && psRole === '') {
	    alert('无审批权限！');
			return;
		}


		showModelBy(listId);
		// if (listId == 0) {
		// 		alert("系统中没有合同明细数据！");
		// 		return;
		// }
		var top = (document.documentElement.clientHeight-780)/2;
		var left = (document.documentElement.clientWidth-850);



		// 弹窗选择明细
		window.open("/oa/contract/getDispatch?conListId="+listId+"&status="+status+"&cId="+cId, "派工单",
				"height=900,width=850,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=yes,resizable=yes,location=no, status=no");


	};

  // 打开合同模板
  showModelBy = function(listId) {
    if (listId == 0) {
      alert("系统中没有合同明细数据！");
      return;
    }
    var top = (document.documentElement.clientHeight-780)/2;
    var left = 0;//(document.documentElement.clientWidth-1200)/2;
    // 弹窗选择明细
    window.open("/oa/contract/htModel?conListId="+listId, "合同明细",
      "height=900,width=900,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=yes,resizable=yes,location=no, status=no");
  };
</script>
</head>
<body>
	<form id=createPush>
		<%--<div style="width: 800px;height: 98%;z-index: 1000;right:10px;top:5px;position: fixed;background-color: #fff;border-radius: 5px;opacity:0.98;">--%>
		<%--<c:import url="dispatch.jsp"/>--%>
		<%--</div>--%>

		<div class="main">
			<c:import url='../main/top.jsp' />
			<div style="width: 100%; text-align: center; margin: auto;">
				<p style="text-align: left;" class="grad">生产管理 > 下派工</p>
			</div>
			<div style="color: red; margin: 0 auto;">${message}</div>
			<div style="margin-top: 3px;">
				<c:import url="../main/left.jsp"/>
				<div style="font-size: 16px; font-weight: bold;height: 25px;padding: 5px 10px">下发生产派工单</div>
				<c:if test="${flag ne 1}">
					<div>
	           <%--<table class="table" style="margin: 0 auto;">
	             <tr>
	               <td style="border: 0px">派工日期：</td>
	               <td style="border: 0px">
	               	<input class="text" type="text" id="pushDateStr" name="pushDateStr"
										value="${param.pushDateStr}" readonly="readonly">
								 </td>
	               <td><input type="button" id="commit" name="commit" value="下派工"></td> 
	             </tr>
	           </table>--%>
	         </div>
         </c:if>
				<div class="detail">
					<table id="" style="width: 80%; margin: auto;">
						<tr>
							<td class="vert" width="4%">序号</td>
							<td class="vert" width="6%">合同号</td>
							<td class="vert" width="8%">车型</td>
							<td class="vert" width="5%">操作</td>
							<td class="vert" width="4%">新旧</td>
							<td class="vert" width="4%">销售状态</td>
							<td class="vert" width="4%">区域</td>
							<td class="vert" width="5%">下计划日期</td>
							<td class="vert" width="5%">已下计划</td>
							<td class="vert" width="5%">预提日期</td>
							<td class="vert" width="5%">离出车</td>
							<td class="vert" width="5%">提交日期</td>
						</tr>
						<c:if test="${!empty requestScope.contracts}">
							<c:forEach items="${requestScope.contracts}" var="contract"
								varStatus="status">
								<c:set var="planDays" value='${contract.planDays}' />
                <tr <c:if test="${planDays > 5}">style='color: red'</c:if>>
                  <td align="center">${status.index+1}</td>
                  <td align="center"><a href="#" onclick="showModelBy(${contract.listId})">${contract.contractNo}</a>
										<c:if test="${contract.batchCount > 1}"><span class="red">（${contract.batchCount}台）</span></c:if>
									</td>
                  <td align="left">${contract.typeName}</td>
                  <td align="center">
                    <c:choose>
                      <c:when test="${contract.status eq 1}">
                        <a href="#" onclick="showDispatch2(${contract.listId}, ${contract.status}, ${contract.id}, '${role.dispatchSp}', 1)" style="color: blue">待审</a>
                      </c:when>
                      <c:when test="${contract.status eq 2}"><a href="#" onclick="showDispatch2(${contract.listId}, ${contract.status}, ${contract.id})" style="color: red">待审暂存</a></c:when>
                      <c:when test="${contract.status eq 0}"><a href="#" onclick="showDispatch2(${contract.listId}, ${contract.status}, ${contract.id})" style="color: green">制单</a></c:when>
                    </c:choose>

									</td>
                  <td align="center">
                   <c:if test="${contract.trans eq 0}">全新车</c:if>
                   <c:if test="${contract.trans eq 1}">置换车</c:if>
                  </td>
                  <td align="center">
                   <c:if test="${contract.salesStatus eq 0}">已定</c:if>
                   <c:if test="${contract.salesStatus eq 1}">样车</c:if>
                  </td>
                  <td align="center">${contract.areaName}</td>
                  <td align="center"><fmt:formatDate value="${contract.planDate}" pattern="yyyy-MM-dd"/> </td>
                  <td align="center">${contract.planDays}天</td>
                  <td align="center"><fmt:formatDate value="${contract.ccrq}" pattern="yyyy-MM-dd"/> </td>
                  <td align="center">
                    <c:choose>
                      <c:when test="${empty contract.ccrq}"><span style="color:red">无数据</span></c:when>
                      <c:otherwise>${contract.toKuoutDays}天</c:otherwise>
                    </c:choose>
                  </td>
                  <td align="center"><fmt:formatDate value="${contract.createDate}" pattern="yyyy-MM-dd"/> </td>                  
                </tr>
							</c:forEach>
						</c:if>
						<c:if test="${empty requestScope.contracts}">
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