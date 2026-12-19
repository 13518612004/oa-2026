<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>">
<link rel="stylesheet" href="<c:url value='/css/alert.css'/>">
<link rel="stylesheet" href="<c:url value='/css/jquery-confirm-3.3.2.css'/>">
<%--	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/jquery-confirm/3.3.2/jquery-confirm.min.css">--%>

<%--<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>--%>
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/alert.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery-confirm-3.3.2min.js'/>"></script>
<%--<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-confirm/3.3.2/jquery-confirm.min.js"></script>--%>
<script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<style type="text/css">
	div:HOVER {
/* 		cursor: pointer; */
	}
	.topDiv {
		width: 1000px;
		height: 80px;
		margin: auto;
		background-color: #3085CB;
	}
</style>
<script type="text/javascript">

var w=window.innerWidth
|| document.documentElement.clientWidth
|| document.body.clientWidth;
 
var h=window.innerHeight
|| document.documentElement.clientHeight
|| document.body.clientHeight;

if (h>w) {
  window.location = '/oa/m';
}





//
// dialog2 = jqueryAlert({
// 	'content' : 'hello 程 序 员 ...',
// 	'modal'   : true,
// 	'buttons' :{
// 		'确定' : function(){
// 			dialog2.close();
// 		}
// 	}
// });

// if(dialog2){
// 	return dialog2.show();
// }

//alert("宽度："+w + "  高度:"+h);
	$(function() {
		// if (!e) {
		// 	return false;
		// }
		// dialog2.show();
// 判断是否已存在，如果已存在则直接显示

		// $.jqueryAlert({width: '200px',
		// 	height: '300px'})

	/*	$.confirm({
			title: 'Prompt!',
			content: '' +
							'<form action="" class="formName">' +
							'<div class="form-group">' +
							'<label>Enter something here</label>' +
							'<input type="text" placeholder="Your name" class="name form-control" required />' +
							'</div>' +
							'</form>',
			buttons: {
				formSubmit: {
					text: 'Submit',
					btnClass: 'btn-blue',
					action: function () {
						var name = this.$content.find('.name').val();
						if(!name){
							$.alert('provide a valid name');
							return false;
						}
						$.alert('Your name is ' + name);
					}
				},
				cancel: function () {
					//close
				},
			},
			onContentReady: function () {
				// bind to events
				var jc = this;
				this.$content.find('form').on('submit', function (e) {
					// if the user submits the form by pressing enter in the field.
					e.preventDefault();
					jc.$$formSubmit.trigger('click'); // reference the button and click it
				});
			}
		});*/


		// $.dialog({
		// 	title: 'Aler水电费费tss!',
		// 	content: 'Simple alert!',
		// 	width: '200',
		// 	height: '300'
		// });




    var data = '${data.loginfo}';
		if (data.length > 0) {
			if (isJSON(data)) {
				data = JSON.parse(data);
				var str = "上次登录信息:\n\n"
						+ "IP："+data.ip+"\n"
						+ "网络："+data.isp+"\n"
						+ "地址："+data.addr+"\n"
						+ "时间："+data.log;
				alert(str);
			}
			else {
				alert('获取上次登录异常！');
			}
		}

		$.ajax({
			type: "post",
			url: "updateLogInfo",
			contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
			data: JSON.stringify({bs: bshenniu.encode('ord:${gate.ord}')}),
			dataType: "json",
			success: function (data) {
				if (data != 200) {
					alert('更新登录异常！'+data);
				}
			}
		});

	  <%--alert('${loginfo.ip}'+'aa${data.loginfo}');--%>
		$("#addProduct").click(function() {
			window.location = '<c:url value="/product/init"/>';
		});
		
		$("#listSalary").click(function() {
			window.location = '<c:url value="/salary/init"/>';
		});
		
		if ('${data.socre}' == 7) {
			
			//window.location = '<c:url value="/salary/init"/>';
		}
	});
	
	function showAll(){
		/*
		首先将窗体移动到坐标[0,0]的位置即左上角
		然后将窗体上下铺满全屏
		*/
		window.moveTo(0, 0);
		window.resizeTo(screen.availWidth, screen.availHeight);
	}
</script>
</head>
<body>
	<form action="<c:url value=''/>" method="post">
		<div class="main" >
			<c:import url='../main/top.jsp'/>

			<div style="margin-top: 10px">
				<c:import url='../main/left.jsp'/>
			</div>
			<%--<iframe style="width: 260px;height:195px;float:left;margin: 10px" scrolling="no" src="https://tianqiapi.com/api.php?style=tk&skin=pitaya&city=蒙阴" frameborder="0"  height="500" allowtransparency="true"></iframe>--%>
			<%--<c:import url='../main/foot.jsp'/>--%>

			<!-- 天气插件 -->
			<%--<div id="weather-view-he"></div>--%>
			<%--<script>--%>
        <%--WIDGET = {ID: 'LM1rVbmxZW'};--%>
			<%--</script>--%>
			<%--<script type="text/javascript" src="https://apip.weatherdt.com/view/static/js/r.js?v=1111"></script>--%>

			<!-- 天气插件默认位置 -->
<%--			<div id="weather-view-he" style="margin-top: 10px;width: 300px;height: 200px;border: 1px solid red">
				<script>
					WIDGET = {ID: 'mbqtWZmaP7'};
				</script>
				<script type="text/javascript" src="https://apip.weatherdt.com/view/static/js/r.js?v=1111"></script>
			</div>
		</div>--%>

		<!-- 天气插件-可选位置 -->
		<%--<div id="weather-view-he"></div>--%>
		<%--<script>--%>
      <%--WIDGET = {ID: '7l9fOHL4DN'};--%>
		<%--</script>--%>
		<%--<script type="text/javascript" src="https://apip.weatherdt.com/view/static/js/r.js?v=1111"></script>--%>
<%--				<input type="button" class="alert-api-button alert-btn1" value="默认提示">--%>
<%--				<input type="button" class="alert-api-button alert-btn11" value="正确提示">--%>
<%--				<input type="button" class="alert-api-button alert-btn12" value="错误提示">--%>
<%--				<input type="button" class="alert-api-button alert-btn13" value="警告提示">--%>
<%--				<input type="button" class="alert-api-button alert-btn2" value="按钮1">--%>
<%--				<input type="button" class="alert-api-button alert-btn3" value="按钮2">--%>
<%--				<input type="button" class="alert-api-button alert-btn4" value="不使用动画">--%>
<%--				<input type="button" class="alert-api-button alert-btn5" value="动画2">--%>
<%--				<input type="button" class="alert-api-button alert-btn6" value="捕获页">--%>
<%--				<input type="button" class="alert-api-button alert-btn7" value="iframe层">--%>
<%--				<input type="button" class="alert-api-button alert-btn9" value="pc弹层">--%>
<%--				<input type="button" class="alert-api-button alert-btn10" value="IOS actionsheet">--%>
	</form>
</body>
</html>