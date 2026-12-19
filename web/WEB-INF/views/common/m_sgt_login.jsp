<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>蒙阴山果甜</title>

<%--<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">--%>
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
<%--<link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">--%>
<%--<link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">--%>
<%--<link rel="stylesheet" href="<c:url value="/css/datebox.css"/>" type="text/css">--%>

<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
<%--<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>--%>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<%--<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>--%>
<%--<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>--%>
<%--<script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>--%>
<%--<script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>--%>
<%--<script type="text/javascript" src="<c:url value='/js/datebox.js'/>"></script>--%>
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
		// $('#userName').val(width)
    // $('#phone').val(height)
    // $('#page1').css("width", width+'px');
    // $('#page1').css("height", height+'px');
		$('#page1').css('background-image', 'url("/oa/img/sgt_login.jpg")');
		$('#page1').css('background-repeat', 'repeat');
		$('#page1').css('object-fit', 'contain');

		$('#commit').click(function () {
      $("#form").attr("method", "post");
      $("#form").attr("action", 'getQuan');
      $("#form").submit();
    });

		if ("${flag}" == "true") {

		  alert("您已领取优惠券");
      $('#commit').html("您已领取优惠券");
      $('body').remove();
    }
  });
</script>
</head>
<body>
	<div data-role="page" id="page1">
		<form id="form"  data-ajax="false">
			<div data-role="main">
				<div style="margin-top: 50%;">
					<div style="margin:auto; width: 50%;">
						<input type="text" id="userName" name="userName" placeholder="姓名" value="${userName}">
					</div>
					<div style="margin:auto; width: 50%;margin-top: 4%">
						<input type="number" id="phone" name="phone" placeholder="电话" value="${phone}">
					</div>
					<div style="margin:auto; width: 30%;margin-top: 4%">
						<a href="#" id="commit" data-role="button">领取优惠券</a>
					</div>
				</div>
			</div>
		</form>
	</div>
</body>
</html>