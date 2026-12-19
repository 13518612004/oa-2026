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
	input[type=text], input[type=button], select {
		border:none;
		border:1px solid #95B8E7;
		height: 25px;
		border-radius: 5px
	}
</style>
<script type="text/javascript">
	$(function() {
		$("tbody tr:even").addClass("even");
		
	});
	
	window.onunload  =  function() {
   // $("#main").hide();
    window.opener.document.getElementById("main").style.display = 'none';
    //alert(document.getElementById("main").HTML);
  }
</script>
</head>
<body>
	<form id="salary">
	<div class="main" >
			<div style="width:100%;text-align: center;margin: auto;">
				<p style="text-align: left;" class="grad">销售管理 > 提成核算</p>
			</div>
			<div id="message" class="msg">${requestScope.message}</div>
			<div style="margin-top: 3px">
				<c:import url="../main/left.jsp"/>
				<div style="text-align:center;margin:0 auto;">
				  <div style="font-size: 20px; font-weight: bold;font-family: '微软雅黑'">提成核算明细</div>
					<div style="margin-top:10px;">		
						<table style="width:90%;min-width:800px;margin:auto;">
							<tr>
								<td class="vert">序号</td>
								<td class="vert">销售区域</td>
								<td class="vert">销售年月</td>
								<td class="vert">本期提成</td>
								<td class="vert">上期提成</td>
								<td class="vert">任务量</td>
								<td class="vert">完成量</td>
								<td class="vert">折标数</td>
								<td class="vert">完成率</td>
								<td class="vert">提车量</td>
								<td class="vert">市场系数</td>
								<td class="vert">核算比例</td>
								<td class="vert">核算日期</td>
							</tr>
							<c:if test="${not empty requestScope.model}">
							<c:forEach items="${requestScope.model.listDetail}" var="sales" varStatus="status">
							 <tr>
							   <td align="center">${status.index+1}</td>
							   <td align="center">${sales.areaName}</td>
							   <td align="center">${sales.yearMonth}</td>
							   <td align="center"><fmt:formatNumber value="${sales.money}" type="currency"/></td>
							   <td align="center"><fmt:formatNumber value="${sales.lastMoney}" type="currency"/></td>
							   <td align="center">${sales.taskTotal}</td>
							    <td align="center">${sales.contTotal}</td>
							   <td align="center">${sales.calcTotal}</td>
							   <td align="center">${sales.compRate}%</td>
							   <td align="center">${sales.kuout}</td>
							   <td align="center">${sales.quotiety}</td>
							   <td align="center">${sales.degree}%</td>
							   <td align="center"><fmt:formatDate value="${sales.clacDate}" pattern="yyyy-MM-dd"/></td>
							 </tr>
							</c:forEach>
							<tr>
							 <td align="center" colspan="3">总计</td>
							 <td align="center"><fmt:formatNumber value="${requestScope.model.totalMoney}" type="currency"/></td>
							 <td align="center" colspan="10"></td>
							</tr>							
							</c:if>
							<c:if test="${empty requestScope.model}">
								<tr><td colspan="10">查无资料！</td></tr>
							</c:if>
						</table>
					</div>
				</div>
		</div>
	</div>	
	<!-- 
	
	salesMap.put("contTotal", sales.getContTotal2());
        salesMap.put("calcRateCount", sales.getCalcRateCount2());
        salesMap.put("kuout", sales.getKuout2());
        salesMap.put("money", sales.getMoney2());
        salesMap.put("lastMoney", sales.getMoney1());
        salesMap.put("clacDate", sales.getJs2Date());
      }
      
      salesMap.put("areaName", sales.getAreaName());
      salesMap.put("quotiety", sales.getQuotiety());
      salesMap.put("yearMonth", sales.getYearMonth());
	 -->
    <input id="sysYearMonth" name="sysYearMonth" type="text" value="${requestScope.sysYearMonth}">
	</form>
</body>
</html>