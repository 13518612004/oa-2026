<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<%--<link rel="stylesheet" href="<c:url value='/css/demo.css'/>" type="text/css">--%>
<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<style type="text/css">

	table {
 		margin:20px;  /* 外边距50px */
    border-collapse:collapse; /* 合并为单一的边框线 */
	}

table tr {
		height: 35px;
	}

	table tr td  {
		vertical-align: middle;
		padding:10px;border:1px solid #95D2FF;
	}
	
	table tr:HOVER {
	  background: #FFFFEE;
	}
	#sortName:HOVER {
		cursor: pointer;
}

  input:HOVER {
    cursor: pointer;
  }

	.carType {
		list-style-type: demical;
	}
	
	select  {
		border-radius: 3px;
 		text-align: center;
 		text-align-last:center;
	}
	input[type=text], input[type=button], select {
		border:none;
		border:1px solid #95B8E7;
		height: 25px;
		border-radius: 5px
	}

  #detailPanel {
    /*     background: #E8E8E7;FA2 AAABAD*/
    /*E8E8E7*/
    background: #E8E8E7;
    width: 1000px;
    height: 700px;
    overflow:auto;
    position:fixed;
    z-index: 1000;
    filter:alpha(Opacity=95);-moz-opacity:0.95;opacity: 0.95;
    display: none;
    border-radius: 10px;
    box-shadow: 5px 5px 5px #888888;
  }


  #title {
    height: 25px;
    border-top: #E8E8E7 1px solid;
    border-bottom: #E8E8E7 1px solid;
    background-color: #DAEEFE;
    width: 95%;
    margin: auto;
  }

  #title ul {
    list-style: none;
    margin-left: 5px;
  }

  #title li {
    display: inline;
    line-height: 25px;
    width: 11%;
    float:left

  }

  #title a {
    color: #fff;
    text-decoration: none;
    padding: 20px 20px;
  }

  #title a:hover {
    background-color: #060;
  }

