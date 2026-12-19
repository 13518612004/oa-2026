<%--
  Created by IntelliJ IDEA.
  User: zhl
  Date: 2022/4/11
  Time: 16:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<html>
<head>
</head>
<body>
<div style="width:500px;text-align:right;margin-top:5px;float: right;margin-right: 10px">
  <span>共<span id="totalCount"></span>条&nbsp;&nbsp;&nbsp;每页
    <select id="pageSize" name="pageSize">
      <option value="10">10</option>
      <option value="20">20</option>
      <option value="50">50</option>
      <option value="100">100</option>
    </select>&nbsp;&nbsp;条&nbsp;&nbsp;<span id="cPage"></span>/<span id="tPage"></span>页</span>
  <input type="button" id="first" name="first" value="首页" disabled>
  <input type="button" id="prev" name="prev" value="上一页" disabled>
  <input type="button" id="next" name="next" value="下一页">
  <input type="button" id="last" name="last" value="尾页">
</div>
<input type="hidden" id="pageIndex" name="pageIndex" value="1">
<input type="hidden" id="totalPage" value="1">
</body>
</html>
