<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css"></link>
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css"></link>
<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
<style type="text/css">
  .shadow {
    box-shadow:0 0 16px 0 #81CFFF;
  }
  .innerText {
    margin-top:5px;
    margin-left:38px;
    height:30px;
    width:260px;
    border:0;
    outline:none;
    background-color: #fff
  }
  
  .codeText {
    margin-top:3px;
    margin-left:4px;
    height:30px;
    width:80px;
    border:0;
    outline:none;
    background-color:#fff;
  }
/*   background:#fff url('/oa/img/login.jpg') no-repeat fixed center; */
</style>
<script type="text/javascript">//alert("宽高："+document.documentElement.clientHeight+"--"+ document.documentElement.clientWidth);
	$(function() {
		
		// 设置margin-top
		setMarginTop = function() {
			
			// 获取窗口高度
// 			var myHeight = window.innerHeight
// 			|| document.documentElement.clientHeight
// 			|| document.body.clientHeight;
			var myHeight = document.documentElement.clientHeight;
			var divheight = ($("#ld").css("height")).split("px")[0];
			if (myHeight > divheight) {				
				// 计算上top
				var top = (myHeight - divheight) / 2;					
				$("#ld").css("margin-top", top+"px");
			}
		}
		
		setMarginTop();
		
		// 窗口变化事件
		window.onresize=function() {
			setMarginTop();
		}
		
		$("#erpUserName").focus();
		
		// 根据返回值，做相应提示并获取相应焦点
		var reCode = "${data.message}";
		var msg = "";
		if (reCode == "1") {
			msg = "账号错误！";
			$("#erpUserName").focus();
		}
		else if (reCode == "2") {
			msg = "密码错误！";
			$("#erpPassword").focus();
		}
		else if (reCode == "3") {
			msg = "验证码错误！";
			$("#code").focus();
		}		
		$("span").html(msg);
		
		$('#loginForm').bind('keyup', function(event) {
			if (event.keyCode == "13") {
				//回车执行查询
				$('#commitDiv').click();
			}
		});

		// 添加边框效果
		$("#erpUserName").click(function() {
			$("#nameDiv").addClass("shadow");
		});
		
		// 取消边框效果
		$("#erpUserName").blur(function() {
      $("#nameDiv").removeClass("shadow");
    });
		
		// 添加边框效果
		$("#erpPassword").click(function() {
      $("#pwdDiv").addClass("shadow");
    });
    
		// 取消边框效果
    $("#erpPassword").blur(function() {
      $("#pwdDiv").removeClass("shadow");
    });
		
    // 添加边框效果
    $("#code").click(function() {
      $("#codeDiv").addClass("shadow");
    });
    
    // 取消边框效果
    $("#code").blur(function() {
      $("#codeDiv").removeClass("shadow");
    });
    
    // 添加边框效果
    $("#commitDiv").click(function() {
      $("#commitDiv").addClass("shadow");
    });
    
    // 取消边框效果
    $("#commitDiv").blur(function() {
      $("#commitDiv").removeClass("shadow");
    });
		
		var userFlag = false;
		var pwFlag = false;
		
		$("#commitDiv").click(function() {
			var count = 0;
			$("input").each(function(i) {
				
				if ($(this).val().trim() == "") {
					
					$(this).val("");
					$(this).focus();
					$(this).css("background-color", "#FF9F00");
					count++;
	        return false;
				}
				else {
					$(this).removeAttr("style");
				}
			});
			
			if (count > 0) {
				return;
			}			
			
			$("#loginForm").attr("method", "post");
			$("#loginForm").attr("action", "<c:url value='erpLogin'/>");
			$("#loginForm").submit();
		});
		
		$("#codePicDiv").click(function() {
			
			var codeImg = $("#codeImg");
			var src = codeImg.attr("src");
			codeImg.attr("src", changeUrl(src));
		});
	});
	
	// 为了使每次生成图片不一致，即不让浏览器读缓存，所以需要加上时间戳
	changeUrl = function(url) {
		var timestamp = (new Date()).valueOf();
		url = url.substring(0,11);
		if ((url.indexOf("&") >= 0)) {
		    url = url + "×tamp=" + timestamp;
		} else {
		    url = url + "?timestamp=" + timestamp;
		}
		return url;
	}
</script>
</head>
<body  oncontextmenu=self.event.returnValue=false onselectstart=return false>
	<form id="loginForm" action="<c:url value='erpLogin'/>" method="post">
		<div id="ld" style="width:100%;height:100%;margin:0 auto;">
		  <div style="border-radius:3px;width:300px;height:41px;position: absolute;margin-top:260px;margin-left:488px;z-index:100">
		    <span style="color:red"></span>
	    </div>
<!-- 			<div id="nameDiv" style="border-radius:3px;width:300px;height:41px;position: absolute;margin-top:366px;margin-left:384px;z-index: 100 "> -->
<%-- 				<input class="innerText" id="erpUserName" name="erpUserName" value="${param.erpUserName}"> --%>
<!-- 			</div> -->
<!-- 			<div id="pwdDiv" style="border-radius:3px;width:300px;height:41px;position: absolute;margin-top:422px;margin-left:384px;z-index: 100 "> -->
<%--         <input class="innerText" type="password" id="erpPassword" name="erpPassword" value="${param.erpPassword}"> --%>
<!--       </div> -->
<!--       <div id="codeDiv" style=";border-radius:3px;width:87px;height:35px;position: absolute;margin-top:485px;margin-left:384px;z-index: 100 "> -->
<!--         <input class="codeText" type="text" id="code" name="code" maxlength="4" autocomplete="off"> -->
<!--       </div> -->
<!--       <div id="commitDiv" style="cursor:pointer;border-radius:3px;width:87px;height:35px;position: absolute;margin-top:484px;margin-left:597px;z-index: 100 "> -->
<!--       </div> -->
<!--       <div id="codePicDiv" style="cursor:pointer;border-radius:3px;width:92px;height:35px;position: absolute;margin-top:485px;margin-left:484px;z-index:100"> -->
<%-- 	      <img id="codeImg" src="${pageContext.request.contextPath}/getCode" title="点击图片，更新验证码"> --%>
<!--       </div> -->
			<img style="vertical-align:middle;margin:0 auto;width:1900px;height:930.2px" src="/oa/img/login.jpg">
		</div>
	</form>
</body>
</html>