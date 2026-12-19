<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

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
.even{background:#D5EBF9;}
 
.odd{background:#FFFFEE;}
 
.selected{background:#FF9900;}

table tbody tr:HOVER {
  background:#FFFFEE;
}

/* p标签 */
.selectp {
  cursor: pointer;
  border: 1px solid #95D2FF;
}

/* 查询表头 */
.qhead {
  width: 100%;
  height: 35px;
  margin: 0 auto;
/*   border: 1px solid #f00;  */
}
.qhead ul {
  width: 80%;
  height: auto;
  margin:0 auto;
/*   float: left; */
  text-align: center;
/*   border: 1px solid #f00; */
}

.qhead ul li {
  width: 100px;
  height: auto;
  float: left;
  background-color: #fff;
  text-align: center;
/*    border: 1px solid #ff0; */

  list-style-type: none;
   font-size: 12px;
   color: black;
/*    background-color: #CCFFFF; */
   border-bottom: 1px solid #fff;
/*    filter：alpha(opacity=80); */
/*    height: 25px; */
   padding-top:5px;
}

.qhead ul li p {
  font-weight:bold;
  text-align: center;
/*   border: 1px solid #f00; */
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
	  
	  var total = $("#sumMoney").val();
	  if (total > 0) {
		  $("#totalMoney").html(daxie($("#sumMoney").val()));
	  }
	  $("tbody tr:odd").addClass("even");
    // 返回
    $("#query").click(function() {
    	commit("taskMoneyDetails", "getTeamMoney");
    });
  });
  
</script>
</head>
<body>
  <form id="taskMoneyDetails">
  <div class="main">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">生产管理 > 班组工时明细</p>
      </div>
      <div id="message" class="msg">${message}</div>
      <div style="margin-top: 3px;">
				<c:import url="../main/left.jsp"/>
        <div class="qhead">
          <ul>
            <li><span style="float:center;">生产班组名称：</span></li>
            <li style="width:120px;">
              <span style="float:center;font-weight:bold;">${param.teamName}</span>
            </li>
            <li><input type="button" id="query" name="query" value="返回"></li>
          </ul>
        </div>
      </div>
			<div class="detail">
			 <table style="width: 80%;margin:auto;">
				<thead>
				  <tr>
				  <td width="5%" class="vert">序号</td>
				  <td width="10%" class="vert">合同号</td>
				  <td width="10%" class="vert">生产号</td>
				  <td width="15%" class="vert">车型</td>
				  <td width="10%" class="vert">工序</td>
				  <td width="10%" class="vert">工时费</td>
				  <td width="10%" class="vert">登记日期</td>
				  <td width="10%" class="vert">登记人员</td>
				  <td width="20%" class="vert">备注</td>
				 </tr>
				</thead>
				<c:if test="${!empty requestScope.moneyDetails}">
				<!-- 做工资相加 --><c:set var="sumMoney" value="0" />
				<c:forEach items="${requestScope.moneyDetails}" var="detail" varStatus="status">
				<tbody>
				  <tr>
					  <td align="center">${status.index+1}</td>
						<td align="center">${detail.contractNo}</td>
						<td align="center">
              <c:choose>
                 <c:when test="${!empty detail.prodNo}">${detail.prodNo}</c:when>
                 <c:otherwise><span style="color:red">无数据</span></c:otherwise>
               </c:choose>
            </td>
						<td align="center">${detail.typeName}</td>
						<td align="center">${detail.processName}</td>
						<td align="center">
						 <fmt:formatNumber value="${detail.money}" type="currency"/>
						<c:set var="sumMoney" value="${sumMoney + detail.money}"/>
						</td>
						<td align="center">
						  <fmt:formatDate value="${detail.recordDate}" pattern="yyyy-MM-dd"/>
						</td>
						<td align="center">${detail.userName}</td>
						<td align="center">${detail.remark}</td>
					</tr>
					</tbody>
					</c:forEach>
					<tr>
					  <td align="center" colspan="4" style="font-weight: bold;">总计</td>
					  <td style="text-align: center;color: red;font-weight: bold;">
							<fmt:formatNumber value="${sumMoney}" type="currency" />
					  </td>
					  <td align="center">
					  	<input type="hidden" id="sumMoney" value="${sumMoney}">
              <span id="totalMoney" style="font-weight:bold;color:red"></span>
            </td>
					  <td colspan="10"></td>
					</tr>
					</c:if>
					<c:if test="${empty requestScope.moneyDetails}">
					<tr>
					  <td colspan="20">查无资料！</td>
					</tr>
					</c:if>
				</table>
			<div style="margin-top: 10px;">&nbsp;</div>
			</div>
      <input type="hidden" id="recordMonth" name="recordMonth" value="${param.recordMonth}">
    </div>
  </form>
</body>
</html>