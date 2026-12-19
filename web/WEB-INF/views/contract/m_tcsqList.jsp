<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1.0,user-scalable=no">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>" type="text/css"></link>
  <link rel="stylesheet" href="<c:url value='/css/m_style.css'/>" type="text/css"></link>

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <style type="text/css">
    .even{background:#E9E9E9;} /*D5EBF9*/
    .odd{background:#FFFFEE;}
  </style>
  <script type="text/javascript">
    $(function () {
      $("#query").click(function () {
        commit2("planTiche", "getTicheList");
      });
    });
    // $ end

    // 查询提车明细
    function ticheDetail(id) {
      $("#ticheId").val(id);
      commit2("planTiche", "getTicheDetail");
    }
  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="planTiche" data-ajax="false">
    <div data-role="header" data-position="fixed">
      <a href="#myConfirm" onclick="backHome()" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>提车申请列表</h1>
      <a href="#searchPanel" data-icon="search" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-search ui-btn-icon-left">检索</a>
    </div>

    <div id="searchPanel" data-role="panel" data-display="push" data-position="right">
      <div class="ui-content">
        <label>申请主题：</label>
        <input id="title" name="title" data-type="search" placeholder="根据主题模糊查询"/>
        <label>申请状态：</label>
        <select id="status" name="status">
          <option value="">请选择</option>
          <option value="1">申请中</option>
          <option value="2">已接收</option>
          <option value="3">已退回</option>
          <option value="4">已发车</option>
        </select>

        <input type="button" id="query" value="查询" />
      </div>
    </div>


    <div data-role="main">
      <div data-role="content">
        <c:if test="${not empty requestScope.ticheList}">
          <table data-role="table" data-mode="" class="ui-responsive" id="ticheTable">
            <tbody>
            <c:forEach items="${requestScope.ticheList}" var="tiche" varStatus="status">
              <tr id="${tiche.id}" onclick="ticheDetail(${tiche.id})" <c:if test="${status.index%2 == 0}">class="even"</c:if>>
                <td>
                  <div id="${tiche.id}" class="htlb">
                    <span>${status.index+1}.${tiche.title}</span>
                    <span style="float: right;">${tiche.addName}</span>
                  </div>
                  <div style="width:100%;padding: 2px;margin-top:1px;margin-bottom:1px;">
                    <span>
                      <c:choose>
                        <c:when test="${tiche.status eq 1}">申请中</c:when>
                        <c:when test="${tiche.status eq 2}">已接收</c:when>
                        <c:when test="${tiche.status eq 3}">已退回</c:when>
                        <c:when test="${tiche.status eq 4}">已发车</c:when>
                      </c:choose>
                    </span>
                    <span style="float: right"><fmt:formatDate value="${tiche.ytcrq}" pattern="yyyy-MM-dd"/></span>
                  </div>
                </td>
              </tr>
            </c:forEach>
            </tbody>
          </table>
        </c:if>
        <c:if test="${empty requestScope.ticheList}">
          <div>查无资料！</div>
        </c:if>
      </div>

    <%-- 车辆信息列表开始 --%>
    <div data-role="panel" id="overlayPanel" data-display="push" data-position="left" data-position-fixed="true">
      <h3>车辆信息</h3>
      <div class="ui-filterable">
        <input type="number" id="myFilter" data-type="search" placeholder="合同号搜索"/>
        <input type="button" id="query" value="查询">
      </div>
      <ul id="list" data-role="listview" data-filter="false" data-autodividers="true" data-inset="true">
        <li>
          <a href="#" onclick="comClick(this);" class="ui-btn" style="white-space:pre" id="自备">自备</a>
        </li>
      </ul>
      <div id="noData" style="display: none">查无资料！</div>
    </div>
    <%-- 车辆信息列表结束--%>

    <%--记录提车id--%>
    <input type="hidden" id="ticheId" name="ticheId">
  </form>
  <div id="dateBox"/>
</div>
</body>
</html>