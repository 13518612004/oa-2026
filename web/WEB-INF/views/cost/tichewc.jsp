<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!-- 提车完成 220827 -->
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-3.3.1.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/oa/cost.js'/>"></script>
<style type="text/css">
input:HOVER {
  cursor: pointer;
}

.even{background:#D5EBF9;}
.odd{background:#FFFFEE;}

table tbody tr:HOVER {
  background:#FFFFEE;
}

input[type=text], input[type=button], input[type=file], select {
	border:none;
	border:1px solid #95B8E7;
	height: 25px;
	border-radius: 5px
}
</style>
<script type="text/javascript">
  $(function() {

    jeDate("#uploadDate", {format: "YYYY-MM"});

	  $("tbody tr:odd").addClass("even");
    
    // 查询
    $("#query").click(function() {
    	if (($("#yearMonth").val() != "")) {
    		alert("【提车年月】不能为空！");
    		$("#yearMonth").css("color", "red");
    		return;
    	}
    	
      commit("pushList", "pushList");
    });
  });

	// 正在上传标识
  var uploading = false;

  function postData(){

    $('#upText').slideUp();
    $("#errResultTable").slideUp(100);
    $("#succResultTable").slideUp(100);
    $("#errResultTable tbody").html("");
    $("#succResultTable tbody").html("");

    // 判断成本年月不能为空
    if (($("#yearMonth").val() == "")) {
      alert("【提车年月】不能为空！");
      $("#yearMonth").css("background-color", "red");
      return;
    }

    if (uploading) {
      alert("文件正在上传中，请稍候");
      return false;
    }

    var filePath = $("#file").val();
    var extStart = filePath.lastIndexOf(".");
    var ext = filePath.substring(extStart, filePath.length).toUpperCase();

    if (!(ext == ".XLSX")) {

      alert("请上传格式为.XLSX的文件!");
      return;
    }

    $("#mainArea").mLoading("show");//显示loading组件
    var formData = new FormData($("#costForm")[0]);

    $.ajax({
      type:'POST',
      url:'uploadTcConNos', /*接口域名地址*/
      data: formData,
      cache:false,
      contentType: false,
      processData: false,
			dataType:"json",
      beforeSend: function () {
        uploading = true;
      },
      success : function(result){ console.log(result)
        uploading = false;
        // $("#message").html(result.msg);
        showMsg(result.msg);
        $("#mainArea").mLoading("hide");
        $("#download").show();
      },
      //请求失败，包含具体的错误信息
      error : function(e){
        uploading = false;
        $("#mainArea").mLoading("hide");
        alert("系统错误，请联系管理员！");
        console.log(e.status);
        console.log(e.responseText);
      }
    });
  }
</script>
</head>
<body>
  <form id="costForm" enctype="multipart/form-data">
  <div class="main">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">财务管理 > 提车数据</p>
      </div>
      <div id="message" class="msg">${message}</div>

			<div id="mainArea" style="margin-top: 3px;">
				<c:import url="../main/left.jsp"/>
				<div style="margin-top:15px">
					<label for="uploadDate">提车年月：</label>
					<input type="text" style="text-align: center;width:80px" id="uploadDate" name="uploadDate" readonly value="${yearMonth}">
          <label for="file">&nbsp;&nbsp;提车合同列表：</label>
					<input type="file" name="file" id="file"  accept=".xlsx" placeholder="Excel表">
					<input type="button" onclick="postData();" value="上传" style="width:100px;height:30px;">
					<input type="button" onclick="downloadFile('downloadTc');" value="下载" style="width:100px;height:30px;">
				</div>
			</div>
    </div>
  </form>
</body>

</html>