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
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.fileDownload.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js?v=240409'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<style type="text/css">
input:HOVER {
  cursor: pointer;
}
.even{background:#D5EBF9;}
 
.odd{background:#FFFFEE;}
 
.selected{background:#FF9900;}

table tbody tr:HOVER {
  background:#FFFFEE;
}
input[type=text], input[type=button], select {
	border:none;
	border:1px solid #95B8E7;
	height: 25px;
	border-radius: 5px
}

/* 表头 */
.vert:hover {
	cursor: pointer;
}

#kuin:invalid {
  color: red;
}


.blue-ellipse-hover {
	text-decoration: none;
	background: #007bff;
	color: #fff;
	padding: 6px 16px;
	border-radius: 50px;
	display: inline-block;
	transition: 0.3s;
}
.blue-ellipse-hover:hover {
	background: #0056b3; /* 鼠标放上去变深 */
}

.red-ellipse-hover {
	text-decoration: none;
	background: #ff5404;
	color: #fff;
	padding: 6px 16px;
	border-radius: 50px;
	display: inline-block;
	transition: 0.3s;
}

.red-ellipse-hover:hover {
	background: #b31a06; /* 鼠标放上去变深 */
}

</style>
<script type="text/javascript">
	window.name = "myWindowName";
  $(function() {

		if ($('#contractIdsStr').val() != '') {
				alert("请点击【下载信息帖】按钮下载！");
		}
	 /* jeDate("#planBeginDate",{format: "YYYY-MM-DD"});
    jeDate("#planEndDate",{format: "YYYY-MM-DD"});
	  jeDate("#pushBeginDate",{format: "YYYY-MM-DD"});
	  jeDate("#pushEndDate",{format: "YYYY-MM-DD"});*/
	  jeDate("#kuinBeginDate",{format: "YYYY-MM-DD"});
	  jeDate("#kuinEndDate",{format: "YYYY-MM-DD"});




    /* 对于任何可点击的div */
    // div.clickable:hover {
    //   cursor: pointer;
    // }



    $("tbody tr:odd").addClass("even");
    onFocus("contractNo");

    if ($('#kuin').val() == 1) {
      $('.gq').hide();
    }
    else {
      $('.gq').show();
		}


    <%--if ($('#kuin').val() == -1) {--%>
      <%--$('#kuin').val(${kuin});--%>
		<%--}--%>

    // 生成车辆信息数据
    if ($('#contractIdsStr').val() != '') {
        $.ajax({
            type: 'POST',
            url: '/oa/task/createXxt',
            contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            traditional: true, //传统的方式来序列化数据
            data: JSON.stringify({"contractIds" : $('#contractIdsStr').val()}),
            success: function (result) {
                if (result.status) {
                    alert('已生成《车辆信息贴》数据，请及时打印！');
                }
            }
        });
    }

    // 查询
    $("#query").click(function() {
      $('form').attr("onsubmit", "");
    	/*if (($("#pushBeginDate").val() != "")
    			&& ($("#pushEndDate").val() != "")
    			&& ($("#pushBeginDate").val() > $("#pushEndDate").val())) {
    		alert("【派工起始日期】不能大于【派工结束日期】！");
    		$("#pushEndDate").css("color", "red");
    		return;
    	}*/
    	if ($('#kuin').val() == 1 && $('#contractNo').val().length < 4 && $.trim($('#kuinBeginDate').val()) == '') {
    	  alert('合同号不能低于4位数 或 入库日期不能为空！');
        onFocus("contractNo");
    	  return;
			}
      commit("pushList", "pushList");
    });

    // 排序列显示蓝色
    $('#bt td').each(function () {
      $(this).attr('title', "点击排序");
      if ($(this).attr('val') == $('#orderBy').val()) {
        $(this).css('color', 'blue');
			}
			// console.log($(this).attr('val'));
    });


    // 点击表头排序
		$('.vert').click(function () {
		  var myVal = $(this).attr('val');
		  $('#orderBy').val(myVal != undefined ? myVal : '');
		  $('#query').click();
    });

    //查看进度明细
    $("a.findJd").click(function() {
    	var top = (screen.availHeight-600)/2;
    	var left = (screen.availWidth-1400)/2;
    	var contractId = $(this).attr("val");
    	window.open("getProgress?contractId="+contractId, "生产进度查询明细",
    			"height=600,width=1400,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=no, resizable=no,location=no, status=no");
    });

    $('#download').click(function () {
        var url = '/oa/task/downloadXxt';
        // $.fileDownload(url);
        $.fileDownload(url, {
            httpMethod : "POST",
            data : $('form').serialize(), //JSON.stringify({"contractIds" : $('#contractIds').val()}), // $('#pushList').serialize()
						prepareCallback : function (url) {
							// $('#download').val('正在导出');
        		},
            successCallback:function(url){ alert(111);
                $('#download').val('导出');
            },
						failCallback : function (html, url) {
								alert('导出失败');
            }
        });
      });
  });

	/*// 通过合同生成派工单
	showDispatch = function(listId) {
		console.log('打开合同和派工单。。。。');
		showModelBy(listId);
		var top = (document.documentElement.clientHeight-780)/2;
		var left = (document.documentElement.clientWidth-850);
		// 弹窗选择明细
		window.open("/oa/contract/getDispatchZhp?conListId="+listId, "派工单",
						"height=900,width=850,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=yes,resizable=yes,location=no, status=no");

	};

	// 打开合同模板
	showModelBy = function(listId) {
		if (listId == 0) {
			alert("系统中没有合同明细数据！");
			return;
		}
		var top = (document.documentElement.clientHeight-780)/2;
		var left = 0;//(document.documentElement.clientWidth-1200)/2;
		// 弹窗选择明细
		window.open("/oa/contract/htModel?conListId="+listId, "合同明细",
						"height=780,width=900,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=yes,resizable=yes,location=no, status=no");
	};*/

	// 暂时过度用
	function eSign(conList) {
		$.ajax({
			type: 'POST',
			url: 'eSign',
			contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
			traditional: true, //传统的方式来序列化数据
			data: JSON.stringify({"conListId" : conList, "signType": 1}),
			// dataType: "json",
			success: function (result) {
				console.log("签署返回："+JSON.stringify(result));
				if (result.code == 0) {
					alert('发起签署成功！');
				}
				else {
					alert(result.data);
				}
			}
		});
	}
	// 过度结束
</script>
</head>
<body>
  <form id="pushList" ons222ubmit="return false;">
  <div class="main">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">生产管理 > 生产进度列表</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="margin-top: 3px;">
					<c:import url="../main/left.jsp"/>
          <div>
            <table style="margin: 0 auto;">
              <thead>
	              <tr>
	                <td class="title" style="border: 1px">合同编号：
                    <%--<input type="text" class="text" maxlength="12" id="contractNo" name="contractNo" value='<c:out value="${param.contractNo}" default="${contractNo}"/>'>--%>
                    <input type="text" class="text" maxlength="12" id="contractNo" name="contractNo" value='<c:out value="${param.contractNo}" default="${contractNo}"/>'>
                  </td>
	                <td style="border: 1px">入库状态：
	                  <select id="kuin" name="kuin" class="text" required>
	                  	<%--<option <c:if test='${param.kuin eq -1}'>selected</c:if> value="-1">请选择</option>--%>
	                    <option <c:if test='${param.kuin eq 0}'>selected</c:if> value="0"><span class="red">未入库</span></option>
	                    <option <c:if test='${param.kuin eq 1}'>selected</c:if> value="1"><span style="color: green">已入库</span></option>
	                    <%--<option <c:if test='${param.kuin eq 2}'>selected</c:if> value="2">已出库</option>--%>
	                  </select>
	                </td>
	                <td style="border: 1px">生产状态：
	                  <select id="status" name="status" class="text">
	                    <option value="">请选择</option>
	                    <option <c:if test='${param.status eq 2}'>selected</c:if> value="2">计划完成</option>
	                    <option <c:if test='${param.status eq 3}'>selected</c:if> value="3">派工完成</option>
	                    <option <c:if test='${param.status eq 4}'>selected</c:if> value="4">生产完成</option>
	                  </select>
	                </td>
									<td style="border: 1px;text-align: center"><input type="button" id="query" name="query" value="查询"></td>


                  <%--李艳386 公维萍483--%>
                  <%--<c:if test="${not empty contractIdsStr and (gate.sorce eq 0 or gate.ord eq 386 or gate.ord eq 483)}">
	                  <td style="border: 1px"><input type="button" id="download" value="下载信息帖"></td>
                  </c:if>--%>
                </tr>

								<tr>
									<td style="border: 1px">销售区域：
										<input type="text" class="text" name="areaName" value="${param.areaName}">
									</td>
									<td style="border: 1px">车辆新旧：
										<select id="trans" name="trans" class="text">
											<%--<option value="">全部</option>--%>
											<option <c:if test='${param.kuin eq -1}'>selected</c:if> value="-1">全部</option>
											<option <c:if test='${param.trans eq 0}'>selected</c:if> value="0"><span class="red">新车</span></option>
											<option <c:if test='${param.trans eq 1}'>selected</c:if> value="1"><span style="color: green">置换</span></option>
											<%--<option <c:if test='${param.kuin eq 2}'>selected</c:if> value="2">已出库</option>--%>
										</select>
									</td>
									<td style="border: 1px">车辆型号：
										<input type="text" class="" id="typeName" name="typeName" value='<c:out value="${param.typeName}" default="${typeName}"/>'>
									</td>
									<%--<td style="border: 1px">大梁规格：--%>
										<%--<input type="text" class="" id="typeName" name="typeName" value='<c:out value="${param.typeName}" default="${typeName}"/>'>--%>
									<%--</td>--%>

									<td style="border: 1px">入库日期：
										<input class="text" type="text" id="kuinBeginDate" name="kuinBeginDate" style="width:70px;"
													 value="${param.kuinBeginDate}" readonly="readonly">~
										<input type="text" class="text" id="kuinEndDate" name="kuinEndDate" style="width:70px;" value="${param.kuinEndDate}" readonly="readonly">
									</td>
								</tr>

                <%--<tr>
                  <td style="border: 1px">计划日期：
                    <input class="text" type="text" id="planBeginDate" name="planBeginDate" style="width:70px;"
                      value="${param.planBeginDate}" readonly="readonly">~
                    <input type="text" class="text" id="planEndDate" name="planEndDate" value="${param.planEndDate}" style="width:70px;"
                     readonly="readonly">
                   </td>
                  <td style="border: 1px">派工日期：
                  <input class="text" type="text" id="pushBeginDate" name="pushBeginDate" style="width:70px;"
                    value="${param.pushBeginDate}" readonly="readonly">~
                    <input type="text" class="text" id="pushEndDate" name="pushEndDate" style="width:70px;" value="${param.pushEndDate}" readonly="readonly">
                  </td>
                   <td style="border: 1px">入库日期：
                  <input class="text" type="text" id="kuinBeginDate" name="kuinBeginDate" style="width:70px;"
                    value="${param.kuinBeginDate}" readonly="readonly">~
                    <input type="text" class="text" id="kuinEndDate" name="kuinEndDate" style="width:70px;" value="${param.kuinEndDate}" readonly="readonly">
                  </td>
                </tr>--%>
              </thead>
            </table>
          </div>
          <div class="detail">
	          <table style="width: 99%;margin:auto;">
	            <thead>
	             <tr id="bt">
	              <td class="vert" width="3%">序号</td>
	              <td class="vert" width="4%" val="s.sort1">区域</td>
	              <td class="vert gq" width="4%" val="jlgq">距出车</td>
	              <td class="vert" width="5%" val="contract_no">合同号</td>
	              <td class="vert" width="4%" val="c.prod_no">生产号</td>
	              <td class="vert" width="5%" val="c.upper_weight">上装/公斤</td>
	              <td class="vert" width="4%" val="c.trans">新旧</td>
	              <td class="vert" width="10%" val="t.name">车型</td>
	              <td class="vert" width="8%" val="ggxx">规格型号</td>
	              <td class="vert" width="10%" val="l.syb, l.xyb, l.lb">纵梁信息</td>
	              <td class="vert" width="6%" val="c.degree">版本/进度</td>
	              <td class="vert" width="6%" val="c.status">生产状态</td>
	              <td class="vert" width="5%" val="c.kuin">入库状态</td>
	              <td class="vert" width="5%" val="c.plan_date">计划日期</td>
	              <td class="vert" width="5%" val="c.push_date">派工日期</td>
	              <td class="vert" width="5%" val="c.kuin_date">入库日期</td>
							  <td class="vert" width="7%" val="c.zpplan_date">装配计划</td>
	             </tr>
	            </thead>
	            <c:if test="${!empty requestScope.contracts}">
	              <c:forEach items="${requestScope.contracts}" var="contract" varStatus="status">
	                <c:set var="planDays" value='${contract.planDays}'/>
	                <tbody <c:if test="${planDays > 5}">style='color: red'</c:if>>
	                 <tr>
						<td align="center">${status.index+1}</td>
						<td align="center">${contract.areaName}</td>
					 <td align="center" class="gq">
						 <c:choose>
							 <c:when test="${contract.jlgq gt 5}">${contract.jlgq}天</c:when>
							 <c:otherwise><span class="red">${contract.jlgq}天</span></c:otherwise>
						 </c:choose>
					 </td>
						<td align="center">
							<a href="#" onclick="showModel(${contract.listId})">${contract.contractNo}</a>
						</td>
						<td align="center">
						 <c:choose>
							 <c:when test="${!empty contract.prodNo}"><a href="#" onclick="showDispatch(${contract.batchId})">${contract.prodNo}</a></c:when>
							 <c:otherwise><span style="color:red">无数据</span></c:otherwise>
						 </c:choose>
						</td>

						 <td align="center">
							 <c:choose>
								 <%--<c:when test="${!empty contract.weight}">3450</c:when>--%>
								 <c:when test="${not empty contract.upperWeight}">${contract.upperWeight}</c:when>
								 <%--高层、张龙、公维萍483、石钰656--%>
								 <c:when test="${(gate.sorce eq 0) or (gate.ord eq 105) or (gate.ord eq 483)  or (gate.ord eq 656)}">
									 <a href="#" name="addWeight" contNo="${contract.contractNo}" contractId="${contract.id}" class="blue-ellipse-hover">重量</a>
								 </c:when>
								 <c:otherwise><span class="blue">无数据</span></c:otherwise>
							 </c:choose>
						 </td>
						<td align="center">
							<c:set var="cs" value=""/>
							<c:if test="${contract.trans eq 0 and empty contract.vin}">
								<c:set var="cs" value="color: #b31a06"/>
							</c:if>
							<c:choose>
								<c:when test="${contract.trans eq 0}"><span style="${cs}" title="红色缺Vin">新</span></c:when>
								<c:when test="${contract.trans eq 1}">旧</c:when>
							</c:choose>
						</td>
	<%--											<td align="center" onclick="eSign(${contract.listId})">${contract.typeName}</td>--%>
						<td align="left">${contract.typeName}</td>
						<td align="left">${contract.ggxx}</td>
					 <td align="left">${contract.dlxx}</td>
						<td align="center">
							V${contract.version}：<a href="#" class="findJd" title="点击查看详情" val="${contract.id}">${contract.degree}%</a>
						</td>
						<td align="center">
							<c:choose>
								<c:when test="${contract.status eq 0}">审核未通过</c:when>
								<c:when test="${contract.status eq 1}">审核通过</c:when>
								<c:when test="${contract.status eq 2}">计划完成</c:when>
								<c:when test="${contract.status eq 3}">派工完成</c:when>
								<c:when test="${contract.status eq 4}">生产完成</c:when>
							</c:choose>
						</td>
						<td align="center">
							<c:if test="${contract.kuin eq 0}">未入库</c:if>
							<c:if test="${contract.kuin eq 1}">已入库</c:if>
							<c:if test="${contract.kuin eq 2}">已出库</c:if>
						</td>
						<%--<td align="center"><fmt:formatDate value="${contract.planDate}" pattern="yyyy-MM-dd"/></td>--%>
						<%--<td align="center">${contract.planName}</td>--%>
						<td align="center"><fmt:formatDate value="${contract.planDate}" pattern="yyyy-MM-dd HH:mm"/></td>
						<td align="center"><fmt:formatDate value="${contract.pushDate}" pattern="yyyy-MM-dd HH:mm"/></td>
						<td align="center"><fmt:formatDate value="${contract.kuinDate}" pattern="yyyy-MM-dd"/></td>
					  <td align="center">
							<c:choose>
								<c:when test="${not empty contract.zpplanDate}">
									<fmt:formatDate value="${contract.zpplanDate}" pattern="yyyy-MM-dd HH:mm"/>
								</c:when>
								<c:otherwise>
							</c:otherwise>
							</c:choose>
						</td>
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
	          <div style="margin-top: 40px;">&nbsp;</div>

	          <!-- 标识只查询，不计算时间差 -->
	          <input type="hidden" id="flag" name="flag" value="1">
            <input type="hidden" id="contractIdsStr" name="contractIdsStr" value="${contractIdsStr}">
            <input type="hidden" id="orderBy" name="orderBy" value="${param.orderBy}">
        </div>
        </div>
    </div>



      <!-- 弹窗遮罩层 -->
      <div class="modal-overlay" id="modalOverlay"></div>

      <!-- 车架号弹窗 -->
      <div class="vin-modal" id="vinModal">
          <div class="modal-title"><span id="contNo"></span>上装重量录入</div>
          <input type="number" class="vin-input" id="upperWeight" placeholder="上装重量/公斤" min="1"
								 step="1"
								 oninput="this.value=this.value.replace(/[^0-9]/g,''); if(this.value<1) this.value=''"
								 onkeydown="if(event.key==='.'||event.key==='e'||event.key==='E') event.preventDefault()">
          <div class="btn-group">
            <%--<input type="button" class="add-vin-btn  modal-btn close-btn" id="closeBtn" value="取消">--%>
              <button name="cloBtn" class="modal-btn close-btn" id="closeBtn">取消</button>
              <%--<input type="button" name="subBtn" class="modal-btn submit-btn" id="submitBtn" value="提交">提交</input>--%>
              <button name="subBtn" class="modal-btn submit-btn" id="submitBtn">提交</button>
          </div>
      </div>

		<input type="hidden" id="contractId">

      <style>
          /* 添加车架号按钮样式 */
          .add-vin-btn {
              padding: 10px 20px;
              font-size: 16px;
              background-color: #409eff;
              color: white;
              border: none;
              border-radius: 4px;
              cursor: pointer;
              transition: background-color 0.3s;
          }

          .add-vin-btn:hover {
              background-color: #66b1ff;
          }

          /* 弹窗遮罩层 */
          .modal-overlay {
              position: fixed;
              top: 0;
              left: 0;
              width: 100%;
              height: 100%;
              background-color: rgba(0, 0, 0, 0.5);
              /* 初始隐藏 */
              display: none;
              /* 遮罩层层级 */
              z-index: 999;
          }

          /* 弹窗容器 - 核心居中样式 */
          .vin-modal {
              position: fixed;
              /* 水平垂直居中核心 */
              top: 50%;
              left: 50%;
              transform: translate(-50%, -50%);
              width: 400px;
              background-color: white;
              border-radius: 8px;
              padding: 20px;
              /* 初始隐藏 */
              display: none;
              /* 弹窗层级高于遮罩 */
              z-index: 1000;
              box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
          }

          /* 弹窗标题 */
          .modal-title {
              font-size: 18px;
              font-weight: 600;
              margin-bottom: 15px;
              color: #333;
          }

          /* 车架号输入框 */
          .vin-input {
              width: 100%;
              height: 40px;
              padding: 0 10px;
              border: 1px solid #dcdfe6;
              border-radius: 4px;
              font-size: 14px;
              margin-bottom: 20px;
              outline: none;
              transition: border-color 0.3s;
          }

          /* 输入框聚焦样式 */
          .vin-input:focus {
              border-color: #409eff;
          }

          /* 按钮组 */
          .btn-group {
              display: flex;
              justify-content: flex-end;
              gap: 10px;
          }

          /* 通用按钮样式 */
          .modal-btn {
              padding: 8px 16px;
              border-radius: 4px;
              font-size: 14px;
              cursor: pointer;
              transition: all 0.3s;
              border: 1px solid transparent;
          }

          /* 提交按钮 */
          .submit-btn {
              background-color: #409eff;
              color: white;
              border-color: #409eff;
          }

          .submit-btn:hover {
              background-color: #66b1ff;
          }

          /* 关闭按钮 */
          .close-btn {
              background-color: #f5f7fa;
              color: #666;
              border-color: #dcdfe6;
          }

          .close-btn:hover {
              background-color: #e5e9f2;
          }
      </style>
      <script>

        $('[name=addWeight]').click(function () {
          // 显示遮罩和弹窗
          modalOverlay.style.display = 'block';
          vinModal.style.display = 'block';
          // 填充标题合同号
          $('#contNo').html($(this).attr('contNo'));

          // 清空输入框并聚焦
          $('#upperWeight').val('');
          $('#upperWeight').focus();
          $('#contractId').val($(this).attr('contractId'));
        });


        $('#closeBtn').click(function () {
          // 隐藏遮罩和弹窗
          modalOverlay.style.display = 'none';
          vinModal.style.display = 'none';
          $('form').attr("onsubmit", 'return false');
        });

        $('#submitBtn').click(function () {
          $('#closeBtn').click();
          $('form').attr("onsubmit", "return false");
          $.ajax({
            type: 'POST',
            url: 'createUpperWeight',
            contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            traditional:true, //传统的方式来序列化数据
            data: JSON.stringify({"id":$('#contractId').val(), "upperWeight":$.trim($('#upperWeight').val())}),
            success: function(br) {
              console.log(br);
              console.log(br.status);

              if (br.status) {
                // 验证通过，执行后续逻辑（示例：提示+关闭弹窗）
                $('#query').click();
                alert('上装重量添加成功！');
                // $("#addVinBtn").hide();
                // // 这里可以添加实际的提交逻辑，比如AJAX请求后端接口
                // location.reload(true);
              }
              else {
                alert(br.msg);
              }
            }
          });
        });

          // 获取DOM元素
        const addVinBtn = document.getElementById('addVinBtn');
        const modalOverlay = document.getElementById('modalOverlay');
        const vinModal = document.getElementById('vinModal');
          // var closeBtn = document.getElementById('closeBtn');
          //var submitBtn = document.getElementById('submitBtn');
          // var vinInput = document.getElementById('ggxh');

          // 打开弹窗函数
          // function openModal() {
          //     // 显示遮罩和弹窗
          //     modalOverlay.style.display = 'block';
          //     vinModal.style.display = 'block';
          //     // 清空输入框并聚焦
          //     vinInput.value = '';
          //     vinInput.focus();
          // }

          // 关闭弹窗函数
          // function closeModal() {
          //     // 隐藏遮罩和弹窗
          //     modalOverlay.style.display = 'none';
          //     vinModal.style.display = 'none';
          // }


          // 绑定事件
          // 点击添加按钮打开弹窗
          addVinBtn.addEventListener('click', openModal);
          // 点击关闭按钮关闭弹窗
          closeBtn.addEventListener('click', closeModal);
          // 点击遮罩层关闭弹窗
          modalOverlay.addEventListener('click', closeModal);
          // 防止点击弹窗内部触发遮罩层关闭
          vinModal.addEventListener('click', (e) => e.stopPropagation());
          // 点击提交按钮提交车架号
          submitBtn.addEventListener('click', submitVin);
          // 按ESC键关闭弹窗
          document.addEventListener('keydown', (e) => {
              if (e.key === 'Escape') {
              closeModal();
          }
          });


      </script>
  </form>
</body>
</html>