<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- 合同配置信息 -->

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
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
  border-radius: 5px;
  /*-webkit-appearance:none;*/
  /*-moz-appearance:none;*/
  /*appearance:none; !*去掉下拉箭头*!*/
}
</style>
<script type="text/javascript">
  $(function() {
	  
	/*  jeDate("#planBeginDate",{format: "YYYY-MM-DD"});
    jeDate("#planEndDate",{format: "YYYY-MM-DD"});
	  jeDate("#pushBeginDate",{format: "YYYY-MM-DD"});
	  jeDate("#pushEndDate",{format: "YYYY-MM-DD"});
	  jeDate("#kuinBeginDate",{format: "YYYY-MM-DD"});
	  jeDate("#kuinEndDate",{format: "YYYY-MM-DD"});	*/
	  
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


    	// 配件选项不能为空
			if ($("#pzName").val() == '') {
			  alert ("请选择【挂车配件】！");
			  return
			}

			$("#pzText").val("【"+($("#pzName").find("option:selected").text())+"】");
      commit("pzxx", "getPzxx");
    });
    
    //查看进度明细
    $("a.findJd").click(function() {
    	var top = (screen.availHeight-600)/2;
    	var left = (screen.availWidth-1400)/2;
    	var contractId = $(this).attr("val");
    	window.open("${pageContext.request.contextPath}/task/getProgress?contractId="+contractId, "生产进度查询明细",
    			"height=600,width=1400,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=no, resizable=no,location=no, status=no");
    });
  });

</script>
</head>
<body>
  <form id="pzxx">
  <div class="main">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">合同管理 > 挂车配件统计</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="margin-top: 3px;">
					<c:import url="../main/left.jsp"/>
          <div>
            <table style="margin: 0 auto;">
              <thead>
	              <tr>
	                <td style="border: 1px">合同号：
                    <input type="text" class="text" maxlength="12" id="contractNo" name="contractNo" value="${param.contractNo}">
                  </td>
	                <td style="border: 1px">生产状态：
	                  <select id="status" name="status" class="text">
	                    <option value="">请选择</option>
	                    <option <c:if test='${param.status eq 1}'>selected</c:if> value="1">审核通过</option>
	                    <option <c:if test='${param.status eq 2}'>selected</c:if> value="2">计划完成</option>
	                    <option <c:if test='${param.status eq 3}'>selected</c:if> value="3">派工完成</option>
	                  </select>
	                </td>
	                <td style="border: 1px">入库状态：
	                  <select id="kuin" name="kuin" class="text">
	                  	<option <c:if test='${param.kuin eq -1}'>selected</c:if> value="-1">请选择</option>
	                    <option <c:if test='${param.kuin eq 0}'>selected</c:if> value="0">未入库</option>
	                    <option <c:if test='${param.kuin eq 1}'>selected</c:if> value="1">已入库</option>
	                  </select>
	                </td>	                
	                <td style="border: 1px">挂车配件：
                    <select id="pzName" name="pzName">
                      <option value="">请选择</option>
											<c:forEach items="${requestScope.fields}" var="field">
                    	  <option value="${field.bz}" <c:if test="${field.bz eq param.pzName}">selected</c:if>>${field.fname}</option>
											</c:forEach>
                      <%--<option value="cz">车桥</option>--%>
                      <%--<option value="ltxh">轮胎</option>--%>
                      <%--<option value="gq">钢圈</option>--%>
                      <%--<option value="abs">ABS</option>--%>
                    </select>
                  </td>
									<td style="border: 1px;float: right">
										<input type="button" id="query" name="query" value="查询">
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
                  <td style="border: 1px;float: right">
                    <input type="button" id="query" name="query" value="查询">
                  </td>
                </tr>--%>
              </thead>
            </table>
          </div>
          <div class="detail">
	          <table style="width: 90%;margin:auto;">
	            <thead>
	             <tr>
	             	<td class="vert" width="5%">序号</td>
	              <td class="vert" width="6%">合同号</td>
	              <td class="vert" width="5%">生产号</td>
								<td class="vert" width="8%">销售区域</td>
	              <td class="vert" width="12%">车型</td>
								<td class="vert" width="5%">新旧</td>

	              <td class="vert" width="6%">预提日期</td>
	              <td class="vert" width="20%">配件${param.pzText}</td>
	              <td class="vert" width="9%">配件数量</td>
								 <td class="vert" width="10%">进度</td>
								 <td class="vert" width="8%">生产状态</td>
								 <td class="vert" width="6%">入库状态</td>
	             </tr> 
	            </thead>
	            <c:if test="${!empty requestScope.contracts}">
	              <c:forEach items="${requestScope.contracts}" var="contract" varStatus="status">
	                <c:set var="planDays" value='${contract.planDays}'/>
	                <tbody <c:if test="${planDays > 5}">style='color: red'</c:if>>
	                 <tr>
	                  <td align="center">${status.index+1}</td>
	                  <td align="center"><a href="#" onclick="showModel(${contract.listId})">${contract.contractNo}</a></td>
	                  <td align="center">
	                   <c:choose>
	                     <c:when test="${!empty contract.prodNo}">${contract.prodNo}</c:when>
	                     <c:otherwise><span style="color:red">无数据</span></c:otherwise>
	                   </c:choose>
	                  </td>
										<td align="center">${contract.areaName}</td>
	                  <td>${contract.typeName}</td>
										 <td align="center">
											 <c:if test="${contract.trans eq 0}">新车</c:if>
											 <c:if test="${contract.trans eq 1}">置换</c:if>
										 </td>

										 <td align="center" style="color: red">${contract.yyDate}</td>
	                  <td>
                        ${contract.pzName}<c:if test="${empty contract.pzName}"><span style="color: red">无数据[请查合同]</span></c:if>
                    </td>
	                  <td align="center">
											<c:choose>
												<c:when test="${param.pzName eq 'gq'}">${contract.gqsl}</c:when>
												<c:when test="${param.pzName eq 'ltxh'}">${contract.ltsl}</c:when>
											</c:choose>
										</td>

										 <td align="center">
											 <c:choose>
												 <c:when test="${empty contract.degree}"><span style="color: red">无数据</span></c:when>
												 <c:otherwise>${contract.processName}(<a href="#" class="findJd" title="点击查看详情" val="${contract.id}">${contract.degree}%</a>)</c:otherwise>
											 </c:choose>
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
        </div>
			</div>
    </div>

		<input type="hidden" id="pzText" name="pzText">
  </form>
</body>
</html>