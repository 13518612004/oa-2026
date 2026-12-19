<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>" type="text/css"></link>
  <%--<link rel="stylesheet" href="<c:url value='/css/m_style.css'/>" type="text/css"></link>--%>

  <script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>


  <style type="text/css">
    body {
      font-size: 16px
    }

    .red {
      color: red
    }

    .even {
      background: #E9E9E9;
    }

    input::-webkit-outer-spin-button,
    input::-webkit-inner-spin-button {
    / / chrome -webkit-appearance: none;
      appearance: none;
      margin: 0;
    }

    input::-webkit-inner-spin-button {
      -webkit-appearance: textfield;
    }

    input[type="number"] {
      -moz-appearance: textfield;
    }

  </style>
  <script type="text/javascript">
    $(function () {

      $("tbody tr:even").addClass("even");
    });
    // $ end
  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="planTiche" data-ajax="false">
    <div data-role="header" data-position="fixed">
      <a href="#" onclick="backHome()" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>提车申请明细</h1>
      <a href="#" onclick="backTop()" data-position-to="window" data-rel="popup" data-icon="arrow-u" data-inline="true"
         class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
    </div>

    <!-- 提示信息开始 -->


    <!-- 提示信息结束 -->
    <p></p>
    <table data-role="table" data-mode="" class="ui-responsive" id="myTable1">
      <tbody>
      <tr>
        <td style="width: 40%">申请主题:</td>
        <td style="width: 60%">${tiche.title}</td>
      </tr>
      <tr>
        <td>预提车日期：</td>
        <td><fmt:formatDate value="${tiche.ytcrq}" pattern="yyyy-MM-dd"/> ${tiche.addName}</td>
      </tr>
      <tr>
        <td>申请状态：</td>
        <td>
          <c:choose>
            <c:when test="${tiche.status eq 1}">申请中</c:when>
            <c:when test="${tiche.status eq 2}">已接收</c:when>
            <c:when test="${tiche.status eq 3}">已退回</c:when>
            <c:when test="${tiche.status eq 4}">已发车</c:when>
          </c:choose>
        </td>
      <tr>
        <td>发运目的地：</td>
        <td>${tiche.mdd}</td>
      </tr>
      <tr>
        <td>功能选项：</td>
        <td>
          <c:choose>
            <c:when test="${tiche.gnxx eq 1}">提车</c:when>
            <c:when test="${tiche.gnxx eq 2}">调拨</c:when>
          </c:choose>
        </td>
      </tr>
      <tr>
        <td>牵引车头：</td>
        <td>
          <c:choose>
            <c:when test="${tiche.qyct eq 1}">自备</c:when>
            <c:when test="${tiche.qyct eq 2}">厂配</c:when>
          </c:choose>
        </td>
      </tr>
      <tr>
        <td>提车类型：</td>
        <td>
          <c:choose>
            <c:when test="${tiche.tclx eq 1}">发运</c:when>
            <c:when test="${tiche.tclx eq 2}">自提</c:when>
          </c:choose>
        </td>
      </tr>
      <tr>
        <td>发运方式：</td>
        <td>
          <c:choose>
            <c:when test="${tiche.fyfs eq 1}">单台</c:when>
            <c:when test="${tiche.fyfs eq 2}">背车</c:when>
          </c:choose>
        </td>
      </tr>
      </tr>
      <tr>
        <td>提车明细：</td>
        <td>
          <c:forEach items="${tiche.tcmxList}" var="tcmx">
            ${tcmx}<br>
          </c:forEach>
        </td>
      </tr>
      <tr>
        <td>提车备注：</td>
        <td>
          <textarea>${tiche.tcbz}</textarea>
        </td>
      </tr>
      <tr>
        <td>接收：</td>
        <td><fmt:formatDate value="${tiche.jsDate}" pattern="yyyy-MM-dd"/><c:out value="${tiche.jsName}" default="无"/></td>
      </tr>
      <tr>
        <td>发车：</td>
        <td><fmt:formatDate value="${tiche.fcDate}" pattern="yyyy-MM-dd"/><c:out value="${tiche.fcName}" default="无"/></td>
      </tr>
      </tbody>
    </table>
  </form>
  <div id="dateBox"/>
</div>
</body>
</html>