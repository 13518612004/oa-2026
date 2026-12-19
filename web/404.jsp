<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<style type="text/css">
.box {
	background-color: #FF8C00;
	width: 100%;
	height: 900px;
	position: relative;
}

.box1 {
	overflow: hidden;
	display: flex;
	justify-content: center;
	align-items: center;
	width: 80%;
	height: 80%;
	background: url('${pageContext.request.contextPath}/img/404.png') no-repeat 4px 5px;
	cursor: pointer;
}

.backHome {
	position: absolute;
	width: 90px;
	height: 30px;
	margin-top: 42px;
	margin-left: -42px;
	/* 		border:1px solid red;	  */
}

.backHome:HOVER {
	cursor: pointer;
}




	#background
	{
		position: fixed;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		overflow: hidden;
		background-color: #211f1f;
		display:none\8;
	}
	#background .bg-photo
	{
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		display: none;
		overflow: hidden;
		-webkit-background-size: cover !important;
		-moz-background-size: cover !important;
		-o-background-size: cover !important;
		background-size: cover !important;
	}

	#background .bg-photo-1
	{
		background: url('${pageContext.request.contextPath}/img/404.png') no-repeat center center;
	}

	#background-ie {
		position: fixed;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		overflow: hidden;
		background-color: #211f1f;
	}
</style>
</head>
<script type="text/javascript">
	backHomeClick = function() {
		window.location = "/oa/backHome";
	}
</script>
<body>
	<form action="" method="post">
		<%--<div class="box1" onclick="backHomeClick();"></div>--%>

		<div id="background" onclick="backHomeClick();">
			<div class="bg-photo bg-photo-1" style="display: block;"></div>
		</div>
	</form>
</body>
</html>