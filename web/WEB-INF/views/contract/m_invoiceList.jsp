<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理-开票列表</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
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

/*文本居中*/
.tc {text-align:center;}
</style>
<script type="text/javascript">
	$(function() {

    // 回车关闭事件
    $(document).keydown(function (event) {
      if (event.keyCode == 13) {
        quyerHtList();
      }
    });

    // 变更日期初始化
		if ($('#version').val() == 1 && $('#bgrqBegin').val() == '') {
		    $('#bgrqBegin').val($('#firstDayOfMonth').val());
    }

    // 初始化日历盒
    $('.datebox').mdater();
		
		// 隔行变色
    $("tbody tr:even").addClass("even");
		
		$("#home").click(function() {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});
		
		$("#toTop").click(function() {
			backTop();
		});

    // 返回上次点击位置
    if ($("#listId").val() != '') { backTo($("#listId").val()); }
	});
	
  // 回到页面最顶端
	backTop = function() {
	  // $(window).scrollTop(500);
		$('body,html').animate({scrollTop: $('#page1').offset().top}, 200);
	};
  
  // 合同详情
  inviceDetail = function(id) {
	  //window.location = "getContractDetail?hid="+id;
	  $("#invId").val(id);
			showLoader();
			commit2("htList", "/oa/contract/queryInvoice");
  };
  
  // 检索请求
  quyerHtList = function() {
	  commit2("htList", "getHtList");
  }
</script>
</head>
<body>
	<div data-role="page" id="page1">
		<form id="htList" data-ajax="false">
			<div data-role="header" data-position="fixed">
				<a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
				<c:choose>
				  <c:when test="${status eq 0}"><h1 style="color:#FFA500">开票申请待审</h1></c:when>
				  <c:when test="${status eq 1}"><h1 style="color:#008000">开票申请通过</h1></c:when>
				  <c:when test="${status eq 2}"><h1 style="color:#F85016">开票申请不过</h1></c:when>
				</c:choose>
				<a href="#searchPanel" data-icon="search" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-search ui-btn-icon-left">检索</a>
			</div>
			<c:if test="${not empty msg}">
				<div data-role="content" style="color:red">${msg}</div>
			</c:if>
			
			<div data-role="panel" id="searchPanel" data-display="push" data-position="right" data-position-fixed="true">