</style>
<script type="text/javascript">

	$(function() {
    $('#detailPanel').css('left', (document.body.clientWidth-1000)/2 + 'px');
    $('#detailPanel').css('top',  '190px'); // (document.body.clientHeight-500)/2 +

		onFocus("taskTotal");		
		jeDate("#yearMonth",{isinitVal : false,format: "YYYY-MM"});
		$("tbody tr:odd").addClass("even");
		
		// 新增验证
		$("#commit").click(function() {
			
			// 清空提示信息
			$("#message").html("");
						
			// 验证销售任务月份、销售区域
			if (textEmpty("yearMonth")) {
				$("#area").css("background-color", "");
				// 验证销售区域
				if ($("#area").find("option:selected").text().trim() === '---') {
					//showMsg("【销售区域】不能为空");
					$("#area").css("background-color", "red");
					return;
				}
				
				// 如果是首达公司不验证数量
        if ($("#area").val() != 1166) {
					// 销售数量不能为空	
					if (textEmpty("taskTotal")) {
						var taskTotal = $("#taskTotal").val().trim();
						
						// 验证是否为正整数
						var reg = /^[0-9]\d*$/;
						if (!reg.test(taskTotal)) {
							//$("#message").html("【任务数量】应为正整数！");
							showMsg("【任务数量】应为正整数！");
							return;
						}						
						commit("salesTask","createSalesTask");
					}
				}
        else {
        	commit("salesTask","createSalesTask");
        }
			}
		});
		
		// 查询
		$("#query").click(function() {
			var yearMonth = $("#yearMonth").val();
			
			if (yearMonth != '' && yearMonth < '2019-04') {
				showMsg("【任务月份】不得小于2019年4月！");
				return;
			}
			commit("salesTask","querySalesTask");
		});

		// 详情
		$('.salesDetail').click(function () {
      // {
      //   text:"",//加载文字，默认值：加载中...
      //     icon:"",//加载图标，默认值：一个小型的base64的gif图片
      //   html:false,//设置加载内容是否是html格式，默认值是false
      //   content:"",//忽略icon和text的值，直接在加载框中显示此值
      //   mask:true//是否显示遮罩效果，默认显示
      // }
      $("#detailDiv").mLoading();
		  var trArray = $(this).parent().parent().children();
		  $('#detailTitle').html(trArray.eq(2).text()+' [' + trArray.eq(1).text() + '] 销售明细');
		  $('#title').html(
		    '<ul>'
          + '<li><span style="font-weight: bold">任务量：</span>' + myGetVale(trArray.eq(3).text()) + '</li>'
          + '<li><span style="font-weight: bold">调入量：</span>' + myGetVale(trArray.eq(5).text()) + '</li>'
          + '<li><span style="font-weight: bold">下单量：</span>' + myGetVale(trArray.eq(4).text()) + '</li>'
          + '<li><span style="font-weight: bold">完成量：</span>' + myGetVale(trArray.eq(6).text()) + '</li>'
          + '<li><span style="font-weight: bold">完成率：</span>' + myGetVale(trArray.eq(8).text()) + '</li>'
          + '<li><span style="font-weight: bold">提车量：</span>' + myGetVale(trArray.eq(9).text()) + '</li>'
          + '<li><span style="font-weight: bold">提车率：</span>' + myGetVale(trArray.eq(10).text()) + '</li>'
          + '<li><span style="font-weight: bold">样车：</span>' + myGetVale(trArray.eq(7).text()) + '</li>'
          + '<li><span style="font-weight: bold">调出量：</span>' + myGetVale(trArray.eq(11).text()) + '</li>'
        + '</ul>'
      );

      $('#yssyList > tbody > tr').remove();
      $('#detailPanel').slideDown(200);

      $.ajax({
        type : 'POST',
        url  : 'querySalesDetail',
        contentType : 'application/json;charset=UTF-8',
        data : JSON.stringify({"yearMonth" : trArray.eq(1).text(), "area" : $(this).attr('val')}),
        success : function(result) {
          var listTiaoRu = result.listTiaoRu;
          var listXiaDan = result.listXiaDan;
          var listYangChe = result.listYangChe;
          var listTiaoChu = result.listTiaoChu;

          var myIndex = 1;

          // 显示调入明细
          for (var i = 0; i < listTiaoRu.length; i++) {
            showDetail(myIndex, '调入', listTiaoRu[i]);
            myIndex++;
          }

          // 显示下单
          for (var i = 0; i < listXiaDan.length; i++) {
            showDetail(myIndex, '下单', listXiaDan[i]);
            myIndex++;
          }

          // 显示样车
          for (var i = 0; i < listYangChe.length; i++) {
            showDetail(myIndex, '样车', listYangChe[i]);
            myIndex++;
          }

          // 显示调出
          for (var i = 0; i < listTiaoChu.length; i++) {
            showDetail(myIndex, '调出', listTiaoChu[i]);
            myIndex++;
          }

          // 判断
          if (myIndex == 1) {
            $('#yssyList > tbody').append(
              '<tr><td align="center" colspan="10"><span class="red">查无资料！</span></td></tr>');
          }

          $("#yssyList tr:even").addClass("even");
          // 清空缓存
          var listTiaoRu = '';
          var listXiaDan = '';
          var listYangChe = '';
          var listTiaoChu = '';

          $("#detailDiv").mLoading('hide');
        },
				error : function (result) {
          $('#yssyList > tbody').append(
            '<tr><td align="center" colspan="10"><span class="red">数据异常！请联系管理员：' + result.status + '-->' + result.responseURL + '</span></td></tr>');
        }
      });
    });
	});

	// 显示明细
	function showDetail(myIndex, myType, obj) {
	  console.log("222>>"+JSON.stringify(obj));

	  var ccrq = formatDate(obj.ccrq);

    $('#yssyList > tbody').append(
      '<tr>'
      +'<td align="center">' + myIndex + '</td>'
      +'<td align="center">' + getValue(obj.saleUser) + '</td>'
      +'<td align="center">' + obj.contractNo + '</td>'
      +'<td align="left">' + getValue(obj.companyName) + '</td>'
      +'<td align="center">' + myType + '</td>'
      +'<td align="center">' + ((ccrq == '1970-01-01') ? '' : ccrq)  + '</td>'
      +'<td align="center">' + getValue(obj.kuinDateStr) + '</td>'
      +'<td align="center">' + getValue(obj.kuoutDateStr) + '</td>'
      +'</tr>'
    );
  }

  function myGetVale(val) {
	  return (val.length == 23 || val.length == 35) ? '无' : val;
  }
