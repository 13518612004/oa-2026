<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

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
<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
<style type="text/css">
checkbox:HOVER {
	cursor: pointer;
}

.even {
	background: #D5EBF9;
}

.odd {
	background: #FFFFEE;
}

.selected {
	background: #FF9900;
}

table tbody tr:HOVER {
	background: #FFFFEE;
}

/* p标签 */
.selectp {
	border-radius: 5px;
	cursor: pointer;
	border: 1px solid #95D2FF;
}

/* 查询表头 */
.qhead {
	width: 100%;
	height: 35px;
	margin: 0 auto;
}

.qhead ul {
	width: 800px;
	height: auto;
	margin: 0 auto;
	/*   float: left; */
	text-align: center;
}

.qhead ul li {
	width: 100px;
	height: auto;
	float: left;
	background-color: #fff;
	text-align: center;
	/*   border: 1px solid #f00; */
	list-style-type: none;
	font-size: 12px;
	color: black;
	/*    background-color: #CCFFFF; */
	border-bottom: 1px solid #fff;
	/*    filter：alpha(opacity=80); */
	/*    height: 25px; */
	padding-top: 5px;
}

.qhead ul li p {
	font-weight: bold;
	text-align: center;
	/*   border: 1px solid #f00; */
}

.selectpd {
	display: none;
	position: absolute;
	margin-left: 0px;
	margin-top: -1px;
}

.selectpd ul {
	border-radius: 5px;
	width: 130px;
	height: auto;
	float: left;
}

.selectpd ul li {
	border-radius: 5px;
	width: 130px;
	height: 20px;
	float: left;
	cursor: pointer;
	background-color: #ddd;
}

