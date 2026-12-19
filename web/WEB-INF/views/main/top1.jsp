<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>">
<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<style type="text/css">
	div:HOVER {
	}
	.topDiv {
		width: 100%;
		min-width:900px;
		height: 80px;
		margin: auto;
		background-color: #3085CB;
	}
	
	.sortDiv {
		float: left;
		width: 65px;
		height: 20px;
		color:#fff;
		margin-left:8px;
		margin-top:45px;
		cursor:pointer;
		border-left: #AEDCFF 2px solid;
		
	}
	
	.sortDiv:hover {
		font-weight: bold;
	}
	
	#logout:hover {
		font-weight:bold;
	}
	
	.selcect li {
	 list-style-type: none;
	 font-size: 12px;
	 color: black;
	 background-color: #CCFFFF;
	 border-bottom: 1px solid #fff;
	 filter：alpha(opacity=80);
	 height: 25px;
	 padding-top:5px;
	}
	
	#main {
	 width: 100%;
	 height: 100%;
 	 z-index: 100;
	 position:fixed;
	 border: 1px solid red;
	 display: none;
	}
</style>
<script type="text/javascript">
	
	var count = 0;
	var t;
// 	timeCount = function() {
// 		// 倒计时
// 		document.getElementById('timeText').innerHTML=count;
// 		count++;
// 		if (count == 5400) {
// 			count = 0;
// 			alert("登录超时，请重新登录！");
// 			toNewPage('');
// 			return;
// 		}
// 		setTimeout("timeCount()", 1000);
// 	}
	
	$(function() {
		// 回车事件
		$(document).keyup(function (e) {//捕获文档对象的按键弹起事件
	    if (e.keyCode == 13) {//按键信息对象以参数的形式传递进来了
	     $("#query").click();   
	    }
		});
		
		// 显示提示信息
		if("${message}" != "") {
			showMsgMain();
		}
		
		// 记录停留时长
// 		timeCount();
				
    // 退出
		$("#logout").click(function() {
			$.post('${pageContext.request.contextPath}/logout');
			toNewPage('');
		});    
	});

	// 转向新页面
	toNewPage = function(src) {
		$("body").mLoading();
		window.location = '${pageContext.request.contextPath}/'+src;
	};
	
	toNewPagePost = function(src) {
	  //  $("body").mLoading();
	    window.location = '${pageContext.request.contextPath}/'+src;
	    commit($("form").attr("id"), src);
	  };
		
	var userAgent = navigator.userAgent; //取得浏览器的userAgent字符串  
	var isOpera = userAgent.indexOf("Opera") > -1; //判断是否Opera浏览器  
	var isIE = userAgent.indexOf("compatible") > -1 && userAgent.indexOf("MSIE") > -1 && !isOpera; //判断是否IE浏览器
	var isIE11 = userAgent.indexOf("rv:11.0") > -1; //判断是否是IE11浏览器
	var isEdge = userAgent.indexOf("Edge") > -1 && !isIE; //判断是否IE的Edge浏览器

	//兼容chrome和firefox
	if(!isIE && !isEdge && !isIE11) {
		var _beforeUnload_time = 0, _gap_time = 0;
		var is_fireFox = navigator.userAgent.indexOf("Firefox")>-1;//是否是火狐浏览器
		window.onunload = function (){
			_gap_time = new Date().getTime() - _beforeUnload_time;
			if(_gap_time <= 5){
				$.post('${pageContext.request.contextPath}/logout');//浏览器关闭
			}else{//浏览器刷新
			}
	 	};
		window.onbeforeunload = function (){ 
			_beforeUnload_time = new Date().getTime();
			if(is_fireFox){//火狐关闭执行
				$.post('${pageContext.request.contextPath}/logout');//浏览器关闭
			} 
		};
	}
</script>
<%-- <span id="timeText"></span>--%>
<div id="main"></div>
<div class="topDiv">
	<div style="width: 120px;height:20px;right:5px;top:5px;position:absolute;color:#fff;text-align:right;z-index:90">用户：${gate.name}</div>
	<div id="logout" style="height:20px;right:5px;top:45px;position:absolute;color:#fff;cursor:pointer;text-align:right;z-index:90">退出</div>
		
	<div style="float:left;margin-top: 15px;margin-left: 15px;">
		<img src="/oa/img/logo.png" style="height: 50px;width:128px;">
	</div>
	<div style="float:left;height:80px;width: 80%;">

	</div>	
</div>