</script>
</head>
<body>
	<form id="salesTask">
	<div class="main" >
		<c:import url='../main/top.jsp'/>
			<div style="width:100%;text-align: center;margin: auto;">
				<p style="text-align: left;" class="grad">销售管理 > 销售任务</p>
			</div>
			<div id="message" class="msg">${message}</div>
			<div style="margin-top: 3px">
				<c:import url="../main/left.jsp"/>
				<div style="text-align:center;margin:0 auto;">
					<table style="width:60%;min-width:1000px;margin:auto;">
						<tr>
							<td width="10%" align="right"><p>任务月份：</p></td>
							<td width="20%">
								<input class="text" type="text" style="border-radius:3px" id="yearMonth" name="yearMonth" readonly="readonly" value="${requestScope.yearMonth}">
							</td>
							<td width="15%" align="right"><p>销售区域：</p></td>
							<td width="25%">
								<select id="area" name="area" style="font-size:12px">
									<c:forEach items="${requestScope.areas}" var="area">
										<option value="${area.ord}" <c:if test='${requestScope.area eq area.ord}'>selected</c:if>>
											<c:out value="${area.sort1}"/>
										</option>
									</c:forEach>
								</select>
							</td>
							<%-- 高层和张龙、赵庆有权限 --%>
						  <c:if test="${(gate.sorce eq 0) or (gate.ord eq 105) or (gate.ord eq 698)}">
								<td width="10%" align="right"><span>任务数量：</span></td>
								<td width="20%">
										<input type="text" class="text" style="border-radius:3px" id="taskTotal" name="taskTotal" 
											value="${requestScope.taskTotal}" placeholder="正整数">
										<input style="float:right;" type="button" id="commit" name="commit" value="新增">
								</td>
							</c:if>
						</tr>
					</table>
					<div style="width:60%;height:20px;min-width:1000px;margin:auto;margin-top: 10px">						
						<input style="float:right;margin-right: 70px" type="button" id="query" name="query" value="查询">
					</div>
					
					<div id="detailDiv" style="margin-top:10px;" class="detail">
						<c:if test="${not empty requestScope.salesList}">
							<table style="width:70%;min-width:1000px;margin:auto;">
								<tr>
									<td class="vert">序号</td>
									<td class="vert">任务年月</td>
									<td class="vert">销售区域</td>
									<td class="vert">任务量</td>
									<td class="vert">下单量</td>
									<td class="vert">调入量</td>
									<td class="vert">完成量</td>
									<td class="vert">样车</td>
									<td class="vert">完成率</td>
									<td class="vert">提车量</td>
									<td class="vert">提车率</td>
									<td class="vert">调出量</td>
									<td class="vert">操作</td>
								</tr>
								<%-- 任务总数 --%>
 								<c:set var="sumTask" value="0" />
 								<%-- 下单总数 --%>
 								<c:set var="sumXd" value="0" />
 								<%-- 完成总数 --%>
								<c:set var="sumContCount" value="0" />
								<%-- 出库总数 --%>
								<c:set var="sumKuoutCount" value="0" />
								<%-- 样车总数 --%>
								<c:set var="sumYcCount" value="0" />
								<%-- 调入总数 --%>
								<c:set var="sumTiaoInCount" value="0" />
								<%-- 调出总数 --%>
								<c:set var="sumTiaoOutCount" value="0" />
								<c:forEach items="${requestScope.salesList}" var="sales" varStatus="status">
									<tr>
										<td align="center">${status.index+1}</td>
										<td align="center">${sales.yearMonth}</td>
										<td align="center">${sales.areaName}</td>
										
										<%--任务量 --%>
										<td align="center">
											${sales.taskTotal}
											<c:set var="sumTask" value="${sumTask + sales.taskTotal}" />
										</td>
										
										<%--下单量 --%>
										<td align="center">
											${sales.xdCount}
											<c:set var="sumXd" value="${sumXd + sales.xdCount}" />
										</td>
										
										<%--调入量 --%>
										<td align="center">
											<c:if test="${sales.tiaoInCount > 0}">
												${sales.tiaoInCount}
												<c:set var="sumTiaoInCount" value="${sumTiaoInCount + sales.tiaoInCount}" />
											</c:if>
										</td>
										
										<%--完成量--%>
										<td align="center">
											<c:if test="${sales.contCount > 0}">${sales.contCount}</c:if>
											<c:set var="sumContCount" value="${sumContCount + sales.contCount}" />
										</td>
										
										<%--样车 --%>
										<td align="center">
											<c:if test="${sales.ycCount > 0}">
												${sales.ycCount}
												<c:set var="sumYcCount" value="${sumYcCount + sales.ycCount}" />
											</c:if>
										</td>
										
										<%--完成率 --%>
										<td align="center">
											<c:if test="${sales.contCount > 0}">
											<fmt:formatNumber value="${sales.contCount/sales.taskTotal}" minFractionDigits="2" type="percent" />
											</c:if>
										</td>
										
										<%--提车量 --%>
										<td align="center">
											<c:if test="${sales.kuoutCount > 0}">
												${sales.kuoutCount}
												<c:set var="sumKuoutCount" value="${sumKuoutCount + sales.kuoutCount}" />
											</c:if>
										</td>
										
										<%--提车率 --%>
										<td align="center">
											<c:if test="${sales.kuoutCount > 0}">
												<fmt:formatNumber value="${sales.kuoutCount/sales.contCount}" minFractionDigits="2" type="percent" />
											</c:if>
										</td>
										
										<%--调出量 --%>	
										<td align="center">
											<c:if test="${sales.tiaoOutCount > 0}">
												${sales.tiaoOutCount}
												<c:set var="sumTiaoOutCount" value="${sumTiaoOutCount + sales.tiaoOutCount}" />
											</c:if>
										</td>

										<%--操作 --%>
										<td align="center">
											<a href="#" class="salesDetail" val="${sales.area}" title="${sales.areaName}">详情</a>
										</td>
									</tr>
								</c:forEach>
								<tr style="color: red">
									<td colspan="3" align="center" class="bold">总计</td>
									<td align="center" class="bold">${sumTask}</td>									
									<td align="center" class="bold">
										<c:if test="${sumXd > 0}">${sumXd}</c:if>
									</td>
									<td align="center" class="bold">
										<c:if test="${sumTiaoInCount > 0}">${sumTiaoInCount}</c:if>
									</td>
									<td align="center" class="bold">
										<c:if test="${sumContCount > 0}">${sumContCount}</c:if>
									</td>
									<td align="center" class="bold">
										<c:if test="${sumYcCount > 0}">${sumYcCount}</c:if>
									</td>
									<td align="center" class="bold">
										<c:if test="${sumContCount > 0}">
											<fmt:formatNumber value="${sumContCount/sumTask}" minIntegerDigits="1" maxFractionDigits="2" minFractionDigits="2" type="percent"  />
										</c:if>
									</td>
									<td align="center" class="bold">
										<c:if test="${sumKuoutCount > 0}">${sumKuoutCount}</c:if>
									</td>
									<td align="center" class="bold">
										<c:if test="${sumKuoutCount > 0}">
											<fmt:formatNumber value="${sumKuoutCount/sumContCount}" minIntegerDigits="1" maxFractionDigits="2" minFractionDigits="2" type="percent" />
										</c:if>
									</td>
									<td align="center" class="bold"><c:if test="${sumTiaoOutCount > 0}">${sumTiaoOutCount}</c:if></td>
									<td></td>
								</tr>
							</table>
						</c:if>
					<div style="width:100%;height:50px;"></div>
					</div>
				</div>
		  </div>
	 </div>

    <div id="detailPanel">
      <div style="width: 100%;text-align: center;height:30px;background-color: #E9E9E8">
        <img id="close" onclick="$('#detailPanel').slideUp(200)" title="关闭" style="float:right;margin-top: -10px;background-color: #E9E9E8;width: 25px;height: 25px;cursor: pointer;"  src="/oa/img/close.png">
        <div id="detailTitle" style="font-size: 16px;font-weight: bold;width: 100%;margin-top: 10px"></div>
        <div id="title" style="margin-top: 5px"></div>

        <%--style="padding:3px;width: 100%;margin: auto"--%>
      </div>
      <div style="width: 100%;height:600px;overflow: auto;margin-top: 25px">
        <table id="yssyList" style="width:95%;min-width:580px;margin:auto;">
          <thead>
          <tr>
            <td class="vert">序号</td>
            <td class="vert">销售经理</td>
            <td class="vert">合同号</td>
            <td class="vert">客户</td>
            <td class="vert">类型</td>
            <td class="vert">约定出车</td>
            <td class="vert">实际入库</td>
            <td class="vert">提车时间</td>
          </tr>
          </thead>
          <tbody></tbody>
        </table>

        <%--<div style="margin:auto;margin-top:10px">--%>
          <%--<input type="button" id="" value="确认">--%>
          <%--<input type="button" style="margin-left: 20px" id="cancel" value="取消" onclick="$('#detailPanel').slideUp(200)">--%>
        <%--</div>--%>
      </div>
    </div>
	</form>
</body>
</html>