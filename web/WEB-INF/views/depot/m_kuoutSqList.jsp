<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value="/css/datebox.css"/>" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/datebox.js'/>"></script>
<style type="text/css">
body {
	font-size: 16px
}

.even{background:#E9E9E9;} /*D5EBF9*/
 
.odd{background:#FFFFEE;}

.htlb {
  cursor:pointer;
  display:inline-block;
  width:100%;
}
.htlb:hover{background:#E3F2BB;}

/*文本居中*/
.tc {text-align:center;}
</style>
<script type="text/javascript">
	$(function() {

		// 隔行变色
		$("tbody tr:even").addClass("even");

		$("#home").click(function () {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});

		// 审批
		$('#query').click(function () {
        commit2("myform", "querykuoutSpDetail");
    });
  })
</script>
</head>
<body>
	<div data-role="page" id="page1">
		<form id="myform" data-ajax="false">
			<div data-role="header" data-position="fixed">
				<a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
				<h1>出库申请</h1>
        <c:if test="${hasSpRole and (mapData.kuout.complete1 eq 1) and (mapData.kuout.status eq 4)}">
				  <a href="#" id="query" data-icon="search" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-search ui-btn-icon-left">审批</a>
        </c:if>
			</div>
			<c:if test="${not empty message}">
				<div data-role="content" style="color:red">${message}</div>
			</c:if>

			<div data-role="content">
      <c:if test="${not empty requestScope.mapData}">
					<table data-role="table" data-mode="" class="ui-responsive" id="myTable">
					  <tbody>
            <tr>
              <td>出库主题：</td>
              <td>${mapData.kuout.title}</td>
            </tr>
            <tr>
              <td>出库编号：</td>
              <td>${mapData.kuout.ckbh}</td>
            </tr>
            <tr>
              <td>领料单位：</td>
              <td>${mapData.kuout.lldw}</td>
            </tr>
            <tr>
              <td>申请人员：</td>
              <td>${mapData.kuout.sqName}</td>
            </tr>
            <tr>
              <td>申请日期：</td>
              <td><fmt:formatDate value="${mapData.kuout.date7}" pattern="yyy-MM-dd HH:mm"/></td>
            </tr>
            <tr>
              <td>出库概要：</td>
              <td>${mapData.kuout.intro}</td>
            </tr>
            <tr>
              <td colspan="2" style="background-color:#EAF5FF;font-weight: bold;height: 2em">出库明细</td>
            </tr>

            <c:forEach items="${requestScope.mapData.kuoutSqList}" var="sq" varStatus="status">
              <%--<tr>--%>
                <%--<td>编号：</td>--%>
                <%--<td>${sq.pNo}</td>--%>
              <%--</tr>--%>
              <tr>
                <td>名称：</td>
                <td>${sq.pName}&nbsp;&nbsp;（${sq.pNo}）</td>
              </tr>
              <tr>
                <td>规格：</td>
                <td>${sq.pType}<c:if test="${empty sq.pType}">无</c:if></td>
              </tr>
              <tr style="border-bottom: 2px solid #468FA9">
                <td>数量：</td>
                <td><fmt:formatNumber value="${sq.sqNum}" pattern="#.#"/>${sq.pUnit}</td>
              </tr>
              <%--<tr style="border-bottom: 2px solid #468FA9">--%>
                <%--<td>单位：</td>--%>
                <%--<td>${sq.pUnit}</td>--%>
              <%--</tr>--%>
            </c:forEach>
          </tbody>
        </table>
      </c:if>

      <c:if test="${empty requestScope.mapData}">
      <div>查无资料！</div>
      </c:if>
			</div>

	    <%--footer --%>
	    <div id="footer" data-role="footer" data-position="fixed">
		    <div data-role="navbar">
		      <ul>
	          <li>
              <%--顶端--%>
	            <a href="#" onclick="backTop()" data-icon="arrow-u"></a>
	          </li>
	          <li>
              <%--主页--%>
              <a href="#" onclick="window.location='/oa/contract/init'" data-icon="home"></a>
            </li>
		      </ul>
		    </div>
	    </div>

      <input type="hidden" name="ord" value="${mapData.kuout.ord}">
    </form>
  </div>
</body>
</html>