<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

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

	input[type=text], input[type=button], select {
		border:none;
		border:1px solid #95B8E7;
		height: 25px;
		border-radius: 5px
	}
</style>
<script type="text/javascript">

	$(function() {
				
		onFocus("contractNo");		
		$("tbody tr:even").addClass("even");
		
		if ('${not empty requestScope.contract}' == 'true') {
			jeDate("#yearMonth", {
				isinitVal : true,
				format : "YYYY-MM"
			});
		}
		// 新增验证
		$("#commit").click(function() {
			var yearMonth = $("#yearMonth").val();
			var oldYearMonth = $("#oldYearMonth").val();
			
			// 验证销售任务月份、销售区域
			if ($("#area").val() == 1015) {				
				showMsg("请选择【调入区域】！");
			}
			else if (textEmpty("yearMonth")) {
				// 判断转入的区域和日期不得跟当前相同
				if ($("#area").val() == $("#oldArea").val() && yearMonth == oldYearMonth) {
					showMsg("【调入】与【调出】的区域和生效年月相同，请重新选择！");
					return ;
				}
				
				var areaName = $("#area").find("option:selected").text();				
				// 给销售区域名称赋值
				$("#areaName").val(areaName);
				if (confirm("你确定调入【"+areaName+"】、【"+ yearMonth +"】？")) {
					$("#message").html("");
					commit("tiaoche","createTiaoche");
		    } 
			}
		});
		
		// 查询
		$("#query").click(function() {
			
			if (textEmpty("contractNo")) {
// 				if(checkContracNo($("#contractNo").val())) {
					commit("tiaoche","initTiaoche");
// 				}
// 				else {
// 					onFocus("contractNo");
// 					showMsg("请输入格式为【1901-31-1】的合同号！");
// 				}
			}
		});
	});
</script>
</head>
<body>
	<form id="tiaoche">
	<div class="main" >
		<c:import url='../main/top.jsp'/>
			<div style="width:100%;text-align: center;margin: auto;">
				<p style="text-align: left;" class="grad">销售管理 > 调车</p>
			</div>
			<div id="message" class="msg">${requestScope.message}</div>
			<div style="margin-top: 3px">
				<c:import url="../main/left.jsp"/>
				<div style="text-align:center;margin:0 auto;">
					<div>
            <table style="border:0px;margin: 0 auto;">
              <thead>                
                <td style="border: 0px">
                	<span style="font-size: 12px">合同号：</span>
                	<input class="text" type="text" id="contractNo" name="contractNo" value="<c:out value="${param.contractNo}" default="2019"/>">
                	<span class="red">*仅限4月30日及之前的调车！</span>
                </td>
                <td style="border: 0px"><input type="button" id="query" name="query" value="查询"></td>
                <td style="border: 0px;">
	                <c:if test="${not empty requestScope.contract}">
	                	<input type="button" id="commit" name="commit" value="提交">
                	</c:if>
                </td>
              </thead>
            </table>
          </div>
					
					<div style="margin-top:10px;">					
						<table style="width:60%;min-width:1000px;margin:auto;">
							<tr>
								<td class="vert">动作</td>
								<td class="vert">合同号</td>
								<td class="vert">车型</td>
								<td class="vert">状态</td>
								<td class="vert">区域</td>
								<td class="vert">生效年月</td>
								<td class="vert">备注</td>
							</tr>
							<c:if test="${not empty requestScope.contract}">
								<tr>
									<td align="center">原车</td>
									<td align="center" rowspan="2">${contract.contractNo}</td>
									<td align="center" rowspan="2">${contract.typeName}</td>
									<td align="center" rowspan="2">
										<c:if test="${contract.salesStatus eq 0}">已售</c:if>
										<c:if test="${contract.salesStatus eq 1}">样车</c:if>
									</td>
									<td align="center">${contract.areaName}</td>
									<td align="center">${contract.yearMonth}</td>
									<td rowspan="2" align="center">
										<textarea rows="3" cols="30" id="remark" name="remark" style="font-size:12px;"></textarea>
									</td>
								</tr>
								<tr>
									<td align="center">调入</td>
									<td align="center">
										<select id="area" name="area">
											<c:if test="${not empty requestScope.areas}">
												<c:forEach items="${requestScope.areas}" var="area">
													<option value="${area.ord}">${area.sort1}</option>
												</c:forEach>
											</c:if>
										</select>
									</td>
									<td align="center">
										<input type="text" class="text" id="yearMonth" name="yearMonth" readonly="readonly" value="${param.yearMonth}">
									</td>
								</tr>
							</c:if>
							<c:if test="${empty requestScope.contract}">
								<tr><td colspan="10">查无资料！</td></tr>
							</c:if>
						</table>
					</div>
				</div>
		</div>
	</div>
	
	<input type="hidden" id="id" name="id" value="${contract.id}">
	<!-- 新销售区域名称 -->
	<input type="hidden" id="areaName" name="areaName">
	<!--原销售区域编号 -->
	<input type="hidden" id="oldArea" name="oldArea" value="${contract.area}">
	<!--原销生效年月 -->
	<input type="hidden" id="oldYearMonth" name="oldYearMonth" value="${contract.yearMonth}">
	</form>
</body>
</html>