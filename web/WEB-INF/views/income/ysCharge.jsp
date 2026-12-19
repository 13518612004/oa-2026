<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%--
	预收记账页面
	zhangl
	2022-01-24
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

</style>
<script type="text/javascript">
  $(function() {

    // $('#download').click(function () {
    //   $("body").mLoading();
		//
    //   $.ajax({
    //     headers:{token: "getYsForAuditDownload heaeder ..."},
    //     url:"getYsForAuditDownload",//请求路径
    //     type: 'post',
    //     data : JSON.stringify({'status':2, 'stop':1, 'isuse':1}),
    //     dataType: 'json',
    //     contentType : "application/json;charset=utf-8",
    //     success:function(data){
    //       var option={};
    //       option.fileName = '待记账明细表_'+formatDate(new Date()).replace(/-/g, "");
    //       option.datas=data;
    //       var toExcel=new ExportJsonExcel(option);
    //       toExcel.saveExcel();
    //       $("body").mLoading('hide');
    //     },
    //     error:function(data) {
    //       console.log("失败啦：" + data);
    //       console.log(data);
    //       $("body").mLoading('hide');
    //     }
    //   });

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
    // });

	  $("tbody tr:odd").addClass("even");

    // 确认提交
    $("#commit").click(function () {
      console.log("提交ysAduit");
      commit('ysCharge', 'ysJz');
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
  <form id="ysCharge">
  <div class="main">
		<c:import url='../main/top.jsp'/>
		<div style="width:100%;text-align: center;margin: auto;">
			<p style="text-align: left;" class="grad">财务管理 > 预收记账</p>
		</div>
		<div id="message" class="msg">${message}</div>
			<div style="margin-top: 15px;">
				<c:import url='../main/left.jsp'/>
				<div class="detail">
					<h1 style="text-align: center">预收记账</h1>
					<table style="width: 75%;margin:auto;">
						<thead>
						 <tr>
							<td class="vert" width="4%">序号</td>
							<td class="vert" width="4%">选择</td>
							<td class="vert" width="26%">预收主题</td>
							<td class="vert" width="12%">客户名称</td>
							<td class="vert" width="10%">账号</td>
							<td class="vert" width="8%">到账日期</td>
							<td class="vert" width="8%">金额</td>
							<td class="vert" width="6%">类型</td>
							<td class="vert" width="8%">提报日期</td>
							<td class="vert" width="8%">提报人员</td>
						 </tr>
						</thead>
						<c:if test="${!empty requestScope.ysList}">
							<c:forEach items="${requestScope.ysList}" var="ys" varStatus="status">
								<tbody>
								 <tr>
									 <td align="center">${status.index+1}</td>
									 <td align="center"><input type="checkbox" id="c${status.index+1}" name="jzCheck" value="${ys.id}"></td>
									 <td align="left">${ys.title}</td>
									 <td align="left">${ys.companyName}</td>
									 <td align="left">${ys.bankName}</td>
									 <td align="center"><fmt:formatDate value="${ys.indate}" pattern="yyyy-MM-dd"/></td>
									 <td align="right"><fmt:formatNumber value="${ys.money}" type="currency"/></td>
									 <td align="center">
										 <c:choose>
											 <c:when test="${ys.type eq 1}">定金</c:when>
											 <c:when test="${ys.type eq 2}">尾款</c:when>
										 </c:choose>
									 </td>
									 <td align="center"><fmt:formatDate value="${ys.createDate}" pattern="yyyy-MM-dd"/></td>
									 <td align="center">${ys.createUser}</td>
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
					<%--<div style="margin-top: 40px;">&nbsp;</div>--%>
					<div style="margin-top: 40px;">
            <c:if test="${not empty requestScope.ysList}">
						  <input type="button" id="commit" value="记账">
            </c:if>
					</div>
				</div>
			</div>
		</div>

  </form>
</body>
</html>