<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css"></link>
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css"></link>
<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
<script type="text/javascript">
	$(function() {
		$("#erpUserName").focus();
		
		
		$('#loginForm').bind('keyup', function(event) {
			if (event.keyCode == "13") {
				//回车执行查询
				$('#logon').click();
			}
		});
			
		
		var userFlag = false;
		var pwFlag = false;
		
		$("#logon").click(function() {
			
			if ($("#erpUserName").val().trim() == "") {
				
				$("#erpUserName").val("");
				$("#erpUserName").focus();
				$("#erpUserName").css("background-color", "#FF0000");
				$("#userName").show();
				return;
			}
			else {
				
				$("#userName").hide();
				$("#erpUserName").removeAttr("style");
			}
			
			if ($("#erpPassword").val().trim() == "") {
				
				$("#erpPassword").val("");
				$("#erpPassword").focus();
				$("#erpPassword").css("background-color", "#FF0000");
				$("#pw").show();
				return;
			}
			else {
				
				$("#erpPassword").removeAttr("style");
			}
			$("#loginForm").attr("method", "post");
			$("#loginForm").attr("action", "<c:url value='erpLogin'/>");
			$("#loginForm").submit();
		});
	});
	
</script>
</head>
<body>
	<form id="loginForm" action="<c:url value='erpLogin'/>" method="post">
		<div style="width:400px;margin:0 auto;border: solid 1px #ffccee;">
			<div style="margin-top: 20px">
				<span style="padding-left:10px;">用户名：</span>admin
				<input style="width:150px;" type="text" id="erpUserName" name="erpUserName" value="${param.erpUserName}">
				<span id="userName" style="color:red;display: none;">请输入用户名！</span>
			</div>
			<div style="margin-top: 20px">
				<span style="padding-left:10px;">密  码：</span> 
				<input type="password" id="erpPassword" name="erpPassword" value="${param.erpPassword}" style="width:150px;margin-left: 15px">
				<span id="pw" style="color:red;display: none;">请输入密码！</span>
			</div>
			<div style="margin-top: 20px;">
				<input type="reset" id="reset" value="还原" style="margin-left: 7em">
				<input type="button" id="logon" value="登录" style="margin-left: 1em">
			</div>
			<div>
				<span style="color:red">${data.message}</span>
			</div>
		</div>
	</form>
</body>
</html>