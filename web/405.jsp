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
  overflow:text;
	display: flex;
  justify-content: center;
  align-items: center;
  width: 100%;
  height: 100%;
  background: url('/oa/img/404.png') no-repeat;
  cursor: pointer;
}

.backHome {
	position: absolute;
	width: 90px;
	height: 30px;
	margin-top: 60px;
	margin-left: 5px;
}

.backHome:HOVER {
	cursor: pointer;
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
		<div class="box1" onclick="backHomeClick();"></div>
	</form>
</body>
</html>