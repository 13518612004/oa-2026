<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车-生产进度查</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<%--<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css">--%>
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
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
  border: 1px solid #f00;
}
.qhead ul {
  width: 800px;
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
</style>
<script type="text/javascript">
  $(function() {
    
   // $("tbody tr:odd").addClass("even");
    
    // 查询
    $("#query").click(function() {
    	    	
    	$("#paramTeamName").val($(".selectp").html());
      commit("taskList", "getPushContract");
    });
  });
  
</script>
</head>
<body>
  <form id="taskList">
  <div class="main">
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">生产管理 > 进度查询</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="text-align:center;margin:0 auto;">
        <table style="width: 100%;margin:auto;">
          <c:if test="${!empty requestScope.dataModel}">
            <tr>
              <td width="20%" align="right">合同号：</td>
              <td width="15%">${dataModel.contract.contractNo}</td>
              <td width="15%" align="right">车型：
              <td width="20%">${dataModel.contract.typeName}</td>
              <td width="15%" align="right">完成进度：
              <td width="15%">${dataModel.contract.degree}%</td>              
            </tr>
            <tr>
              <td width="12%" align="right">下计划日期：</td>
              <td width="10%"><fmt:formatDate value="${dataModel.contract.planDate}" pattern="yyyy-MM-dd"/></td>
              <td width="12%" align="right">派工日期：</td>
              <td width="10%"><fmt:formatDate value="${dataModel.contract.pushDate}" pattern="yyyy-MM-dd"/></td>
              <td width="12%" align="right">完成日期：</td>
              <td width="10%"><fmt:formatDate value="${dataModel.contract.finishDate}" pattern="yyyy-MM-dd"/></td>
            </tr>
          </c:if>            
        </table>
        
        <table style="width: 100%;margin:auto; margin-top: 5px;">
          <tr>
            <td colspan="20" style="text-align: center;font-size: 18px;font-weight: bold;font-family: '微软雅黑'">生产进度明细</td>
          </tr>
          <c:if test="${!empty requestScope.dataModel}">
            <tbody>
              <c:forEach items="${requestScope.dataModel.progressList}" var="pro" varStatus="status">
              <td align="center" class="vert">${pro.name}</td>
              </c:forEach>
            </tbody>
            <tr> <!-- style="background-color:#7FD43E" -->
              <c:forEach items="${requestScope.dataModel.progressList}" var="pro" varStatus="status">
                <td align="center"
									<c:choose>
									<c:when test="${!empty pro.recordDate}"></c:when>
									<c:otherwise>style="color:#FF3F33"</c:otherwise>
									</c:choose>>
									<c:choose>
                  <c:when test="${!empty pro.recordDate}"><fmt:formatDate value="${pro.recordDate}" pattern="yyyy-MM-dd"/></c:when>
                  <c:otherwise>未完成</c:otherwise>
                  </c:choose>
                </td>
              </c:forEach>
            </tr>
          </c:if>
        </table>
      </div>
    </div>
  </form>
</body>
</html>