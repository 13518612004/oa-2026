<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>蒙阴山果甜</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<style type="text/css">
	#page1 {
	}
</style>
<script type="text/javascript">
	$(function() {
	  var height = $(document.body).height();
	  var width = $(document.body).width();
		console.log($(document.body).height());
		console.log($(document.body).width());

		$('#page1').css('background-image', 'url("/oa/img/sgt_login.jpg")');
		$('#page1').css('background-repeat', 'repeat');
		$('#page1').css('object-fit', 'contain');
  });
</script>
</head>
<body>
	<div data-role="page" id="page1">
		<form id="contract"  data-ajax="false">
			<div data-role="main">
        <img src="/oa/img/sgt_login.jpg">
			</div>
		</form>
	</div>
</body>
</html>