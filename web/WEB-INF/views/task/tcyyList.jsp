<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%--提车预约列表 231221--%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.fileDownload.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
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
  .vert:hover {cursor: pointer}
</style>
<script type="text/javascript">
	window.name = "myWindowName";
  $(function() {

	  jeDate("#yyDateB",{format: "YYYY-MM-DD"});
    jeDate("#yyDateE",{format: "YYYY-MM-DD"});
	  jeDate("#pgDateB",{format: "YYYY-MM-DD"});
	  jeDate("#pgDateE",{format: "YYYY-MM-DD"});
	  // jeDate("#kuinEndDate",{format: "YYYY-MM-DD"});
	  
	  $("tbody tr:odd").addClass("even");
    onFocus("contractNo");

    // 查询
    $("#query").click(function() {
    	if (($("#pushBeginDate").val() != "")
    			&& ($("#pushEndDate").val() != "")
    			&& ($("#pushBeginDate").val() > $("#pushEndDate").val())) {
    		alert("【派工起始日期】不能大于【派工结束日期】！");
    		$("#pushEndDate").css("color", "red");
    		return;
    	}

      commit("tcyyList", "queryTcyy");
    });

    // 若已出库则清空仓库名称
    $('#inku').change(function () {
      if ($(this).val() == 2) {
        $('#ckName').val('');
      }
    });

    $('#download').click(function () {
        var url = '/oa/task/downloadXxt';
        // $.fileDownload(url);
        $.fileDownload(url, {
            httpMethod : "POST",
            data : $('form').serialize(), //JSON.stringify({"tcyyIds" : $('#tcyyIds').val()}), // $('#pushList').serialize()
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

    // 点击标题排序
		$('.vert').click(function () {
			$('#orderBy').val($(this).attr('order'));
      $("#query").click();
    });
    $('.vert').each(function () {
      if ($(this).attr('order') == $('#orderBy').val()) {
        $(this).css('color', 'blue');
      }
    });

  });

	// 通过合同生成派工单
	showDispatch2 = function(listId, yyId) {
		console.log('打开合同和派工单。。。。');
		showModelBy3(listId, yyId);
		var top = (document.documentElement.clientHeight-780)/2;
		var left = (document.documentElement.clientWidth-850);
		// 弹窗选择明细
		window.open("/oa/task/getDispatchZhp?conListId="+listId+"&yyId="+yyId, "派工单",
						"height=900,width=850,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=yes,resizable=yes,location=no, status=no");

	};

	// 查询装配派工单（查询、变更、审核）
	showDispatchInfo = function (listId, yyId) {
		console.log('打开合同和派工单。。。。');
		// 客服可见合同
		if ("${gate.sorce eq 41}" || "${gate.sorce eq 0}") {
			showModelBy3(listId, yyId);
		}
		var top = (document.documentElement.clientHeight-780)/2;
		var left = (document.documentElement.clientWidth-850);
		// 弹窗选择明细
		window.open("/oa/task/queryZppgdForSU?&yyId="+yyId, "派工单",
						"height=900,width=850,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=yes,resizable=yes,location=no, status=no");
	};

	// 打开合同模板
	showModelBy3 = function(listId) {
		if (listId == 0) {
			alert("系统中没有合同明细数据！");
			return;
		}
		var top = (document.documentElement.clientHeight-780)/2;
		var left = 0;//(document.documentElement.clientWidth-1200)/2;
		// 弹窗选择明细
		window.open("/oa/contract/htModel?conListId="+listId, "合同明细",
						"height=780,width=900,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=yes,resizable=yes,location=no, status=no");
	};
</script>
</head>
<body>
  <form id="tcyyList">
  <div class="main">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">客服管理 > 提车预约列表</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="margin-top: 3px;">
					<c:import url="../main/left.jsp"/>
          <div>
            <table style="margin: 0 auto;">
              <thead>
	              <tr>
									<td style="border: 1px">仓库名称：
										<input type="text" class="text" maxlength="12" id="ckName" name="ckName" value='<c:out value="${param.ckName}" default="首达"/>'>
									</td>
	                <td style="border: 1px">&nbsp;&nbsp;合同号：
                    <input type="text" class="text" maxlength="12" id="contractNo" name="contractNo" value='<c:out value="${param.contractNo}" default=""/>'>
                  </td>
	                <td style="border: 1px">预约状态：
	                  <select id="status" name="status" class="text">
	                    <option value="">请选择</option>
	                    <option <c:if test='${param.status eq 1}'>selected</c:if> value="1">预约待审</option>
	                    <option <c:if test='${param.status eq 2}'>selected</c:if> value="2">派工待审</option>
	                    <option <c:if test='${param.status eq 3}'>selected</c:if> value="3">派工完成</option>
	                  </select>
	                </td>
	                <td style="border: 1px">派工进度：
	                  <select id="pgStatus" name="pgStatus" class="text">
											<option value="">请选择</option>
	                  	<option <c:if test='${param.pgStatus eq 1}'>selected</c:if> value="1">派工待审</option>
	                    <option <c:if test='${param.pgStatus eq 2}'>selected</c:if> value="2">审核不过</option>
	                    <option <c:if test='${param.pgStatus eq 3}'>selected</c:if> value="3">审核通过</option>
	                    <option <c:if test='${param.pgStatus eq 4}'>selected</c:if> value="4">变更待审</option>
	                    <option <c:if test='${param.pgStatus eq 5}'>selected</c:if> value="5">审过更不</option>
	                  </select>
	                </td>
	                <td style="border: 1px"><input type="button" id="query" name="query" value="查询"></td>
                </tr>
                <tr>
									<td style="border: 1px">销售区域：
										<input type="text" class="text" maxlength="12" id="areaName" name="areaName" value='<c:out value="${param.areaName}" default=""/>'>
									</td>
                  <td style="border: 1px">预提日期：
                    <input class="text" type="text" id="yyDateB" name="yyDateB" style="width:70px;"
                      value="${param.yyDateB}" readonly="readonly">~
                    <input type="text" class="text" id="yyDateE" name="yyDateE" value="${param.yyDateE}" style="width:70px;"
                     readonly="readonly">
                   </td>
                  <td style="border: 1px">派工日期：
                  <input class="text" type="text" id="pgDateB" name="pgDateB" style="width:70px;"
                    value="${param.pgDateB}" readonly="readonly">~
                    <input type="text" class="text" id="pgDateE" name="pgDateE" style="width:70px;" value="${param.pgDateE}" readonly="readonly">
                  </td>
                   <td style="border: 1px">库存状态：
										 <select id="inku" name="inku" class="text">
											 <option <c:if test='${param.inku eq 1}'>selected</c:if> value="1">已入库</option>
											 <option <c:if test='${param.inku eq 2}'>selected</c:if> value="2">已出库</option>
										 </select>
									 </td>
                </tr>
              </thead>
            </table>
          </div>
          <div class="detail">
	          <table style="width: 96%;margin:auto;">
	            <thead>
	             <tr>
	              <td class="vert" width="4%">序号</td>
								 <c:if test="${param.inku eq 1}">
	              	<td class="vert" width="4%" order="ck_name">仓库</td>
								 </c:if>
	              <td class="vert" width="4%" order="areaName">区域</td>
	              <td class="vert" width="4%" order="t.status">状态</td>
	              <td class="vert" width="4%">操作</td>
	              <td class="vert" width="5%" order="c.contract_no">合同号</td>
	              <%--<td class="vert" width="8%" order="gcys">样式</td>--%>
	              <td class="vert" width="3%" order="c.trans">新旧</td>
	              <td class="vert" width="10%" order="ct.name">车型</td>
	              <td class="vert" width="5%" order="t.create_date">预约日期</td>
	              <td class="vert" width="5%" order="yy_date">预提日期</td>
	              <td class="vert" width="5%" order="z.pg_date">派工日期</td>
	              <%--<td class="vert" width="4%" order="g1.name">派工人</td>--%>
	              <td class="vert" width="5%" order="tc_type">提车方式</td>
	              <td class="vert" width="10%" order="companyName">客户</td>
	              <td class="vert" width="4%" order="salesUser">业务员</td>
	              <td class="vert" width="9%">预约备注</td>
	              <td class="vert" width="8%">加配项目</td>
	             </tr>
	            </thead>
	            <c:if test="${!empty requestScope.tcyyList}">
	              <c:forEach items="${requestScope.tcyyList}" var="tcyy" varStatus="status">
	                <tbody>
	                 <tr>
											<td align="center">${status.index+1}</td>
											 <c:if test="${param.inku eq 1}">
												 <td align="center">
													 <c:choose>
														 <c:when test="${tcyy.ckName eq '首达仓库'}"><span style="color: #bb59b6;">${tcyy.ckName}</span></c:when>
														 <c:otherwise>${tcyy.ckName}</c:otherwise>
													 </c:choose>
												 </td>
											 </c:if>

											<td align="center">${tcyy.areaName}</td>
										 	<td align="center">
												<c:choose>
													<c:when test="${tcyy.status eq 1}"><span style="color:red">预约待审</span></c:when>
													<c:when test="${tcyy.status eq 2}"><span style="color:blue">派工待审</span></c:when>
													<c:when test="${tcyy.status eq 3}"><span style="color:green">派工完成</span></c:when>
													<c:when test="${tcyy.status eq 4}"><span style="color:chocolate">结算完成</span></c:when>
												</c:choose>
											</td>
										 <td align="center" style="cursor:pointer">
											 <c:choose>
												 <c:when test="${tcyy.zpstatus eq 0 and not empty role.yytcC}"><span onclick="showDispatch2(${tcyy.conListId}, ${tcyy.id})">新增派工</span></c:when>
												 <c:when test="${tcyy.zpstatus eq 1}"><span style="color: blue" onclick="showDispatchInfo(${tcyy.conListId}, ${tcyy.id})">派工待审</span></c:when>
												 <c:when test="${tcyy.zpstatus eq 2}"><span style="color: red" onclick="showDispatchInfo(${tcyy.conListId}, ${tcyy.id})">审核不过</span></c:when>
												 <c:when test="${tcyy.zpstatus eq 3}"><span style="color: darkgreen" onclick="showDispatchInfo(${tcyy.conListId}, ${tcyy.id})">审核通过</span></c:when>
												 <c:when test="${tcyy.zpstatus eq 4}"><span style="color: blue" onclick="showDispatchInfo(${tcyy.conListId}, ${tcyy.id})">变更待审</span></c:when>
												 <c:when test="${tcyy.zpstatus eq 5}"><span style="color: blue" onclick="showDispatchInfo(${tcyy.conListId}, ${tcyy.id})">变更不过</span></c:when>
											 </c:choose>
										 </td>
										 <td align="center">${tcyy.contractNo}</td>
										 <%--<td align="left">${tcyy.gcys}</td>--%>

										 <td align="center">
											 <c:choose>
												 <c:when test="${tcyy.trans eq 0}">新</c:when>
												 <c:when test="${tcyy.trans eq 1}">旧</c:when>
											 </c:choose>
										 </td>

										 <td align="left">${tcyy.typeName}</td>
										 <td align="center"><fmt:formatDate value="${tcyy.createDate}" pattern="yyyy-MM-dd"/></td>
										 <td align="center"><fmt:formatDate value="${tcyy.yyDate}" pattern="yyyy-MM-dd"/></td>
										 <td align="center"><fmt:formatDate value="${tcyy.pgDate}" pattern="yyyy-MM-dd"/></td>
										 <%--<td align="center"><fmt:formatDate value="${tcyy.pgDate}" pattern="yyyy-MM-dd HH:mm"/></td>--%>
										 <%--<td align="center">${tcyy.createUser}</td>--%>
<%--										 <td align="center"><a onclick="showDispatch(${tcyy.conListId}, ${tcyy.id})">${tcyy.contractNo}</a></td>--%>
										 <%--<td align="center">${tcyy.contractNo}</td>--%>

											<td align="center">${tcyy.tcType}</td>
											<%--<td align="">${fn:substring(tcyy.companyName, 0, 8)}</td>--%>
											<td align="">${tcyy.companyName}</td>
											<td align="center">${tcyy.salesUser}</td>
											<td align="left">${tcyy.remark}</td>
											<td align="left" style="color: red">${tcyy.wxRemark}</td>
	                 </tr>
	                </tbody>
	              </c:forEach>
	            </c:if>
	            <c:if test="${empty requestScope.tcyyList}">
	              <tr>
	                <td colspan="20">查无资料！</td>
	              </tr>
	            </c:if>
	          </table>
	          <div style="margin-top: 40px;">&nbsp;</div>

        </div>
			</div>
    </div>

		<input type="hidden" id="orderBy" name="orderBy" value="${param.orderBy}">
  </form>
</body>
</html>