<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%--
	公告待审
	zhangl
	2021-08-01
--%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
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
	width: 1400px;
	height: 500px;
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
    });

    $('#yssyDetail').css('left', (document.body.clientWidth-1300)/2 + 'px');
    $('#yssyDetail').css('top', (document.body.clientHeight-300)/2 + 'px');


	  
	  $("tbody tr:odd").addClass("even");

    // 确认提交
    $("[name='commit']").click(function () {
      // alert($(this).attr('val'));
      $('#status').val($(this).attr('val'));
      if ($('#spRemark').val() == '') {
        alert("请输入【审批结果】！");
      }
      else {
        commit('page', 'updateGGSp');
      }

      // commit('page', 'updateGGSp');
    });
  });

  // 查询公告变更明细
  function getSpDetail(ggId, contractNo, myData) {

    $("#contNo").html(contractNo);
    $("#id").val(ggId);

    $.ajax({
      url:"queryGGSpDetail",//请求路径
      type: 'post',
      data : JSON.stringify({'id':ggId}),
      dataType: 'json',
      contentType : "application/json;charset=utf-8",
      success:function(data){
        // console.log(JSON.stringify(data));

        writeData(data);
        var dsData = myData.split(',');
        var html=
        '<tr>' +
        '<td style="background-color:orange" align="center">'+ dsData[0] +'</td>' +
        '<td align="center">'+ dsData[1] +'</td>' +
        '<td align="center">'+ dsData[2] +'</td>' +
        '<td align="center">'+ dsData[3] +'</td>' +
        '<td align="center">'+ dsData[4] +'</td>' +
        '<td align="center">'+ dsData[5] +'</td>' +
        '<td align="center">'+ dsData[6] +'</td>' +
        '<td align="center">'+ dsData[7] +'</td>' +
        '<td align="center">'+ dsData[8] +'</td>' +
        '<td align="center">'+ dsData[9] +'</td>' +
        '<td align="center">'+ dsData[10] +'</td>' +
        '<td align="center">'+ dsData[11] +'</td>' +
        '</tr>';

        $("#spDetail tbody").prepend(html);
      },
      error:function(data) {
      alert("失败啦：" + data);
      console.log(data);
    	}
    });

    $('#yssyDetail').slideDown(200);// slideDown

  }

  function writeData(data) {

    $("#spDetail tbody tr").remove();

    var index;
    for (index in data) {

      var myStyle;
      if (data[index].status == 1) {
        myStyle = 'style="background-color:green"';
      }
      else if (data[index].status == 2) {
        myStyle = 'style="background-color:red"';
      }
      else {
        myStyle = 'style="background-color:orange"';
      }

			$("#spDetail tbody").append(
        '<tr>' +
        '<td ' + myStyle + ' align="center">V'+ data[index].version +'</td>' +
        '<td align="center">'+ data[index].ggxh +'</td>' +
        '<td align="center">'+ data[index].zj +'</td>' +
        '<td align="center">'+ data[index].hx +'</td>' +
        '<td align="center">'+ data[index].wxcc +'</td>' +
        '<td align="center">'+ data[index].zbzl +'</td>' +
        '<td align="center">'+ data[index].vin +'</td>' +
        '<td align="center">'+ data[index].ggbz +'</td>' +
        '<td align="center">'+ formatDate(data[index].createDate) +'</td>' +
        '<td align="center">'+ data[index].createName +'</td>' +
        '<td align="center">'+ formatDate(data[index].updateDate) +'</td>' +
        '<td align="center">'+ data[index].updateName +'</td>'+
        '</tr>'
			);
    }
  }