<!-- 			    <h3 style="text-align:center;">检索条件</h3> -->
			  <div class="ui-filterable">
			    <label for="serNum">流水号：</label>
			    <input id="serNum" name="serNum" data-type="search" placeholder="模糊检索条件" value="${param.serNum}">
			    <label for="contractNo">合同号：</label>
			    <input id="contractNo" name="contractNo" data-type="search" placeholder="模糊检索条件" value="${param.contractNo}">
			  </div>
			  <div class="ui-filterable">客户（汽贸）：
			    <input id="companyName" name="companyName" data-type="search" placeholder="模糊检索条件" value="${param.companyName}">
			  </div>			  
			  <div class="ui-filterable">生产进度：
					<select id="scjd" name="scjd">
						<option value="">请选择</option>
						<option value="1" <c:if test="${param.scjd eq 1}">selected</c:if>>生产中</option>
						<option value="2" <c:if test="${param.scjd eq 2}">selected</c:if>>排产中</option>
						<option value="3" <c:if test="${param.scjd eq 3}">selected</c:if>>已入库</option>
					</select>
					<label style="color: red;font-size: .8rem;border: 1px solid blue;border-radius:.3em;padding: 1px">若查询入库车，需选择【已入库】</label>
			  </div>
				<label for="vin">车架号：</label>
				<input type="text" id="vin" name="vin" value="${param.vin}">
			   <label>合同提交日期：</label>
			   <div class="ui-grid-a">
           <div class="ui-block-a" style="width:20%;height:56px;text-align:center;margin: 0 auto;line-height:56px">
             <span>起始：</span>
           </div>        
           <div class="ui-block-b datebox" style="width:80%;">
            <input type="text" id="htrqBegin" name="htrqBegin" readonly value="${param.htrqBegin}"/>
           </div>
         </div>
			   <div class="ui-grid-a">
           <div class="ui-block-a" style="width:20%;height:56px;text-align:center;margin: 0 auto;line-height:56px">
             <span>截止：</span>
           </div>        
           <div class="ui-block-b datebox" style="width:80%;height:40px">
            <input type="text" id="htrqEnd" name="htrqEnd" readonly value="${param.htrqEnd}"/>
           </div>
         </div>

				<c:if test="${param.version eq 1}">
					<label>最后变更日期：</label>
					<div class="ui-grid-a">
						<div class="ui-block-a" style="width:20%;height:56px;text-align:center;margin: 0 auto;line-height:56px">
							<span>起始：</span>
						</div>
						<div class="ui-block-b datebox" style="width:80%;">
							<input type="text" id="bgrqBegin" name="bgrqBegin" readonly value="${param.bgrqBegin}"/>
						</div>
					</div>
					<div class="ui-grid-a">
						<div class="ui-block-a" style="width:20%;height:56px;text-align:center;margin: 0 auto;line-height:56px">
							<span>截止：</span>
						</div>
						<div class="ui-block-b datebox" style="width:80%;height:40px">
							<input type="text" id="bgrqEnd" name="bgrqEnd" readonly value="${param.bgrqEnd}"/>
						</div>
					</div>
				</c:if>

			   <div style="text-align:center; width:100%;">
			     <a href="#" onclick="quyerHtList()" data-role="button" data-icon="search" data-inline="true" style="width:50px">检索</a>
			   </div>
			</div>
			
			<div data-role="content">
				<c:if test="${not empty requestScope.invoiceList}">
					<table data-role="table" data-mode="" class="ui-responsive" id="myTable">
					  <tbody>		      
							<c:forEach items="${requestScope.invoiceList}" var="cont" varStatus="status">
								<tr id="${cont.id}">
									<td>
										<div id="${cont.id}" class="htlb" onclick="inviceDetail(${cont.id})">
											<span>${status.index+1}、${cont.contractNo}
                        <c:choose>
                          <c:when test="${cont.trans eq 0}">（新）</c:when>
                          <c:when test="${cont.trans eq 1}">（旧）</c:when>
                        </c:choose>
                      </span>
											<span style="float:right;">${cont.title}</span><br>
                       <c:choose>
                         <c:when test="${cont.nature eq 1}"><span style="float:left;color:green">正常开票</span></c:when>
                         <c:when test="${cont.nature eq 2}"><span style="float:left;color:#2b9fde">提前开票</span></c:when>
                       </c:choose>
											 <span style="float:right;color:blue">
                           ${cont.checkStep}
											 </span>
										</div>
									</td>
								</tr>
							</c:forEach>
					  </tbody>
					</table>
				</c:if>
				<c:if test="${empty requestScope.invoiceList}">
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

			<%-- 用于返回铆钉标识 --%>
			<input type="hidden" id="listId" value="${param.conListId}">
			<!-- 开票列表id -->
			<input type="hidden" id="invId" name="invId">
			<!-- 查看状态 0：待审批 -1：审批不过 1：审批通过 -->
			<input type="hidden" id="ckType" value="${param.status}">
			<!-- 合同状态 -->
			<input type="hidden" id="cstatus" name="cstatus" value="${cstatus}">
			<!-- 类型 -->
			<input type="hidden" id="type" name="type" value="${type}">
			<%-- 权限状态 --%>
			<input type="hidden" id="status" name="status" value="${status}">
			<input type="hidden" id="version" name="version" value="${version}">
			<input type="hidden" id="firstDayOfMonth" value="${firstDayOfMonth}">
    </form>
  </div>
</body>
</html>