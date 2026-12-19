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
    height:28px;
    width:220px;
    border:0;
    outline:none;
    background-color: #fff
  }
  
  .codeText {
    margin-top:4px;
    margin-left:38px;
    height:28px;
    width:80px;
    border:0;
    outline:none;
    background-color:#fff;
  }
/*   background:#fff url('/oa/img/login.jpg') no-repeat fixed center; */
</style>
<script type="text/javascript">//alert("宽高："+document.documentElement.clientHeight+"--"+ document.documentElement.clientWidth);

	window.onload = function(){
// 		alert(document.body.clientWidth +"-"+document.body.clientHeight);

	// 网页可见区域宽： document.body.clientWidth
	// 网页可见区域高： document.body.clientHeight

		// 如果网页可见区域宽度小于高度，则跳转到到手机登录页面
		if (document.body.clientWidth < document.body.clientHeight) {
		  window.location = "/oa/m";

		}
	};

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
		};
		
		setMarginTop();
		
		// 窗口变化事件
		window.onresize=function() {
			setMarginTop();
		};
		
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
    else if (reCode == "4") {
      msg = "账号已冻结！";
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
// 					$(this).css("background-color", "#FF9F00");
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
		
		// 重新加载验证码图片
		$("#codePicDiv").click(function() {
			
			var codeImg = $("#codeImg");
			var src = codeImg.attr("src");
			codeImg.attr("src", changeUrl(src));
			$("#code").focus();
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
<body style="background-color:#F0FEFF;overflow:hidden;" oncontextmenu=self.event.returnValue=false; onselectstart=return; false>
	<form id="loginForm">
		<div id="ld" style="width:1920px;height:940px;margin:0 auto;overflow:hidden;">
		  <div style="border-radius:3px;width:260px;height:20px;position: absolute;margin-top:425px;margin-left:585px;z-index:100;text-align:center">
		    <span style="color:red;font-weight:bold;"></span>
	    </div>
			<div id="nameDiv" style="border-radius:5px;width:261px;height:35px;position: absolute;margin-top:451px;margin-left:585px;z-index: 100 ">
				<input class="innerText" id="erpUserName" name="erpUserName" value="${param.erpUserName}" tabindex="1">
			</div>
			<div id="pwdDiv" style="border-radius:5px;width:261px;height:35px;position: absolute;margin-top:503px;margin-left:585px;z-index: 100 ">
        <input class="innerText" type="password" id="erpPassword" name="erpPassword" value="${param.erpPassword}"  tabindex="2">
      </div>
      <div id="codeDiv" style=";border-radius:5px;width:148px;height:35px;position: absolute;margin-top:555px;margin-left:585px;z-index: 100 ">
        <input class="codeText" type="text" id="code" name="code" maxlength="4" autocomplete="off"  tabindex="3">
      </div>
      <div id="codePicDiv" style="cursor:pointer;border-radius:3px;width:92px;height:35px;position: absolute;margin-top:554px;margin-left:750px;z-index:100; ">
	      <img id="codeImg" src="${pageContext.request.contextPath}/getCode" title="点击图片，更新验证码">
      </div>
			<div id="commitDiv" style="z-index:200;width:172px;height:35px;position:absolute;margin-top:651px;margin-left:569px;background-color:#F0FEFF" tabindex="4">
				<img style="cursor:pointer;vertical-align:middle;margin:0 auto;width:172px;height:35px;position:absolute;" src="/oa/img/dl.png">
			</div>
			<img style="vertical-align:middle;margin:0 auto;width:1920px;height:940px" src="/oa/img/bg.jpg">
		</div>
	</form>
</body>
</html>