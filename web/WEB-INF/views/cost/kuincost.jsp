<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!-- 入库成本 -->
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
<%--<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>--%>
<%--<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>--%>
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

    jeDate("#yearMonth", {format: "YYYY-MM"});

	  $("tbody tr:odd").addClass("even");
    
    // 查询
    $("#query").click(function() {
    	if (($("#yearMonth").val() != "")) {
    		alert("【成本年月】不能为空！");
    		$("#yearMonth").css("color", "red");
    		return;
    	}
    	
      commit("pushList", "pushList");
    });
  });

	// 正在上传标识
  var uploading = false;

  function postDataNew() {
		// commit2("costForm", "uploadCostTest");
    $('#upText').slideUp();
    $("#errResultTable").slideUp(100);
    $("#succResultTable").slideUp(100);
    $("#errResultTable tbody").html("");
    $("#succResultTable tbody").html("");

    // 判断成本年月不能为空
    if (($("#yearMonth").val() == "")) {
      alert("【成本年月】不能为空！");
      $("#yearMonth").css("color", "red");
      return;
    }

    if (uploading) {
      alert("文件正在上传中，请稍候");
      return false;
    }

    var filePath = $("#file").val();
    var extStart = filePath.lastIndexOf(".");
    var ext = filePath.substring(extStart, filePath.length).toUpperCase();

    if (!(ext == ".XLS" || ext == ".XLSX")) {

      alert("请上传格式为.XLS或.XLSX的文件!");
      return;
    }

    $("#mainArea").mLoading("show");//显示loading组件
    var formData = new FormData($("#costForm")[0]);

    $.ajax({
      type:'POST',
      url:'uploadCostNew', /*接口域名地址*/
      data: formData,
      cache:false,
      contentType: false,
      processData: false,
      dataType:"json",
      beforeSend: function () {
        uploading = true;
      },
      success : function(result){

        uploading = false;
        $("#mainArea").mLoading("hide");

        // alert("result:"+result.msg);
        // alert("result:"+result.totalCost);
        $('#upText').html(result.msg + '<br>导入总金额：'+formatMoney(result.totalCost));
        $('#upText').fadeIn(1000);
        console.log(result.msg);

        // var diffDataList = result.diffDataList;
        // console.log("信息代码："+result.msgCode);
				//
        // if (result.msgCode != undefined) {
        //   if (diffDataList != null && diffDataList.length > 0) {
				//
        //     var sumSysCost = 0;
        //     var sumCost = 0;
        //     var sumCount = 0;
        //     var style = "";
				//
        //     for (var i = 0; i < diffDataList.length; i++) {
				//
        //       console.log("sysCost:"+diffDataList[i].sysCost);
        //       console.log("cost:"+diffDataList[i].cost);
        //       var sysCost = (diffDataList[i].sysCost == undefined) ? "0" : Number(diffDataList[i].sysCost);
        //       var cost = (diffDataList[i].cost == undefined) ? "0" : Number(diffDataList[i].cost);
        //       var count = (diffDataList[i].cost == undefined) ? "0" : Number(diffDataList[i].count);
        //       var src = "";
				//
        //       sumCount += Number(count);
        //       sumSysCost += Number(sysCost * count);
        //       sumCost += Number(cost * count);
				//
        //       src = (sysCost == cost) ? "/oa/img/yes.png" : "/oa/img/no.png";
        //       style = (sysCost == cost) ? "" : 'style="background-color: #FFA500"';
				//
        //       $("#succResultTable tbody").append("<tr " + style + ">"
        //           + "<td align='center'>" + (i + 1) + "</td>"
        //           + "<td align='center'>" + diffDataList[i].ord + "</td>"
        //           + "<td align='center'>" + diffDataList[i].carType + "</td>"
        //           + "<td align='center'>" + count + "</td>"
        //           + "<td align='center'>" + cost + "</td>"
        //           + "<td align='center'>" + sysCost + "</td>"
        //           + "<td align='center'><img src='" + src + "'></td>"
        //           + "</tr>");
        //     }
				//
        //     $("#succResultTable tbody").append("<tr " + ((sumSysCost == sumCost) ? "" : 'style="background-color: #FFA500"') + ">"
        //         + "<td align='center' colspan='3'>合计：</td>"
        //         + "<td align='center'>" + sumCount + "</td>"
        //         + "<td align='center'>" + sumCost.toFixed(2) + "</td>"
        //         + "<td align='center'>" + sumSysCost.toFixed(2) + "</td>"
        //         + "<td align='center'><img src='" + ((sumSysCost == sumCost) ? "/oa/img/yes.png" : "/oa/img/no.png") + "'></td>"
        //         + "</tr>");
				//
        //     $("#succResultTable").slideDown(1000);//show(200);//fadeIn(2000);  // slideDown
        //   }
        // }
        // else {
        //   if (diffDataList != null && diffDataList.length > 0) {
				//
        //     var sumSysCount = 0;
        //     var sumCount = 0;
        //     var style = "";
				//
        //     for (var i = 0; i < diffDataList.length; i++) {
				//
        //       var sysCount = (diffDataList[i].sysCount == undefined) ? "0" : diffDataList[i].sysCount;
        //       var count = (diffDataList[i].count == undefined) ? "0" : diffDataList[i].count;
        //       var src = "";
				//
        //       sumSysCount += Number(sysCount);
        //       sumCount += Number(count);
				//
        //       src = (sysCount == count) ? "/oa/img/yes.png" : "/oa/img/no.png";
        //       style = (sysCount == count) ? "" : 'style="background-color: #FFA500"';
				//
        //       $("#errResultTable tbody").append("<tr " + style + ">"
        //           + "<td align='center'>" + (i + 1) + "</td>"
        //           + "<td align='center'>" + diffDataList[i].ord + "</td>"
        //           + "<td align='center'>" + diffDataList[i].carType + "</td>"
        //           + "<td align='center'>" + sysCount + "</td>"
        //           + "<td align='center'>" + count + "</td>"
        //           + "<td align='center'><img src='" + src + "'></td>"
        //           + "</tr>");
        //     }
				//
        //     $("#errResultTable tbody").append("<tr " + ((sumSysCount == sumCount) ? "" : 'style="background-color: #FFA500"') + ">"
        //         + "<td align='center' colspan='3'>合计：</td>"
        //         + "<td align='center'>" + sumSysCount + "</td>"
        //         + "<td align='center'>" + sumCount + "</td>"
        //         + "<td align='center'><img src='" + ((sumSysCount == sumCount) ? "/oa/img/yes.png" : "/oa/img/no.png") + "'></td>"
        //         + "</tr>");
				//
        //     $("#errResultTable").slideDown(1000);//fadeIn(2000);  // slideDown
        //   }
        // }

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

  function postData(){

    $('#upText').slideUp();
    $("#errResultTable").slideUp(100);
    $("#succResultTable").slideUp(100);
    $("#errResultTable tbody").html("");
    $("#succResultTable tbody").html("");

    // 判断成本年月不能为空
    if (($("#yearMonth").val() == "")) {
      alert("【成本年月】不能为空！");
      $("#yearMonth").css("color", "red");
      return;
    }

    if (uploading) {
      alert("文件正在上传中，请稍候");
      return false;
    }

    var filePath = $("#file").val();
    var extStart = filePath.lastIndexOf(".");
    var ext = filePath.substring(extStart, filePath.length).toUpperCase();

    if (!(ext == ".XLS" || ext == ".XLSX")) {

      alert("请上传格式为.XLS或.XLSX的文件!");
      return;
    }

    $("#mainArea").mLoading("show");//显示loading组件
    var formData = new FormData($("#costForm")[0]);

    $.ajax({
      type:'POST',
      url:'uploadCost', /*接口域名地址*/
      data: formData,
      cache:false,
      contentType: false,
      processData: false,
			dataType:"json",
      beforeSend: function () {
        uploading = true;
      },
      success : function(result){

        uploading = false;
        $("#mainArea").mLoading("hide");

        //alert("result:"+result.msg);
        $('#upText').html(result.msg);
        $('#upText').fadeIn(1000);
        console.log(result.msg);

        var diffDataList = result.diffDataList;
        console.log("信息代码："+result.msgCode);

        if (result.msgCode != undefined) {
          if (diffDataList != null && diffDataList.length > 0) {

            var sumSysCost = 0;
            var sumCost = 0;
            var sumCount = 0;
            var style = "";

            for (var i = 0; i < diffDataList.length; i++) {

              console.log("sysCost:"+diffDataList[i].sysCost);
              console.log("cost:"+diffDataList[i].cost);
              var sysCost = (diffDataList[i].sysCost == undefined) ? "0" : Number(diffDataList[i].sysCost);
              var cost = (diffDataList[i].cost == undefined) ? "0" : Number(diffDataList[i].cost);
              var count = (diffDataList[i].cost == undefined) ? "0" : Number(diffDataList[i].count);
              var src = "";

              sumCount += Number(count);
              sumSysCost += Number(sysCost * count);
              sumCost += Number(cost * count);

              src = (sysCost == cost) ? "/oa/img/yes.png" : "/oa/img/no.png";
              style = (sysCost == cost) ? "" : 'style="background-color: #FFA500"';

              $("#succResultTable tbody").append("<tr " + style + ">"
                + "<td align='center'>" + (i + 1) + "</td>"
                + "<td align='center'>" + diffDataList[i].ord + "</td>"
                + "<td align='center'>" + diffDataList[i].carType + "</td>"
                + "<td align='center'>" + count + "</td>"
                + "<td align='center'>" + cost + "</td>"
                + "<td align='center'>" + sysCost + "</td>"
                + "<td align='center'><img src='" + src + "'></td>"
                + "</tr>");
            }

            $("#succResultTable tbody").append("<tr " + ((sumSysCost == sumCost) ? "" : 'style="background-color: #FFA500"') + ">"
              + "<td align='center' colspan='3'>合计：</td>"
              + "<td align='center'>" + sumCount + "</td>"
              + "<td align='center'>" + sumCost.toFixed(2) + "</td>"
              + "<td align='center'>" + sumSysCost.toFixed(2) + "</td>"
              + "<td align='center'><img src='" + ((sumSysCost == sumCost) ? "/oa/img/yes.png" : "/oa/img/no.png") + "'></td>"
              + "</tr>");

            $("#succResultTable").slideDown(1000);//show(200);//fadeIn(2000);  // slideDown
          }
				}
				else {
          if (diffDataList != null && diffDataList.length > 0) {

            var sumSysCount = 0;
            var sumCount = 0;
            var style = "";

            for (var i = 0; i < diffDataList.length; i++) {

              var sysCount = (diffDataList[i].sysCount == undefined) ? "0" : diffDataList[i].sysCount;
              var count = (diffDataList[i].count == undefined) ? "0" : diffDataList[i].count;
              var src = "";

              sumSysCount += Number(sysCount);
              sumCount += Number(count);

              src = (sysCount == count) ? "/oa/img/yes.png" : "/oa/img/no.png";
              style = (sysCount == count) ? "" : 'style="background-color: #FFA500"';

              $("#errResultTable tbody").append("<tr " + style + ">"
                + "<td align='center'>" + (i + 1) + "</td>"
                + "<td align='center'>" + diffDataList[i].ord + "</td>"
                + "<td align='center'>" + diffDataList[i].carType + "</td>"
                + "<td align='center'>" + sysCount + "</td>"
                + "<td align='center'>" + count + "</td>"
                + "<td align='center'><img src='" + src + "'></td>"
                + "</tr>");
            }

            $("#errResultTable tbody").append("<tr " + ((sumSysCount == sumCount) ? "" : 'style="background-color: #FFA500"') + ">"
              + "<td align='center' colspan='3'>合计：</td>"
              + "<td align='center'>" + sumSysCount + "</td>"
              + "<td align='center'>" + sumCount + "</td>"
              + "<td align='center'><img src='" + ((sumSysCount == sumCount) ? "/oa/img/yes.png" : "/oa/img/no.png") + "'></td>"
              + "</tr>");

            $("#errResultTable").slideDown(1000);//fadeIn(2000);  // slideDown
          }
        }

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
        <p style="text-align: left;" class="grad">财务管理 > 成品入库成本导入</p>
      </div>
      <div id="message" class="msg">${message}</div>

			<div id="mainArea" style="margin-top: 3px;">
				<c:import url="../main/left.jsp"/>
				<div>
					<label for="yearMonth">成本年月：</label>
					<input type="text" style="text-align: center;width:80px" id="yearMonth" name="yearMonth" readonly value="${yearMonth}">
          <label for="file">&nbsp;&nbsp;车辆入库成本表：</label>
					<input type="file" name="file" id="file"  accept=".xlsx" placeholder="Excel表">
					<%--<input type="button" onclick="postData();" value="上传" style="width:100px;height:30px;">--%>
					<input type="button" onclick="postDataNew();" value="上传文件" style="width:100px;height:30px;">
				</div>

				<div class="detail" style="margin-top:15px;">
					<div id="upText" style="width: 60%;display: none;border-radius: 5px;height: 60px; line-height: 30px;margin: auto;border: #1ba1e2 solid 1px">文件上传中。。。</div>
					<table id="errResultTable" style="width: 60%;margin:auto;display: none">
						<thead>
						 <tr>
							<td class="vert" width="15%">序号</td>
							<td class="vert" width="15%">编号</td>
							<td class="vert" width="20%">车型</td>
							<td class="vert" width="15%">系统数量</td>
							<td class="vert" width="15%">上传数量</td>
							 <td class="vert" width="20%">结果</td>
						 </tr>
						</thead>
							<tbody></tbody>
					</table>

					<table id="succResultTable" style="width: 60%;margin:auto;display: none">
						<thead>
						<tr>
							<td class="vert" width="10%">序号</td>
							<td class="vert" width="10%">编号</td>
							<td class="vert" width="20%">车型</td>
							<td class="vert" width="15%">数量</td>
							<td class="vert" width="15%">上传成本</td>
							<td class="vert" width="15%">核验成本</td>
							<td class="vert" width="15%">结果</td>
						</tr>
						</thead>
						<tbody></tbody>
					</table>
					<div style="margin-top: 40px;">&nbsp;</div>
				</div>
			</div>
    </div>
  </form>
</body>

</html>