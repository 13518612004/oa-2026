<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%-- 我的库存 --%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>"type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
<%--<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>--%>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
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
.htlb:hover{ background:#E3F2BB;}

/*文本居中*/
.tc {text-align:center;}
</style>
<script type="text/javascript">
	$(function() {
		// 隔行变色
    $("tbody tr:even").addClass("even");
		
		$("#home").click(function() {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});
		
		$("#toTop").click(function() {
			backTop();
		});

    // 回车关闭事件
    $(document).keydown(function (event) {
      if (event.keyCode == 13) {
        quyerHtList();
      }
    });

		// 返回上次点击位置
		if ($("#listId").val() != '') {
// 			$('#'+$("#listId").val()).css("background", "#E3F2BB");
// 			$('body,html').animate({scrollTop: $('#'+$("#listId").val()).prev().offset().top}, 200);
			backTo($("#listId").val());
		}

		$("#tpyeData").slideDown(800);

    var x = [];
    $.each($('[name="contId"]'), function(i, field){
      x.push(field.value);
      console.log(x[i]);
    });
    // alert(x.length);
    // var myData = {"contIds":x};
    // alert(myData.contIds);

    /*// 查询装轴和工具箱安装工序
    $.ajax({
      type: 'POST',
      url: '/oa/contract/getZhuangpei',
      contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
      traditional: true, //传统的方式来序列化数据
      data: JSON.stringify(myData),
      success: function (result) {

        if (result != '' && result.length > 0) {
					$.each($('[name="contId"]'), function(i, field) {
					  var j;
					  for (j = 0; j < result.length; j++) {

					    console.log($(this).attr('id')+">"+i+":"+j+"-"+field.value+'>'+result[j].contractId+'>'+result[j].processId);
              if (field.value == result[j].contractId) {
                if (result[j].processId == 12) {
                  $('#qi'+$(this).attr('id')).css('background-color', 'green');
								}

                // 装轴已登记
                if (result[j].processId == 14) {
                  $('#zhou'+$(this).attr('id')).css('background-color', 'green');
                }

                // 工具箱安装已登记
                if (result[j].processId == 15) {
                  $('#xiang'+$(this).attr('id')).css('background-color', 'green');
                }
							}
            }

					});
        }
      }
    });*/
	});

  // 合同详情
  surrenderDetail = function(id, contractNo) {
	  
	  if ($.trim(id) == '0') {
      $("#msg").html("系统中没有合同（"+contractNo+"）的数据！");
		  $("#showMsg").click();
		  return;
	  }
	  
	  showLoader();
	  $("#conListId").val(id);
	  commit2("surrender", "querySurrenderDetail");
  };
  
  // 检索请求
  quyerHtList = function() {
	  commit2("surrender", "getKucun");
  };

  // 初始化投降
  function surrender(ser) {
    $('#ser').val(bsSalt(ser));
    $('#kl').val(bsSalt($('#'+ser+'kl').html()));
    commit2('surrender', 'initSurrender');
  }
</script>
</head>
<body>
	<div data-role="page" id="page1">
		<form id="surrender" data-ajax="false">
			<div data-role="header" data-position="fixed">
				<a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
				<h1 style="color:#0000FF">投降列表</h1>
				
				<a href="#searchPanel" data-icon="search" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-search ui-btn-icon-left">检索</a>
			</div>
			
			<%--<div data-role="panel" id="searchPanel" data-display="push" data-position="right" data-position-fixed="true">--%>
<%--<!-- 			  <h5 style="text-align:center;">检索条件</h5> -->--%>
			  <%--<div class="ui-filterable">			   --%>
			    <%--<label for="contractNo">合同号：</label>--%>
			    <%--<input id="contractNo" name="contractNo" data-type="search" placeholder="模糊检索条件" value="${param.contractNo}">--%>
			  <%--</div>--%>
			  <%--<div class="ui-filterable">客户（汽贸）：--%>
			    <%--<input id="companyName" name="companyName" data-type="search" placeholder="模糊检索条件" value="${param.companyName}">--%>
			  <%--</div>			  --%>
			   <%----%>
			   <%--<div style="text-align:center; width:100%;">--%>
			     <%--<a href="#" onclick="quyerHtList()" data-role="button" data-icon="search" data-inline="true" style="width:50px">检索</a>--%>
			   <%--</div>--%>
<!-- 			      <div data-role="content"> -->
<!--     <div data-role="controlgroup" data-type="horizontal"> -->
<!--     <p>水平分组：</p> -->
<!--     <a href="#" data-role="button">按钮 1</a> -->
<!--     <a href="#" data-role="button">按钮 2</a> -->
<!--     <a href="#" data-role="button">按钮 3</a> -->
<!--     </div><br> -->
    
<!--     <div data-role="controlgroup" data-type="vertical"> -->
<!--     <p>垂直分组（默认）：</p> -->
<!--     <a href="#" data-role="button">按钮 1</a> -->
<!--     <a href="#" data-role="button">按钮 2</a> -->
<!--     <a href="#" data-role="button">按钮 3</a> -->
<!--     </div> -->
<!--   </div> -->

<!-- <div data-role="page" id="pageone"> -->
<!-- <div data-role="content"> -->
<!-- <a href="#" data-role="button" data-icon="arrow-l">左箭头图标</a> -->
<!-- <a href="#" data-role="button" data-icon="arrow-r">右箭头图标</a> -->
<!-- <a href="#" data-role="button" data-icon="arrow-u">上箭头图标</a> -->
<!-- <a href="#" data-role="button" data-icon="arrow-d">下箭头图标</a> -->
<!-- <a href="#" data-role="button" data-icon="plus">加号图标</a> -->
<!-- <a href="#" data-role="button" data-icon="minus">减号图标</a> -->
<!-- <a href="#" data-role="button" data-icon="delete">删除图标</a> -->
<!-- <a href="#" data-role="button" data-icon="check">检查图标</a> -->
<!-- <a href="#" data-role="button" data-icon="home">首页图标</a> -->
<!-- <a href="#" data-role="button" data-icon="info">信息图标</a> -->
<!-- <a href="#" data-role="button" data-icon="back">后退图标</a> -->
<!-- <a href="#" data-role="button" data-icon="forward">向前图标</a> -->
<!-- <a href="#" data-role="button" data-icon="refresh">刷新图标</a> -->
<!-- <a href="#" data-role="button" data-icon="grid">网格图标</a> -->
<!-- <a href="#" data-role="button" data-icon="gear">齿轮图标</a> -->
<!-- <a href="#" data-role="button" data-icon="search">搜索图标</a> -->
<!-- <a href="#" data-role="button" data-icon="star">星形图标</a> -->
<!-- <a href="#" data-role="button" data-icon="alert">提醒图标</a> -->
<!-- </div> -->
<!-- </div> -->
			   
			   
			   
			<%--</div>--%>
			
			<%--<a href="#mypop" id="showMsg" style="display:none;" data-rel="popup" data-position-to="window"></a>--%>
      <%--<div data-role="popup" id="mypop" class="ui-content" data-transition="slideup" data-overlay-theme="b" >--%>
       <%--<p id="msg" style="color:red">系统中没有合同明细数据！</p>--%>
      <%--</div>--%>
			
			<div data-role="content">				
				<c:if test="${not empty requestScope.kucunList}">
					<table data-role="table" data-mode="" class="ui-responsive" id="myTable" style="margin-top:5px">
					  <tbody>		      
							<c:forEach items="${requestScope.kucunList}" var="cont" varStatus="status">
							  <tr id="${cont.listId}">
                  <td>
	                  <div style="width: 100%" class="htlb" onclick="surrenderDetail(${cont.listId}, '${cont.contractNo}')">
	                    <span>${status.index+1}.</span>
	                    <span style="margin-top:1px">合同号:${cont.contractNo}<input type="hidden" id="${cont.id}" name="contId" value="${cont.id}">
	                     <c:if test="${not empty cont.version}"><span style="color:#FFA500">(v${cont.version})</span></c:if>
	                    </span>
	                    <span style="float:right;">${cont.areaName}</span>
	                  </div>
	                  <div style="width: 100%">
											<span>${cont.typeName}</span>
											<span style="margin-left:0.5em;padding: .2em;border-radius: .5em;text-shadow:none">
											<span id="qi${cont.id}" style="padding-left:.2em;padding-right:.2em;margin-left: 0em;background-color: orange;color:#fff;border-radius: .2em;text-shadow:none">漆</span>
											<span id="zhou${cont.id}" style="padding-left:.2em;padding-right:.2em;margin-left: 0em;background-color: orange;color:#fff;border-radius: .2em;text-shadow:none">轴</span>
											<span id="xiang${cont.id}" style="padding-left:.2em;padding-right:.2em;background-color: orange;border-radius: .2em;color:#fff;;text-shadow:none">箱</span>
											</span>
	                     <span style="float:right;"><c:out value="${cont.salesUser}" default="无数据" /> </span>
	                   </div>
	                   <div style="width: 100%;padding: 0px">              
	                     <c:if test="${cont.trans eq 0}"><span style="border-right: orange 2px solid">新车&nbsp;</span></c:if>
	                     <c:if test="${cont.trans eq 1}"><span style="color: #FF3F42;border-right: orange 2px solid">置换&nbsp;</span></c:if>
	                     
	                     <c:if test="${cont.salesStatus eq 0}"><span style="border-right: orange 2px solid">已定&nbsp;</span></c:if>
	                     <c:if test="${cont.salesStatus eq 1}"><span style="color: #FF3F42;border-right: orange 2px solid">样车&nbsp;</span></c:if>
	                     <span><c:out value="${cont.companyName}" default="无数据"></c:out></span>
                       <c:if test="${gate.name eq cont.salesUser and cont.salesStatus eq 0 and cont.listId > 0}">
												 <c:choose>
													 <c:when test="${cont.giveup eq 1}">
											 			<a href="#" onclick="surrender('${cont.listId}')" style="text-underline: none;margin-left: .5em;color: blue;font-weight: bold">☺</a>
													 </c:when>
													 <c:when test="${cont.giveup eq 2}">
															<a href="#" title="投降待审" style="margin-left: .5em;font-weight: bold;color: orange">☹</a>
													 </c:when>
													 <c:when test="${cont.giveup eq 3}">
														 <a href="#" title="投降通过" style="margin-left: .5em;font-weight: bold;color: red">☹</a>
													 </c:when>
												 </c:choose>
                       </c:if>
	                     <span id="${cont.listId}kl" style="float:right;text-shadow:none;border-radius: 3px
	                       <c:choose>
	                         <c:when test='${cont.kuling le 7}'>;background:green;color: #fff;<c:set var="one" value="${one+1}"/></c:when>
	                         <c:when test="${cont.kuling ge 8 and cont.kuling le 20}">;background:#ABDBFF;color: #fff;<c:set var="two" value="${two+1}"/></c:when>
	                         <c:when test="${cont.kuling ge 21 and cont.kuling le 30}">;background:orange;color: #fff;<c:set var="three" value="${three+1}"/></c:when>
	                         <c:when test="${cont.kuling ge 31 and cont.kuling le 60}">;background:yellow;color: #000;<c:set var="four" value="${four+1}"/></c:when>
	                         <c:when test="${cont.kuling gt 60}">;background:red;color: #fff;<c:set var="five" value="${five+1}"/></c:when>
                         </c:choose>
	                     ">
		                     预:
		                     <c:choose>
		                       <c:when test="${empty cont.ccling}">${cont.kuling}</c:when>
			                     <c:when test="${cont.ccling > cont.kuling}">${cont.kuling}</c:when>
			                     <c:otherwise>${cont.ccling}</c:otherwise>
		                     </c:choose>
			                   实:${cont.kuling}
		                     <%--(<fmt:formatDate value="${cont.kuinDate}" pattern="MM-dd"/>/${cont.kuling})--%>
	                   </div>                
                  </td>
                </tr>
							</c:forEach>
					  </tbody>
					</table>
				</c:if>
				<c:if test="${empty requestScope.kucunList}">
				<div>查无资料！</div>
				</c:if>
			</div>

	    <%--footer --%>
	    <div id="footer" data-role="footer" data-position="fixed">
		    <div data-role="navbar">
		      <ul>
	          <li> 
	            <a href="#" onclick="backTop()" data-icon="arrow-u">顶端</a>
	          </li>
	          <li> 
              <a href="#" onclick="window.location='/oa/contract/init'" data-icon="home">主页</a>
            </li>
		      </ul>
		    </div>
	    </div>

      <%-- 用于返回铆钉标识 --%>
      <input type="hidden" id="listId" value="${param.conListId}">
			<!-- 合同列表id -->
			<input type="hidden" id="conListId" name="conListId">
			<!-- 查看状态 0：待审批 -1：审批不过 1：审批通过 -->
			<input type="hidden" id="ckType" value="${param.status}">	
			<!-- 类型 -->
			<input type="hidden" id="type" name="type" value="${param.type}">
			<%-- 权限状态 --%>
			<input type="hidden" id="status" name="status" value="${param.status}">
			
			<%--<input type="hidden" id="h_one"  value="${one}">
			<input type="hidden" id="h_two"  value="${two}">
			<input type="hidden" id="h_three"  value="${three}">
			<input type="hidden" id="h_four"  value="${four}">
			<input type="hidden" id="h_five"  value="${five}">
			<input type="hidden" id="h_total"  value="${one + two + three + four + five}">--%>

      <%--合同明细id--%>
      <input type="hidden" id="ser" name="ser">
      <%--库龄--%>
      <input type="hidden" id="kl" name="kl">
    </form>
    <div id="dateBox"></div>
  </div>
</body>
</html>