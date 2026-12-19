<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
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
<style type="text/css">
table {
	margin: 20px; /* 外边距50px */
	border-collapse: collapse; /* 合并为单一的边框线 */
}

table tr {
	height: 35px;
}

table tr td {
	/* 		border: 1px solid #C0CCDD; */
	vertical-align: middle;
	padding: 10px;
	border: 1px solid #95D2FF;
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

select {
	border-radius: 3px;
	text-align: center;
	text-align-last: center;
}

input {
	border-radius: 3px;
}
input[type=text], input[type=button], select {
	border:none;
	border:1px solid #95B8E7;
	height: 25px;
	border-radius: 5px
}
</style>
<script type="text/javascript">
	$(function() {

		$("tbody tr:even").addClass("even");

		jeDate("#yearMonth", {
			isinitVal : false,
			format : "YYYY-MM"
		});

		// 新增验证
		$("#commit").click(function() {
			if (textEmpty("yearMonth")) {
				if ($("#sysYearMonth").val() != $("#yearMonth").val()) {
					showMsg("【核算年月】不在核算范围内！");
				} else {
					commit("salary", "calcSalary");
				}
			}
		});

		// 查询
		$("#query").click(function() {
			if (textEmpty("yearMonth")) {
				commit("salary", "queryJsDetail");
			}
		});

    $("#queryQ").click(function() {

      if (textEmpty("yearMonth")) {
        commit("salary", "queryJsQ");
      }
    });

    $(".qDetail").click(function () {
      $.ajax({
        type: 'POST',
        url: 'queryJsQDetail',
        contentType: 'application/json;charset=UTF-8',
        data: JSON.stringify({"area": $(this).attr('area'), "type": $(this).attr('type')}),
        success: function (result) {
          $("#jsDetail tbody tr").remove();
          $("#jsDetail").slideDown(200);
          if (result.length > 0) {
            var index = 0;
            var tnumTotal = 0;
            var dtMoneyTotal = 0;
            for (index in result) {
              tnumTotal += parseFloat(result[index].tnum);
              dtMoneyTotal += parseFloat(result[index].dtMoney);

              var tr = "<tr>"
                  + "<td align='center'>" + (parseInt(index)+1) + "</td>"
                  + "<td align='center'>" + result[index].areaName + "</td>"
                  + "<td align='center'>" + result[index].yearMonth + "</td>"
                  + "<td align='center'>" + result[index].contractNo + "</td>"
                  + "<td align='right'>" + result[index].mnum + "</td>"
                  + "<td align='right'>" + result[index].tnum + "</td>"
                  + "<td align='right'>" + formatMoney(result[index].dtMoney) + "</td>"
                  + "<td align='center'>" + formatDate(result[index].outDate) + "</td>"
                  + "</tr>";
              $("#jsDetail tbody").append(tr);
            }
            $("#jsDetail tbody tr:odd").addClass("even");
            $("#jsDetail tbody").append("<tr style='font-weight: bold'><td colspan='5' align='center'>汇总</td><td align='right'>"+formatNumber(tnumTotal)+"</td><td align='right'>"+formatMoney(dtMoneyTotal)+"</td><td></td></tr>");
          }
          else {
            $("#jsDetail tbody").append("<tr><td colspan='10' class='red'>查无资料</td></tr>");
          }
        }
      });
    });
	});
</script>
</head>
<body>
	<form id="salary">
		<div class="main">
			<c:import url='../main/top.jsp' />
			<div style="width: 100%; text-align: center; margin: auto;">
				<p style="text-align: left;" class="grad">销售管理 > 提成核算</p>
			</div>
			<div id="message" class="msg">${requestScope.message}</div>
			<div style="margin-top: 3px">
				<c:import url="../main/left.jsp"/>
				<div style="text-align: center; margin: 0 auto;">
					<div>
						<table style="border: 0; margin: 0 auto;">
							<thead>
								<td style="border: 0">
								  <span style="font-size: 12px">核算年月：</span>
									<input class="text" type="text" id="yearMonth" name="yearMonth"
									 value='<c:out value="${param.yearMonth}" default="${requestScope.yearMonth}"/>'>
									<label style="color: red">*</label></td>
								<td style="border: 0">
								  <input type="button" id="query" name="query" value="月度查询"></td>
								<td style="border: 0"><input type="button" id="queryQ" name="queryQ" value="季度查询"></td>

								<c:if test="${isShow}">
									<td style="border: 0;"><input type="button" id="commit" name="commit" value="核算提成"></td>
								</c:if>

							</thead>
						</table>
					</div>

					<div style="margin-top: 10px;height: 85%;overflow: auto">
            <c:if test="${flag eq 'M'}">
              <table style="width: 75%; min-width: 1000px; margin: auto;overflow-x:auto">
                <tr>
                  <td class="vert">序号</td>
                  <td class="vert">区域</td>
                  <td class="vert">年月</td>
                  <td class="vert">目标任务</td>
                  <td class="vert">任务完成(折)</td>
                  <td class="vert">提车台数</td>
                  <td class="vert">基础任务</td>
                  <td class="vert">结算量(折)</td>
                  <td class="vert">平均系数</td>
                  <td class="vert">月度提成</td>
                  <td class="vert">提车完毕</td>
                  <td class="vert">最终完成(折)</td>
                  <td class="vert">备注</td>
                </tr>
                <c:if test="${not empty requestScope.jsData}">
                  <c:forEach items="${requestScope.jsData.jsMain}" var="salary"
                    varStatus="status">
                    <tr>
                      <td align="center">${status.index+1}</td>
                      <td align="center">${salary.areaName}</td>
                      <td align="center">${salary.yearMonth}</td>
                      <td align="center">${salary.taskTotal}</td>
                      <td align="center">${salary.wcTotal}</td>
                      <td align="center">${salary.kuout}</td>
                      <td align="center">${salary.standard}</td>
                      <td align="center">${salary.jsCount}</td>
                      <td align="center">${salary.jsRate}</td>
                      <td align="center">
                        <fmt:formatNumber value="${salary.jsMoney}" pattern="#"/>
                      </td>
                      <td align="center">
                        <c:choose>
                          <c:when test="${salary.rate eq 0}">否</c:when>
                          <c:when test="${salary.rate eq 1}">是</c:when>
                        </c:choose>
                      </td>
                      <td align="center">${salary.total}</td>
                      <td align="center">${salary.sysbz}</td>
                    </tr>
                  </c:forEach>
                </c:if>
                <c:if test="${empty requestScope.jsData.jsMain}">
                  <tr>
                    <td colspan="20">查无资料！</td>
                  </tr>
                </c:if>
              </table>


              <table style="width: 75%; min-width: 1000px; margin: auto;overflow-x:auto">
                <tr>
                  <td class="vert">序号</td>
                  <td class="vert">区域</td>
                  <td class="vert">年月</td>
                  <td class="vert">合同号</td>
                  <td class="vert">单台系数</td>
                  <td class="vert">提成系数</td>
                  <td class="vert">单台提成</td>
                  <td class="vert">提车日期</td>

                </tr>
                <c:if test="${not empty requestScope.jsData.jsDetail}">
                  <c:forEach items="${requestScope.jsData.jsDetail}" var="salary"
                             varStatus="status">
                    <tr>
                      <td align="center">${status.index+1}</td>
                      <td align="center">${salary.areaName}</td>
                      <td align="center">${salary.yearMonth}</td>
                      <td align="center">${salary.contractNo}</td>
                      <td align="center">${salary.tnum}</td>
                      <td align="center">${salary.mnum}</td>
                      <td align="center">
                        <fmt:formatNumber value="${salary.dtMoney}" pattern="#"/>
                      </td>
                      <td align="center">
                        <fmt:formatDate value="${salary.outDate}" pattern="yyyy-MM-dd"/>
                      </td>
                    </tr>
                  </c:forEach>
                </c:if>
                <c:if test="${empty requestScope.jsData.jsDetail}">
                  <tr>
                    <td colspan="20">查无资料！</td>
                  </tr>
                </c:if>
              </table>
            </c:if>

            <%--季度数据展示--%>
            <c:if test="${flag eq 'Q'}">
              <div style="margin-top: 10px;height: 85%;overflow: auto">
                <table style="width: 75%; min-width: 1000px; margin: auto;overflow-x:auto">
                  <tr>
                    <td class="vert">序号</td>
                    <td class="vert">年份</td>
                    <td class="vert">区域</td>
                    <td class="vert">时段</td>
                    <td class="vert">目标任务</td>
                    <td class="vert">任务完成(折)</td>
                    <td class="vert">结算台数(折)</td>
                    <td class="vert">本期提成</td>
                    <td class="vert">已发提成</td>
                    <td class="vert">实发提成</td>
                    <td class="vert">核算时间</td>
                    <td class="vert">操作</td>
                  </tr>
                  <c:forEach items="${requestScope.jsQData}" var="salary"
                             varStatus="status">
                    <tr>
                      <td align="center">${status.index+1}</td>
                      <td align="center">${salary.year}</td>
                      <td align="center">${salary.areaName}</td>
                      <td align="center">
                        <c:choose>
                          <c:when test="${salary.type eq 1}">一季度</c:when>
                          <c:when test="${salary.type eq 2}">二季度</c:when>
                          <c:when test="${salary.type eq 3}">三季度</c:when>
                          <c:when test="${salary.type eq 4}">四季度</c:when>
                        </c:choose>
                      </td>
                      <td align="center">${salary.taskTotal}</td>
                      <td align="center">${salary.wcTotal}</td>
                      <td align="center">${salary.jsTotal}</td>
                      <td align="right"><fmt:formatNumber value="${salary.cincome}" type="currency"/></td>
                      <td align="right" style="color: red"><fmt:formatNumber value="${salary.lincome}" type="currency"/></td>
                      <td align="right" style="color: blue"><fmt:formatNumber value="${salary.income}" type="currency"/></td>
                      <td align="center"><fmt:formatDate value="${salary.jsDate}" pattern="yyyy-MM-dd"/></td>
                      <td align="center"><a class="qDetail" area="${salary.area}" type="${salary.type}">详情</a></td>
                        <%--<td align="center"><a class="qDetail" onclick="showDetail(${salary.area}, ${salary.status})" area="${salary.area}" status="${salary.status}">详情</a></td>--%>
                    </tr>
                  </c:forEach>
                  <c:if test="${empty jsQData}">
                    <tr style="color: red"><td colspan="15">查无资料</td></tr>
                  </c:if>
                </table>

                <table id="jsDetail" style="width: 75%; min-width: 1000px; margin: auto;overflow-x:auto;margin-top: 10px;display: none">
                  <thead>
                  <tr>
                    <td class="vert">序号</td>
                    <td class="vert">区域</td>
                    <td class="vert">年月</td>
                    <td class="vert">合同号</td>
                    <td class="vert">提成系数</td>
                    <td class="vert">单台系数</td>
                    <td class="vert">单台提成</td>
                    <td class="vert">提车日期</td>
                  </tr>
                  </thead>
                  <tbody></tbody>
                </table>
              </div>
            </c:if>
            <p style="height: 20px"></p>
					</div>
				</div>
			</div>
		</div>

		<!--  系统年月 -->
		<input id="sysYearMonth" name="sysYearMonth" type="hidden" value="${requestScope.sysYearMonth}">
	</form>
</body>
</html>