.selectpd ul li:HOVER {
	background-color: #5dd;
}
input[type=text], input[type=button], textarea {
	border:none;
	border:1px solid #95B8E7;
	height: 25px;
	border-radius: 5px
}
</style>
<script type="text/javascript">
	$(function() {
		//datePickerInit("recordDateStr" , "YYYY-MM-DD hh:mm:ss" , true);
		jeDate("#recordDateStr", {
			isinitVal : true,
			//festival:true,
			//multiPane:false,
			format : "YYYY-MM-DD"
		});
		$("tbody tr:odd").addClass("even");
		$("#contractNo").focus();

		// 打开下拉选单
		$(".selectp").click(function() {

			$(".selectpd").show(200);
		});

		// 下拉选单的点击事件,并且查询
		$(".selectpd ul li").click(function() {
			$(".selectp").html($(this).html());
			$(this).parent().parent().prev().val($(this).attr("val"));
			//$("#paramTeamName").val($(this).attr("val"));
			$("#paramTeamName").val($(".selectp").html());
			commit("taskList", "getPushContract");
			$(".selectpd").hide(200);
		});

		$(".selectpd").mouseleave(function() {

			$(".selectpd").hide();
		});

		// 点击登记给实际工时费记录值
		$("[name='record']").click(function() { alert(222);
			var index = $(this).attr("index");
			if ($(this).is(":checked")) {

				// 赋值实际工时费，备注信息可编辑
				$("#money" + index).val($(this).attr("money"));
				$("#remark" + index).removeAttr("readonly");
				$("#remark" + index).focus();
			} else {
				// 清空实际工时费和备注信息，备注信息不可编辑
				$("#money" + index).val("");
				$("#remark" + index).val("");
				$("#remark" + index).attr("readonly", "readonly");
			}
		});

		// 提交登记
		$("#commit").click(
				function() {
					//清空提示信息
					$("#message").html("");

					// 登记日期不可为空
					if ($("#recordDateStr").val() == "") {
						alert("【登记日期】不能为空！");
						$("#recordDateStr").css("background", "red");
						return;
					}

					// 判断是否勾选登记
					if ($("[name='record']:checked").length == 0) {

						alert("请勾选【登记】项!");
						return;
					}

					// 用于标识【登记日起】应大于等于【派工日期】
					var flag = false;

					// 将勾选的【实际工时费】和【备注信息】添加到checkbox中
					$("[name='record']").each(function(i) {

								var index = $(this).attr("index");
								if ($(this).is(":checked")) {

									var pushDate = $("#pushDate" + index).html().trim();
									var recordDate = $("#recordDateStr").val().trim();

									//判断登记日期不得小于派工日期
									if (recordDate < pushDate) {

										$("#pushDate" + index).css(
												"background", "red");
										flag = true;
									}
									// 清空值
									$("#dataList" + index).val("");

									// 合同id，实际工时费，备注信息
									var id = $(this).val();
									var money = $("#money" + index).val();
									var remark = $("#remark" + index).val();
									$("#dataList" + index).val(id + "^" + money + "^" + remark);
								}
							});

					if (flag) {

						alert("【登记日期】不得小于【派工日期】！");
					} else {

						commit("taskList", "createTask");
					}
				});

    $("[name='record2']").click(function() {
      $('#taskInfo').val($(this).attr("svalue"));
      var top = (document.documentElement.clientHeight-500)/2;
      var left = (document.documentElement.clientWidth-1100)/2;
      // 弹窗选择明细
      window.open("qeryTaskJpgs?processId="+ $(this).attr("processId") + '&money=' + $(this).attr("money") +'&contract='+ $(this).attr("contract"), "工时明细",
          "height=600,width=1100,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=no,resizable=no,location=no, status=no");
		});
		// 勾选复选框，带出工时费，并且备注信息可填
		$("[name='record']").click(function() {
			
			// 如果为装轴组，显示弹窗（20210715 调整为150）
			if (($("#teamId").val() == 150) && ($(this).is(':checked'))) {
				var top = (document.documentElement.clientHeight-600)/2;
		    var left = (document.documentElement.clientWidth-1000)/2;
				var index = $(this).attr("index");
				//setBakckgoundAndOpacity("body",'#000000','0.2');
				jQuery('#zhou').show();
				jQuery('#zhou').css({'background' : 'rgba(0,0,0,0.5)'});
				// 弹窗选择明细
				window.open("getZhou?trans="+$('#trans'+index).val()+"&money=money"+index+"&index="+index, "装轴明细", 
    			"height=500,width=1000,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=no,resizable=no,location=no, status=no");
			}
			else {
				var index = $(this).attr("index");
          if ($(this).is(":checked")) {
					// 赋值实际工时费，备注信息可编辑
					$("#money" + index).val($(this).attr("money"));
					$("#remark" + index).removeAttr("readonly");
					$("#remark" + index).focus();
				} else {
					// 清空实际工时费、备注信息、装轴明细、备注信息不可编辑
					$("#money" + index).val("");
					$("#remark" + index).val("");
					$("#zhouDetails" + index).val("");
					$("#remark" + index).attr("readonly", "readonly");
				}
			}
		});

		// 全选
		$("#all").click(function() {
			if ($("#all").attr("checked")) {
				$("[name='record']").each(function(i) {
					//	$(this).removeAttr("checked");
					$(this).attr("checked", "checked");
					$(this).click();
					$(this).removeAttr("checked");
					$(this).attr("checked", "checked");
				});
			} else {
				$("[name='record']").removeAttr("checked");
				$("[name='record']").click();
				$("[name='record']").removeAttr("checked");
			}
		});

		// 取消全选
		$("[name='contractIds']")
				.click(
						function() {
							if ($("[name='contractIds']:checked").length < $("[name='contractIds']").length) {

								$("#all").removeAttr("checked");
							} else {
								$("#all").attr("checked", "checked");
							}
						});
	});
