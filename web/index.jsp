<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
</head>
<script type="text/javascript">
  // 如果为竖屏，则跳转到手机页面
  window.onload = function () {
      if (document.body.clientWidth < document.body.clientHeight) {
          window.location = "/oa/m";
          return;
      }
      window.location = '<c:url value="initLogin"/>';
  }
</script>
<body>
</body>
</html>