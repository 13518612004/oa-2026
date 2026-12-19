<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<%--调车列表
20200425 zhangl
--%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value="/css/datebox.css"/>" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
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

</style>
<script type="text/javascript">
	$(function() {

    // 初始化日历盒
    $('.mdater').mdater();

    // 隔行变色
    $("tbody tr:even").addClass("even");
		
		$("#home").click(function() {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});
	});

  // 调车详情
  htDetail = function(id) {
	  $("#switchId").val(id);
			showLoader();
			commit2("switchList", "getSwitchDetail");
  };
  
  // 检索请求
  getSwitchList = function() {
	  commit2("switchList", "getSwitchList");
  }
	
</script>
</head>
<body>
	<div data-role="page" id="page1">
		<form id="switchList" data-ajax="false">
			<div data-role="header" data-position="fixed">
				<a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
				<c:choose>
				  <c:when test="${param.status eq 1}"><h1 style="color:#0000FF">调车审批</h1></c:when>
					<c:when test="${param.status eq -1}"><h1 style="color:#FF0000">调车不过</h1></c:when>
				  <c:when test="${param.status eq 2}"><h1 style="color:#008000">调车通过</h1></c:when>
				</c:choose>
				<a href="#searchPanel" data-icon="search" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-search ui-btn-icon-left">检索</a>
			</div>
			
			<div data-role="panel" id="searchPanel" data-display="push" data-position="right" data-position-fixed="true">
<%--<!-- 			    <h3 style="text-align:center;">检索条件</h3> -->--%>
			  <div class="ui-filterable">
			    <label for="contractNo">合同号：</label>
			    <input id="contractNo" name="contractNo" data-type="search" placeholder="模糊检索条件" value="${param.contractNo}">
			  </div>
			  <%--<div class="ui-filterable">客户（汽贸）：--%>
			    <%--<input id="companyName" name="companyName" data-type="search" placeholder="模糊检索条件" value="${param.companyName}">--%>
			  <%--</div>			  --%>
			   <label>调车审批日期：</label>
			   <div class="ui-grid-a">
           <div class="ui-block-a" style="width:20%;height:56px;text-align:center;margin: 0 auto;line-height:56px">
             <span>起始：</span>
           </div>        
           <div class="ui-block-b" style="width:80%;">
            <input class="mdater" type="text" id="bSpdate" name="bSpdate" data-type="date" readonly value='<c:out value="${param.bSpdate}" default="${requestScope.bSpdate}"/>'/>
           </div>
         </div>
			   <div class="ui-grid-a">
           <div class="ui-block-a" style="width:20%;height:56px;text-align:center;margin: 0 auto;line-height:56px">
             <span>截止：</span>
           </div>        
           <div class="ui-block-b" style="width:80%;height:40px">
            <input class="mdater" type="text" id="eSpdate" name="eSpdate" readonly value="${param.eSpdate}"/>
           </div>
         </div>
			   
			   <div style="text-align:center; width:100%;">
			     <a href="#" onclick="getSwitchList()" data-role="button" data-icon="search" data-inline="true" style="width:50px">检索</a>
			   </div>
			</div>

			<c:if test="${not empty message}"><div data-role="content" class="red">${message}</div></c:if>
			<div data-role="content">				
				<c:if test="${not empty requestScope.switchList}">
					<table data-role="table" data-mode="" class="ui-responsive" id="myTable">
					  <tbody>		      
						<c:forEach items="${requestScope.switchList}" var="tc" varStatus="status">
						<tr id="${tc.id}">
						  <td>
							<div id="${tc.id}" class="htlb" onclick="htDetail(${tc.id})">
							  <span>${status.index+1}、${tc.contractNo}</span>
							  <span style="float:right;">${tc.createName}</span>
							</div>
							<div style="width:100%;float:right;">
								<span style="float:left;">类型：
									<c:choose>
										<c:when test="${tc.type eq 1}"><span style="color:blue">跨区域调已定</span></c:when>
										<c:when test="${tc.type eq 2}"><span style="color:blue">跨区域调样车</span></c:when>
										<c:when test="${tc.type eq 3}"><span style="color:blue">本区域调已定</span></c:when>
										<c:when test="${tc.type eq 4}"><span style="color:blue">本区域调样车</span></c:when>
									</c:choose>
								</span>
								<c:if test="${tc.status eq 1}">
									<span style="float:right;color:blue">审批人:销售内勤</span>
								</c:if>
								<c:if test="${tc.status eq 2}">
									<span style="float:right;">审批日期:<span style="color:green"><fmt:formatDate value="${tc.spDate}" pattern="yyyy-MM-dd"/></span></span>
								</c:if>
							</div>
						  </td>
						</tr>
						</c:forEach>
					  </tbody>
					</table>
				</c:if>
				<c:if test="${empty requestScope.switchList}">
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
              <a href="#" onclick="window.location='init'" data-icon="home"></a>
            </li>
		      </ul>
		    </div>
	    </div>

			<!-- 合同列表id -->
			<input type="hidden" id="switchId" name="switchId">
			<!-- 查看状态 0：待审批 -1：审批不过 1：审批通过 -->
			<input type="hidden" id="ckType" value="${param.status}">
			<!-- 合同状态 -->
			<input type="hidden" id="cstatus" name="cstatus" value="${cstatus}">
			<!-- 类型 -->
			<input type="hidden" id="type" name="type" value="${type}">
			<%-- 权限状态 --%>
			<input type="hidden" id="status" name="status" value="${param.status}">
    </form>
  </div>
</body>
</html>