</script>
</head>
<body>
  <form id="page">
  <div class="main">
		<c:import url='../main/top.jsp'/>
		<div style="width:100%;text-align: center;margin: auto;">
			<p style="text-align: left;" class="grad">公告管理 > 公告审批
			</p>
		</div>
		<div id="message" class="msg">${message}</div>
			<div style="margin-top: 15px;">
				<c:import url='../main/left.jsp'/>
				<div class="detail">
					<table style="width: 80%;margin:auto;">
						<thead>
						 <tr>
							<td class="vert" width="5%">序号</td>
							<td class="vert" width="10%">合同号</td>
							<td class="vert" width="5%">版本号</td>
							<td class="vert" width="10%">公告型号</td>
							<td class="vert" width="10%">轴距</td>
							<td class="vert" width="10%">后悬</td>
							<td class="vert" width="10%">外形尺寸</td>
							<td class="vert" width="10%">整备质量</td>
							<td class="vert" width="15%">车架号</td>
							<td class="vert" width="10%">变更日期</td>
							<td class="vert" width="5%">操作</td>
						 </tr>
						</thead>
						<c:if test="${!empty requestScope.spList}">
							<c:forEach items="${requestScope.spList}" var="oa" varStatus="status">
								 <tr>
									 <td align="center">${status.index+1}</td>
									 <td align="center">${oa.contractNo}</td>
									 <%--<td align="center"><a href="#" onclick="showModel(${oa.conListId})">${oa.contractNo}</a></td>--%>
										<td align="center">V${oa.version}</td>
										<td align="center">${oa.ggxh}</td>
										<td align="center">${oa.zj}</td>
										<td align="center">${oa.hx}</td>
										<td align="center">${oa.wxcc}</td>
										<td align="center">${oa.zbzl}</td>
										<td align="center">${oa.vin}</td>
										<td align="center"><fmt:formatDate value="${oa.updateDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
									 <%--<td align="center" onclick="getSpDetail(${oa.id}, '${oa.contractNo}','V${oa.version},${oa.ggxh},${oa.zj},${oa.hx},${oa.wxcc},${oa.zbzl},${oa.vin},${oa.ggbz},<fmt:formatDate value="${oa.createDate}" pattern="yyyy-MM-dd"/>,${oa.createName},<fmt:formatDate value="${oa.updateDate}" pattern="yyyy-MM-dd"/>,${oa.updateName}')"><a href="#">审批</a></td>--%>
									 <span style="display: none" id="sp${status.index}">V${oa.version},${oa.ggxh},${oa.zj},${oa.hx},${oa.wxcc},${oa.zbzl},${oa.vin},${oa.ggbz},<fmt:formatDate value="${oa.createDate}" pattern="yyyy-MM-dd"/>,${oa.createName},<fmt:formatDate value="${oa.updateDate}" pattern="yyyy-MM-dd"/>,${oa.updateName}</span>
									 <td align="center" onclick="getSpDetail(${oa.id}, '${oa.contractNo}', $('#sp${status.index}').html())"><a href="#">审批</a></td>
								 </tr>
								</tbody>
							</c:forEach>
						</c:if>
						<c:if test="${empty requestScope.spList}">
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
				<img id="close" onclick="$('#yssyDetail').slideUp(200)" title="关闭" style="float:right;margin-top: -10px;background-color: #E9E9E8;width: 25px;height: 25px;cursor: pointer;"  src="/oa/img/close.png">
				<div style="font-size: 16px;font-weight: bold;width: 100%;margin-top: 10px">合同(<span id="contNo"></span>)公告明细</div>
			</div>
			<div style="width: 100%;height:400px;overflow: auto;margin-top: 10px">
				<table id="spDetail" style="width:95%;min-width:580px;margin:auto;">
					<thead>
					<tr>
						<td class="vert">版本号</td>
						<td class="vert">公告型号</td>
						<td class="vert">轴距</td>
						<td class="vert">后悬</td>
						<td class="vert">外形尺寸</td>
						<td class="vert">整备质量</td>
						<td class="vert">车架号</td>
						<td class="vert">公告备注</td>
						<td class="vert">新增日期</td>
						<td class="vert">新增人员</td>
						<td class="vert">变更日期</td>
						<td class="vert">变更人员</td>
					</tr>
					</thead>
          <tbody></tbody>
				</table>

				<div style="width:60%;margin:auto;margin-top:10px">
					<textarea id="spRemark" name="spRemark" cols="4" style="background-repeat:no-repeat;min-width: 480px;min-height: 70px;border-radius: 5px;resize: none" placeholder="审批意见（必填）：" onfocus="$(this).css('color', 'black')" onmouseout="$(this).css('border', 'none')"></textarea>
				</div>
				<div style="margin:auto;margin-top:10px">
					<input type="button" name="commit" value="同意" val="1" onmousemove="$('textarea').css({'border':'2px solid green', 'color':'green'})">
					<input type="button" style="margin-left: 20px" name="commit" value="否决" val="2" onmousemove="$('textarea').css({'border':'2px solid red','color':'red'})">
				</div>
			</div>
		</div>

    <%--公告id--%>
    <input type="hidden" id="id" name="id">
    <input type="hidden" id="status" name="status">
  </form>
</body>
</html>