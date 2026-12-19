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
/*   border: 1px solid #f00; */
}
.qhead ul {
  width: 80%;
  height: auto;
  margin:0 auto;
/*   float: left; */
  text-align: center;
}

.qhead ul li {
  width: 100px;
  height: auto;
  float: left;
  background-color: #fff;
  text-align: center;
/*   border: 1px solid #f00; */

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

.selectpd {
  display:none;
  position:absolute;
  margin-left:0px;
  margin-top: -1px;
}

.selectpd ul {
  width: 100px;
  height: auto;
  float: left;
}

.selectpd ul li {
  width: 100px;
  height: 20px;
  float: left;  
  cursor: pointer;
  background-color: #ddd;
}
.selectpd ul li:HOVER {
	background-color: #5dd;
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
	  $("#totalMoney").html(daxie($("#sumMoney").val()));
	  jeDate("#recordMonth",{
		  isinitVal:true,
	        format: "YYYY-MM"});
    $("tbody tr:odd").addClass("even");
    $("#contractNo").focus();   
    //$("span").html(DX(${sumMoney}));
   
    // 查询
    $("#query").click(function() {
    	commit("taskMoney", "getTeamMoney");    	
    });
    
    // 详情
    $("a").click(function() {
    	$("#teamId").val($(this).attr("val"));
    	$("#teamName").val($(this).attr("team"));
    	
    	commit("taskMoney", "getTeamMoneyDetail");
    });
  });
  
</script>
</head>
<body>
  <form id="taskMoney">
  <div class="main">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">生产管理 > 班组工资</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="margin-top: 3px;">
          <c:import url="../main/left.jsp"/>
          <div class="qhead">
            <ul>
              <li><span>生产年月：</span></li>
              <li>
                <input type="text" class="text" id="recordMonth" name="recordMonth"  value="${param.recordMonth}">
              </li>
              <li><input type="button" id="query" name="query" value="查询"></li>
            </ul>
            </div>
          </div>
          <div class="detail">
          <table style="width: 80%;margin:auto;">
            <thead>
              <tr>
              <td width="20%" class="vert">序号</td>
              <td width="30%" class="vert">班组</td>
              <td width="25%" class="vert">工时费</td>
              <td width="25%" class="vert">查看</td>
              </tr>
            </thead>
            <c:if test="${!empty requestScope.taskMoney}">
              <!-- 做工资相加 --><c:set var="sumMoney" value="0" />
              <c:forEach items="${requestScope.taskMoney}" var="money" varStatus="status">
                <tbody>
                  <tr>
                  <td align="center" width="10%">${status.index+1}</td>
                  <td align="center" width="20%">${money.teamName}</td>
                  <td align="center" width="10%">
                    <fmt:formatNumber value="${money.totalMoney}" type="currency"/>
                    <c:set var="sumMoney" value="${sumMoney + money.totalMoney}"/>
                  </td>
                  <td align="center" width="10%">
                    <a href="#"  id="detail${status.index+1}" val="${money.teamId}" team="${money.teamName}">详情</a>
                  </td>
                  </tr>
                </tbody>
              </c:forEach>
              <tr>
                <td align="center" colspan="2" style="font-weight: bold;">总计</td>
                <td style="text-align: center;color: red;font-weight: bold;">
                  <fmt:formatNumber value="${sumMoney}" type="currency" />
                </td>
                <td align="center">
                	<input type="hidden" id="sumMoney" value="${sumMoney}">
                	<span id="totalMoney" style="font-weight:bold;color:red"></span>
                </td>
              </tr>
            </c:if>
            <c:if test="${empty requestScope.taskMoney}">
	            <tr>
	              <td colspan="20">查无资料！</td>
	            </tr>
            </c:if>
          </table>
        </div>
    </div>
    <input type="hidden" id="teamId" name="teamId">
    <input type="hidden" id="teamName" name="teamName">
  </form>
</body>
</html>