</script>
</head>
<body>
	<form id="taskList">
		<div class="main">
			<c:import url='../main/top.jsp' />
			<div style="width: 100%; text-align: center; margin: auto;">
				<p style="text-align: left;" class="grad">生产管理 > 生产登记</p>
			</div>
			<div id="message" class="msg">${message}</div>
			<div style="margin-top: 15px;">
				<c:import url="../main/left.jsp"/>
				<div class="qhead">
					<ul>
						<li style="width: 200px;"><span>登记日期：<input class="text" type="text" id="recordDateStr"
								name="recordDateStr" readonly="readonly" value="${param.recordDateStr}"></span></li>
						<li><span style="float:right;">生产班组：</span></li>
						<li style="width: 130px;border-radius: 5px">
							<p id="teamName" class="selectp">
								<c:choose>
									<c:when test="${!empty param.paramTeamName}">${param.paramTeamName}</c:when>
									<c:otherwise>
										<span style="color: red">请选择班组</span>
									</c:otherwise>
								</c:choose>
							</p>
							<input type="hidden" id="teamId" name="teamId" value="${param.teamId}">
							<div class="selectpd">
								<ul>
									<c:forEach items="${requestScope.teams}" var="team">
										<li val="${team.id}">${team.name}</li>
										<c:if test="${team.id eq param.teamId }">
											<c:set var="paramTeam" value="${team.name}" />
										</c:if>
									</c:forEach>
								</ul>
							</div>
						</li>
						<%--<li><input type="button" id="commit" name="commit" value="提交登记"></li>--%>
					</ul>
				</div>
			</div>
			<div class="detail">
				<table style="width: 95%; margin: auto;">
					<thead>
					  <tr>
						<td class="vert">序号</td>
						<td class="vert">合同号</td>
						<td class="vert">生产号</td>
						<td class="vert">区域</td>
						<td class="vert">车型</td>
						<td class="vert">新旧</td>
						<td class="vert">销售状态</td>
						<td class="vert">派工日期</td>
						<td class="vert">出车日期</td>
						<td class="vert">离出车</td>
						<td class="vert">工序</td>
						<td class="vert">预设工时费</td>
						<td class="vert">登记
							<!--非装轴轴组带全选 -->
							<%--<c:if test="${param.teamId ne 15}"> --%>
								<%--<input type="checkbox" id="all" name="all">--%>
							<%--</c:if>--%>
						</td>
						<%--<td class="vert">登记工时费</td>--%>
						<%--<td class="vert">备注信息</td>--%>
						</tr>
					</thead>
					<c:if test="${!empty requestScope.contracts}">
						<c:forEach items="${requestScope.contracts}" var="contract" varStatus="status">
							<tbody>
							 <tr>
								<td align="center">${status.index+1}</td>
								<td align="center"><a href="#" onclick="showModel(${contract.listId})">${contract.contractNo}</a></td>
								<td align="center">
                  <c:choose>
                    <c:when test="${empty contract.prodNo}"><span style="color:red">无数据</span></c:when>
                    <c:otherwise>${contract.prodNo}</c:otherwise>
                  </c:choose>
                </td>
								<td align="center">${contract.areaName}</td>
								<td align="center">${contract.typeName}</td>
								<td align="center">
									<c:if test="${contract.trans eq 0}">全新车</c:if>
									<c:if test="${contract.trans eq 1}">置换车</c:if>
								</td>
								<td align="center">
                  <c:if test="${contract.salesStatus eq 0}">已定</c:if>
                  <c:if test="${contract.salesStatus eq 1}">样车</c:if>
                </td>
								<td id="pushDate${status.index+1}" align="center">
									<fmt:formatDate value="${contract.pushDate}" pattern="yyyy-MM-dd"/></td>
								<td align="center"><fmt:formatDate value="${contract.ccrq}" pattern="yyyy-MM-dd"/></td>
								<td align="center">
                  <c:choose>
                    <c:when test="${empty contract.ccrq}"><span style="color:red">无数据</span></c:when>
                    <c:otherwise>${contract.toKuoutDays}天</c:otherwise>
                  </c:choose>
                </td>
								
								<td align="center">${contract.processName}</td>
								<td align="center"><fmt:formatNumber value="${contract.unitPay}" pattern="#"/></td>
								<td align="center">
									<%--<input type="checkbox" id="record${status.index+1}" name="record" index="${status.index+1}" contract="${contract.contractNo}"
										value="${contract.contractId}^${contract.payId}^${contract.teamId}^${contract.processId}^${contract.typeId}"
										money='<fmt:formatNumber value="${contract.unitPay}" pattern="#"/>'>--%>
									<input type="hidden" id="dataList${status.index+1}" name="dataList">
									<input type="hidden" id="trans${status.index+1}" name="trans" value="${contract.trans}">
									<input type="hidden" id="zhouDetails${status.index+1}" name="zhouDetails">

									<input type="button" id="record${status.index+1}" name="record2" index="${status.index+1}" processId="${contract.processId}"
												 contract="${contract.contractNo}"
												 svalue="${contract.contractId}^${contract.payId}^${contract.teamId}^${contract.processId}^${contract.typeId}"
												 money='<fmt:formatNumber value="${contract.unitPay}" pattern="##.##"/>' value="登记">
								</td>
								<%--<td align="center">
									<input style="width:60px;text-align:center;" readonly="readonly" type="text" id="money${status.index+1}" name="moneyList" />
								</td>
								<td align="center">
									<textarea style="width:300px;height:25px" rows="1" cols="40" id="remark${status.index+1}" name="remark" readonly="readonly"></textarea>
								</td>--%>
							 </tr>
							</tbody>
						</c:forEach>
					</c:if>
					<c:if test="${empty requestScope.contracts}">
						<tr>
							<td colspan="20">查无资料！</td>
						</tr>
					</c:if>
				</table>
				<div id="zhou" style="width:100%;height:100%;position:fixed;top:0;left:0;display:none"></div>
			<input type="hidden" id="paramTeamName" name="paramTeamName" value="${param.paramTeamName}">
			<input type="hidden" id="taskInfo">
		</div>
	</div>
	</form>
</body>
</html>