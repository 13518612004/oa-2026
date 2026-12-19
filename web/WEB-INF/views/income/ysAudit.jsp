<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%--
	预收待审页面
	zhangl
	2020-04-08
--%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<%--<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css">--%>
<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/JsonExportExcel.min.js'/>"></script>
<style type="text/css">
input:HOVER {
  cursor: pointer;
}
.even{background:#D5EBF9;}
 
.odd{background:#FFFFEE;}

table tbody tr:HOVER {
  background:#FFFFEE;
}

input[type=text], input[type=button], select {
	border:none;
	border:1px solid #95B8E7;
	height: 25px;
	border-radius: 5px;
}

#yssyDetail {
	/*     background: #E8E8E7;FA2 AAABAD*/
  /*E8E8E7*/
	background: #E8E8E7;
	width: 1000px;
	height: 350px;
	overflow:auto;
	position:fixed;
	z-index: 1000;
	filter:alpha(Opacity=95);-moz-opacity:0.95;opacity: 0.95;
	display: none;
	border-radius: 10px;
	box-shadow: 5px 5px 5px #888888;
}
</style>
<script type="text/javascript">
  $(function() {

    $('#download').click(function () {
      $("body").mLoading();

      $.ajax({
        headers:{token: "getYsForAuditDownload heaeder ..."},
        url:"getYsForAuditDownload",//请求路径
        type: 'post',
        data : JSON.stringify({'status':2, 'stop':1, 'isuse':1}),
        dataType: 'json',
        contentType : "application/json;charset=utf-8",
        success:function(data){
          var option={};
          option.fileName = '待记账明细表_'+formatDate(new Date()).replace(/-/g, "");
          option.datas=data;
          var toExcel=new ExportJsonExcel(option);
          toExcel.saveExcel();
          $("body").mLoading('hide');
        },
        error:function(data) {
          console.log("失败啦：" + data);
          console.log(data);
          $("body").mLoading('hide');
        }
      });

      /*var option={};
      option.fileName = 'excel';
      option.datas=[
        {
          //第一个sheet
          sheetData:[{"one":"一行一列",'two':'一行二列'},{one:'二行一列',two:'二行二列'}],
          sheetName:'sheet',
          sheetFilter:['two','one'],
          sheetHeader:['第一列','第二列']
        },
        {
          //第二个sheet
          sheetData:[{one:'一行一列',two:'一行二列'},{one:'二行一列',two:'二行二列'}]
        }
      ];
      var toExcel=new ExportJsonExcel(option);
      toExcel.saveExcel();*/
    });

    $('#yssyDetail').css('left', (document.body.clientWidth-800)/2 + 'px');
    $('#yssyDetail').css('top', (document.body.clientHeight-350)/2 + 'px');

    /*	  jeDate("#planBeginDate",{format: "YYYY-MM-DD"});
        jeDate("#planEndDate",{format: "YYYY-MM-DD"});
        jeDate("#pushBeginDate",{format: "YYYY-MM-DD"});
        jeDate("#pushEndDate",{format: "YYYY-MM-DD"});
        jeDate("#kuinBeginDate",{format: "YYYY-MM-DD"});
        jeDate("#kuinEndDate",{format: "YYYY-MM-DD"});	  */
	  
	  $("tbody tr:odd").addClass("even");

    // 确认提交
    $("#commit").click(function () {
      console.log("提交ysAduit");
      commit('ysAduit', 'ysUseConfirm');
    });
  });

  function getYssyList(yysyId, contractNo) {

    // $("body").mLoading('show');
    $.ajax({
      url:"getYssyList",//请求路径
      type: 'post',
      data : JSON.stringify({'id':yysyId}),
      dataType: 'json',
      contentType : "application/json;charset=utf-8",
      success:function(data){
        // console.log(JSON.stringify(data));
        $("#contNo").html(contractNo);
        $("#contractNo").val(contractNo);
        $("#id").val(yysyId);
        writeData(data);
      },
      error:function(data) {
      alert("失败啦：" + data);
      console.log(data);
    	}
    });

    // $("body").mLoading("hide");//隐藏loading组件
    $('#yssyDetail').slideDown(200);// slideDown

  }

  function writeData(data) {

    $("#yssyList tbody tr").remove();

    var index;
    for (index in data) {
			$("#yssyList tbody").append(
				'<tr>' +
        '<td align="center">'+ (Number(index) + 1) +'</td>' +
				'<td align="center">'+ data[index].companyName +'</td>' +
        '<td align="center">'+ data[index].zzr +'</td>' +
        '<td align="center">'+ formatMoney(data[index].money) +'</td>' +
        '<td align="center">'+ formatDate(data[index].indate) +'</td>' +
        '<td align="center">'+ data[index].bank +'</td>' +
        '<td align="center">'+ ((data[index].isuse == 1) ? '<span style="color: blue">未记账</span>' : '<span style="color: red">已记账</span>') +'</td>' +
        '<td align="center">'+ data[index].ysUser +'</td>' +
        '<td align="center">'+ formatDate(data[index].createDate)+'</td>' +
				'</tr>'
			);
    }

    $("#yssyList tr:even").addClass("even");
  }
</script>
</head>
<body>
  <form id="ysAduit">
  <div class="main">
		<c:import url='../main/top.jsp'/>
		<div style="width:100%;text-align: center;margin: auto;">
			<p style="text-align: left;" class="grad">财务管理 >
				<c:choose>
					<c:when test="${param.status eq 1 and param.stop eq 1}">预收确认</c:when>
					<c:when test="${param.status eq 2 and param.stop eq 1}">预收记账</c:when>
				</c:choose>
			</p>
		</div>
		<div id="message" class="msg">${message}</div>
			<div style="margin-top: 15px;">
				<c:import url='../main/left.jsp'/>
				<div class="detail">
					<h1 style="text-align: center">
						<c:choose>
							<c:when test="${param.status eq 1 and param.stop eq 1}">预收确认</c:when>
							<c:when test="${param.status eq 2 and param.stop eq 1}">预收记账</c:when>
						</c:choose>
					</h1>
					<table style="width: 70%;margin:auto;">
						<thead>
						 <tr>
							<td class="vert" width="10%">序号</td>
							<td class="vert" width="10%">销售区域</td>
							<td class="vert" width="15%">合同号</td>
							<td class="vert" width="10%">类型</td>
							<td class="vert" width="10%">状态</td>
							<td class="vert" width="10%">定金</td>
							<td class="vert" width="10%">提报人</td>
							<td class="vert" width="15%">提报日期</td>
							<td class="vert" width="10%">操作</td>
						 </tr>
						</thead>
						<c:if test="${!empty requestScope.ysList}">
							<c:forEach items="${requestScope.ysList}" var="oa" varStatus="status">
								<tbody <c:if test="${planDays > 5}">style='color: red'</c:if>>
								 <tr>
										<td align="center">${status.index+1}</td>
									 <td align="center">${oa.areaName}</td>
									 <td align="center"><a href="#" onclick="showModel(${oa.conListId})">${oa.contractNo}</a></td>
										<td align="center">
										 <c:choose>
											 <c:when test="${oa.type eq 1}">原车定金</c:when>
											 <c:when test="${oa.type eq 2}">调车定金</c:when>
											 <c:when test="${oa.type eq 3}">合同尾款</c:when>
											 <c:when test="${oa.type eq 4}">合同扣款</c:when>
										 </c:choose>
										</td>
										<td align="center">
											<c:choose>
												<c:when test="${oa.status eq 1}">待确认</c:when>
												<c:when test="${oa.status eq 2}">待记账</c:when>
												<c:when test="${oa.status eq 3}">待结算</c:when>
												<c:when test="${oa.status eq -1}">已退回</c:when>
											</c:choose>
											<c:choose>
												<c:when test="${oa.stop eq 1}"><span class="blue">（正常）</span></c:when>
												<c:when test="${oa.stop eq 2}"><span class="red">（挂起）</span></c:when>
											</c:choose>
										</td>
										<td align="center">
											<fmt:formatNumber value="${oa.money}" type="currency"/>
										</td>
										<td align="center">${oa.ysUser}</td>
										<td align="center"><fmt:formatDate value="${oa.createDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
									 <td align="center" onclick="getYssyList(${oa.id}, '${oa.contractNo}')"><a href="#">详情</a></td>
								 </tr>
								</tbody>
							</c:forEach>
						</c:if>
						<c:if test="${empty requestScope.ysList}">
							<tr>
								<td colspan="20">查无资料！</td>
							</tr>
						</c:if>
					</table>
					<div style="margin-top: 40px;">&nbsp;</div>
				</div>
			</div>
		</div>

		<div id="yssyDetail">
			<div style="width: 100%;text-align: center;height:30px;background-color: #E9E9E8">
				<%--<img id="close" onclick="$('#yssyDetail').slideUp(200)" title="关闭" style="float:right;margin-top: -10px;background-color: #E9E9E8;width: 25px;height: 25px;cursor: pointer;"  src="/oa/img/close.png">--%>
				<div style="font-size: 16px;font-weight: bold;width: 100%;margin-top: 10px">合同(<span id="contNo"></span>)定金明细</div>
			</div>
			<div style="width: 100%;height:260px;overflow: auto;margin-top: 10px">
				<table id="yssyList" style="width:95%;min-width:580px;margin:auto;">
					<thead>
					<tr>
						<td class="vert">序号</td>
						<td class="vert">客户名称</td>
						<td class="vert">转账人</td>
						<td class="vert">金额</td>
						<td class="vert">到账日期</td>
						<td class="vert">账号名称</td>
						<td class="vert">状态</td>
						<td class="vert">提报人</td>
						<td class="vert">提报日期</td>
					</tr>
					</thead>
          <tbody></tbody>
				</table>

				<div style="width:60%;margin:auto;margin-top:10px">
					<textarea id="qrBz" name="qrBz" cols="4" style="min-width: 480px;min-height: 70px;border-radius: 5px;resize: none" placeholder="备注："></textarea>
				</div>
				<div style="margin:auto;margin-top:10px">
					<input type="button" id="commit" value="确认">
					<input type="button" style="margin-left: 20px" id="cancel" value="取消" onclick="$('#yssyDetail').slideUp(200)">
				</div>
			</div>
		</div>

    <%--用于保存合同号--%>
    <input type="hidden" id="contractNo" name="contractNo">
    <%--预收id--%>
    <input type="hidden" id="id" name="id">
		<input type="hidden" id="status" name="status" value="${param.status}">
		<input type="hidden" id="stop" name="stop" value="${param.stop}">

    <%--记账页面显示--%>
    <c:if test="${not empty requestScope.ysList and param.status eq 2}">
      <div id="download" style="z-index: 9999; position: fixed ! important; right: 40px; top: 130px;">
        <input type="button" id="printHt" value="导出明细"
               style="border: none;cursor:pointer;border:#95D2FF 1px solid;border-radius: 5px">
      </div>
    </c:if>
  </form>
</body>
</html>