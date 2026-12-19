<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%> 
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>登录用户</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery-3.3.1.min.js'/>"></script>
<style type="text/css">
.even{background:#E9E9E9;}
</style>
<script type="text/javascript">
$(function() {
	
	$("table tr:even").addClass("even");
})
</script>
</head>
<body>
	<form id="user">
		<div class="main">
			<c:import url='../main/top.jsp' />
			<div style="width:100%;height:90%; text-align: center; margin: auto;margin-top:5px;overflow: auto;">
<%-- 			-${fn:length(requestScope.users)}- --%>
				<c:import url="../main/left.jsp"/>
        <table style="width:60%;min-width:800px;margin:auto;">
          <tr>
            <td class="vert">序号</td>
            <td class="vert">账号</td>
            <td class="vert">用户名</td>
            <td class="vert">登录IP</td>
            <td class="vert">操作时间</td>
            <td class="vert">请求连接</td>
          </tr>
          <c:forEach items="${requestScope.users}" var="user" varStatus="status">
	          <tr>
	            <td align="center">${status.index+1}</td>
	            <td align="center">${user.userName}</td>
	            <td align="center">${user.name}</td>
	            <td align="center">${user.ip}</td>
<%-- 	            <jsp:useBean id="now" class="java.util.Date" scope="page"/> --%>
	            <td align="center">${user.lastDateTime}</td>
	            <td align="left">${user.url}</td>
	          </tr>
          </c:forEach>
        </table>
			</div>
		</div>
	</form>
</body>
</html>