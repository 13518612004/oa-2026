<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
<meta name="viewport"content="width=device-width, initial-scale=1"/>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css"></link>
<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css"></link>
<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery-3.3.1.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<style type="text/css">
  body {
	font-size: 16px;
}
  input {
    height: 2.5em;
    border-radius:5px;
  }
</style>
<script type="text/javascript">
  $(function() {
    
    $("#userName").focus();
    
    // 继续查询
    $("#come").click(function() {
    	
    	$("#result").hide(500);
    	$("#info").show(500);
    });
    
    // 查询
    $("#query").click(function() {
      
      if ($("#userName").val() == "") {
        
        $("#message").html("【用户名】不能为空！");
         return;
      }
      if ($("#password").val() == "") {
        $("#message").html("【密码】不能为空！");
         return;
      }

      if ($("#contractNo").val() == "") {
        $("#message").html("【合同号】不能为空！");
         return;
      }
      commit("mobileSearch", "mobileSearch");
    });
  });
  
</script>
</head>
<body>
  <form id="mobileSearch">
    <div style="width: 100%;height: 100%;overflow: hidden">
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">生产进度查询</p>
      </div>
      <div id="message" style="color: red;margin:0 auto;">${message}</div>
      <div style="width: 100%;height: 95%;overflow: auto">
       <table id="info" style="border:0;width: 100%;
       <c:if test="${!empty requestScope.dataModel}">
        display: none
       </c:if>">
         <tr>
           <td align="right">用户名：</td>
           <td><input type="text" id="userName" name="userName" value="${param.userName}"></td>
         </tr>
         <tr>
           <td align="right">密码：</td>
           <td><input type="password" id="password" name="password" value="${param.password}"></td>
         </tr>
         <tr>
           <td align="right">合同号：</td>
           <td><input type="text" id="contractNo" name="contractNo"  value="${param.contractNo}"></td>
         </tr>
         <tr>
           <td colspan="2" align="center">
            <input type="button" id="query" name="query" value="查询">
           </td>           
         </tr>
       </table>
      
				<div id="result" style="width:100%;text-align: center;margin: auto; 
					<c:if test="${empty requestScope.dataModel}">
						display: none
					</c:if>">
	        <table style="width: 100%;">
		        <c:if test="${!empty requestScope.dataModel}">
		          <tr>
								<td width="18%" align="right" class="font-12">合同号</td>
								<td width="24%">${dataModel.contract.contractNo}</td>
			          <td width="18%" align="right" class="font-12">车  型</td>
	              <td width="40%">${dataModel.contract.typeName}</td>
              </tr>
              <tr>
	              <td align="right" class="font-12">进  度</td>
	              <td>${dataModel.contract.degree}%</td>
	              <td align="right" class="font-12">计划日</td>
	              <td><fmt:formatDate value="${dataModel.contract.planDate}" pattern="yyyy-MM-dd"/></td>	              
              </tr>
              <tr>
                <td align="right" class="font-12">派工日</td>
                <td><fmt:formatDate value="${dataModel.contract.pushDate}" pattern="yyyy-MM-dd"/></td>
                <td align="right" class="font-12">完成日</td>
                <td><fmt:formatDate value="${dataModel.contract.finishDate}" pattern="yyyy-MM-dd"/></td>
              </tr>
		        </c:if>
	        </table>     
	        <table style="width: 100%;margin:auto; margin-top: 5px;">
	          <tr>
	            <td colspan="20" style="text-align: center;font-size: 18px;font-weight: bold;font-family: '微软雅黑'">生产进度明细</td>
	          </tr>
	          <tr>
	           <td class="vert" width="20%" align="center">序号</td>
	           <td class="vert" width="30%" align="center">工序</td>
	           <td class="vert" width="50%" align="center">完成日期</td>
	          </tr>
	          <c:if test="${!empty requestScope.dataModel}">
	            <c:forEach items="${requestScope.dataModel.progressList}" var="pro" varStatus="status">
		            <tr>
		              <td align="center">${status.index+1}</td>
		              <td align="center">${pro.name}</td>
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
		            </tr>            
	            </c:forEach>
	          </c:if>
	        </table>
	        <div style="width: 100%; text-align: center;margin-top:5px">
	          <input type="button" id="come" value="继续查询">
	        </div>
        </div>
      </div>
    </div>
  </form>
</body>
</html>