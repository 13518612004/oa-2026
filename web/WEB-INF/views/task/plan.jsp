<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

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

	table {
 		margin:20px;  /* 外边距50px */
    border-collapse:collapse; /* 合并为单一的边框线 */
	}

table tr {
		height: 35px;
	}

	table tr td  {
/* 		border: 1px solid #C0CCDD; */
		vertical-align: middle;
		padding:10px;border:1px solid #95D2FF;
	}
	
	#sortName:HOVER {
		cursor: pointer;
}

  input:HOVER {
    cursor: pointer;
  }

	.carType {
		list-style-type: demical;
	}
	
	select  {
		border-radius: 3px;
 		text-align: center;
 		text-align-last:center;
	}
	input {
		border-radius: 3px;
	}
</style>
<script type="text/javascript">

	$(function() {
		onFocus("contractNo");
		
		 jeDate("#planDateStr",{isinitVal : true,format: "YYYY-MM-DD"});
		
		// 新增验证
		$("#commit").click(function() {
			
			// 清空提示信息
			$("#message").html("");
						
			// 验证产品名称不为空、产品分类不为空	
			if (textEmpty("contractNo") && textEmpty("typeId") && textEmpty("planDateStr")) {
				
				// 验证合同号规则, 为xxxx-x-x
// 				var contractNo = $("#contractNo").val();
// 				var splitStr = contractNo.split("-");
				
// 				if (!checkContracNo(contractNo)) {
// 					showMsg("请输入格式为：【1901-1-28】或【D1902-1】的合同号！");
// 					$("#contractNo").focus();
// 					return;
// 				}				
				
				// 验证销售区域
				if ($("#area").find("option:selected").text() == '---') {
					
					$("#area").css("background-color", "red");
					return;
				}
				
				$.ajax({
					type : "post",
					url : "<c:out value='/oa/json/checkContractNo'/>",
					data : JSON.stringify({contractNo:$("#contractNo").val()}),
					contentType : "application/json;charset=utf-8",
					datatype : "json",
					success : function(data) {
								if (data == 1) {
									addCss("contractNo");
									onFocus("contractNo");
									showMsg("【"+$("#contractNo").val()+"】合同号已存在！");
								}
								else if (data == -1) {									
									showMsg("登录超时请重新登录！");
								}
								else  {
									if (confirm("你确定提交【" + $("#contractNo").val() + "】吗？")) {
										commit("createPlan", "createPlan");
							    } 
								}
							},
					fail : function() {						
						showMsg("提交信息失败！");
					}		
				});
			}
		});
		
		// 查询计划列表
		$("#queryPlan").click(function() {			
			$("body").mLoading();
			$("#createPlan").attr("method", "get");
			$("#createPlan").attr("action", "initPush");
			$("#createPlan").submit();
		});
	});
</script>
</head>
<body>
	<form id="createPlan">
	<div class="main" >
		<c:import url='../main/top.jsp'/>
			<div style="width:100%;text-align: center;margin: auto;">
				<p style="text-align: left;" class="grad">生产管理 > 下计划</p>
			</div>
			<div id="message" class="msg">${message}</div>
			<div style="margin-top: 10px">
				<div style="text-align:center;margin:0 auto;">
				  <div style="float: right;margin-right: 10px;">
            <input type="button" id="queryPlan" name="queryPlan" value="查询已下计划列表">
          </div>
					<table style="width:60%;min-width:1000px;margin:auto;">
						<tr>
							<td width="10%" align="right"><p>合同号：</p></td>
							<td width="20%">
								<input id="contractNo" name="contractNo" class="text" value="201910" placeholder="请输入合同号">
								<span style="color: red;vertical-align: middle;">*</span>
							</td>
							<td width="15%" align="right"><p>车量类型：</p></td>
							<td width="25%">
								<select id="typeId" name="typeId" style="width:160px;">
								  <option value="">---</option>
									<c:forEach items="${carTypes}" var="type">
										<option value="${type.id}"><c:out value="${type.name}"/></option>
									</c:forEach>
								</select>
							</td>
							<td width="10%" align="right"><span>计划日期：</span></td>
							<td width="20%"><input type="text" class="text" style="border-radius:3px" id="planDateStr" name="planDateStr" readonly="readonly"></td>
						</tr>
						<tr>
							<td width="5%" align="right"><p>新旧车：</p></td>
							<td width="10%" align="left">
								<select id="trans" name="trans" style="width:90px">
									<option value="0" <c:if test='${param.trans eq 0}'>selected="selected"</c:if>>全新车</option>
							   	<option value="1" <c:if test='${param.trans eq 1}'>selected="selected"</c:if>>置换车</option>
							  </select>
							</td>
							<td align="right"><p>销售类型：</p></td>
							<td align="left">
							  <select id="salesType" name="salesType" style="width:160px;">
							   <option value="0" <c:if test='${param.salesType eq 0}'>selected="selected"</c:if>>标准</option>
							   <option value="1" <c:if test='${param.salesType eq 1}'>selected="selected"</c:if>>团购</option>
							   <option value="2" <c:if test='${param.salesType eq 2}'>selected="selected"</c:if>>转介绍</option>
							  </select>
							</td>
							<td align="right">销售区域：</td>
							<td>
								<select id="area" name="area" style="width:90px">
									<c:forEach items="${requestScope.areas}" var="area">
										<option value="${area.id}">${area.sort1}</option>
									</c:forEach>
								</select>
							</td>
						</tr>
						<tr>
							<td width="5%" align="right"><p>销售状态：</p></td>
							<td width="10%" align="left">
								<select id="salesStatus" name="salesStatus" style="width:90px">
									<option value="0" <c:if test='${param.salesStatus eq 0}'>selected="selected"</c:if>>已售</option>
							   	<option value="1" <c:if test='${param.salesStatus eq 1}'>selected="selected"</c:if>>样车</option>
							  </select>
							</td>
							<td colspan="10"></td>
						</tr>
					</table>
					<div style="width:60%;min-width:1000px;margin:auto;">
						<input type="button" style="float: right;margin-right: 28%;margin-top:10px" id="commit" name="commit" value="提交">
					</div>
				</div>
		</div>
		
		<!-- 作为查询已下计划查询的标示 -->
		<input type="hidden" id="flag" name="flag" value="1">
	</div>
	</form>
</body>
</html>