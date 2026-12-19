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
<link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
<link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<style type="text/css">
body {
	font-size: 14px
}

tr:nth-child(2n) {background:#E9E9E9;}/*D5EBF9*/

.htlb {
  cursor:pointer;
  display:inline-block;
  width:100%;
}
.htlb:hover{background:#E3F2BB;}
</style>
<script type="text/javascript">
	$(function() {
		// 引入日历盒
	  $("#dateBox").DateTimePicker();

		$("#home").click(function() {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});
		
		$("#toTop").click(function() {
			backTop();
		});

		// 查询
		$("#query").click(function () {
      // 去除查询字段空格
			myTrim("title");
      myTrim("bankName");
      myTrim("zzr");
      showLoader();
      commit2("ysList", "getYsList");
    });
	});

  // 回到页面最顶端
	backTop = function() {
	  // $(window).scrollTop(500);
		$('body,html').animate({scrollTop: $('#page1').offset().top}, 200);
	};
  
  // 预收详情
  ysDetail = function(id) {
	  //window.location = "getContractDetail?hid="+id;
	  $("#ysId").val(id);
			showLoader();
			commit2("ysList", "getYsById");
  }
</script>
</head>
<body>
	<div data-role="page" id="page1">
		<form id="ysList" data-ajax="false">
			<div data-role="header" data-position="fixed">
				<a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
					<c:choose>
						<c:when test="${status eq 1}"><h1 style="color:#0000FF">预收待审</h1></c:when>
						<c:when test="${status eq 2}"><h1 style="color:#008000">预收通过</h1></c:when>
						<c:when test="${status eq 3}"><h1 style="color:#F85016">预收不过</h1></c:when>
					</c:choose>
				<a href="#searchPanel" data-icon="search" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-search ui-btn-icon-left">检索</a>
			</div>
			<div class="red">${msg}</div>
			<div data-role="panel" id="searchPanel" data-display="push" data-position="right" data-position-fixed="true">
			  <div class="ui-filterable">
			    <label for="titleQ">主题：</label>
			    <input id="titleQ" name="titleQ" data-type="search" placeholder="模糊检索条件" value="${titleQ}">
			  </div>
			  <div class="ui-filterable">账号：
			    <input id="bankName" name="bankName" data-type="search" placeholder="模糊检索条件" value="${bankName}">
			  </div>

				<div class="ui-filterable">转账人：
					<input id="zzrQ" name="zzrQ" data-type="search" placeholder="模糊检索条件" value="${zzrQ}">
				</div>

				<div style="text-align:center; width:100%;">
					<a href="#" id="query" data-role="button" data-icon="search" data-inline="true" style="width:50px">查询</a>
				</div>
			</div>
			
			<div data-role="content">				
				<c:if test="${not empty requestScope.ysList}">
					<table data-role="table" data-mode="" class="ui-responsive" id="myTable">
					  <tbody>		      
							<c:forEach items="${requestScope.ysList}" var="ys" varStatus="status">
								  <tr id="${ys.id}">
	                  <td>
	                    <div id="${ys.id}" class="htlb" style="" onclick="ysDetail(${ys.id})">
	                      <span>${status.index+1}.</span>
	                      <span style="font-size:.9em">
													<c:choose>
														<c:when test="${fn:length(ys.title) ge 36}">${fn:replace(ys.title, '有限公司', '..')}</c:when>
														<c:otherwise>${ys.title}</c:otherwise>
													</c:choose>
												</span>
											</div>
											<div style="width:100%;padding: 2px;margin-top:1px;margin-bottom:1px;">
												<c:choose>
													<c:when test="${ys.status eq 1}"><span style="float: left;color: #1ba1e2">未入账</span></c:when>
													<c:when test="${ys.status eq 2}"><span style="float: left;color: green">已入账</span></c:when>
													<c:when test="${ys.status eq 3}"><span style="float: left;color: #FF0000">不通过</span></c:when>
												</c:choose>
												<span style="margin-left:1em">${ys.bankName}</span>
												<span style="float: right">
														${ys.createUser}
												</span>
											</div>
	                  </td>
	                </tr>
							</c:forEach>
					  </tbody>
					</table>
				</c:if>
				<c:if test="${empty requestScope.ysList}">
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
              <a href="#" onclick="mHome()" data-icon="home"></a>
            </li>
		      </ul>
		    </div>
	    </div>

      <%--预收id--%>
			<input type="hidden" id="ysId" name="ysId">

			<input type="hidden" id="status" name="status" value="${status}">
    </form>
    <div id="dateBox"></div>
  </div>
</body>
</html>