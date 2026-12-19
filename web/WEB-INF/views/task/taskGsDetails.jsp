<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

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
input:HOVER {
  cursor: pointer;
}
.even{background:#D5EBF9;}
 
.odd{background:#FFFFEE;}
 
.selected{background:#FF9900;}

table tbody tr:HOVER {
  background:#FFFFEE;
}

/* p标签 */
.selectp {
  cursor: pointer;
  border: 1px solid #95D2FF;
}

/* 查询表头 */
.qhead {
  width: 100%;
  height: 35px;
  margin: 0 auto;
/*   border: 1px solid #f00; */
}
.qhead ul {
  width: 80%;
  height: auto;
  margin:0 auto;
/*   float: left; */
  text-align: center;
/*   border: 1px solid #f00; */
}

.qhead ul li {
  width: 100px;
  height: auto;
  float: left;
  background-color: #fff;
  text-align: center;
/*   border: 1px solid #ff0; */

  list-style-type: none;
   font-size: 12px;
   color: black;
/*    background-color: #CCFFFF; */
   border-bottom: 1px solid #fff;
/*    filter：alpha(opacity=80); */
/*    height: 25px; */
   padding-top:5px;
}

.qhead ul li p {
  font-weight:bold;
  text-align: center;
/*   border: 1px solid #f00; */
}

.selectpd {
  display:none;
  position:absolute;
  margin-left:0px;
  margin-top: -1px;
}

.selectpd ul {
  width: 100px;
  height: auto;
  float: left;
}

.selectpd ul li {
  width: 100px;
  height: 20px;
  float: left;  
  cursor: pointer;
  background-color: #ddd;
}
.selectpd ul li:HOVER {
	background-color: #5dd;
}
input[type=text], input[type=button],select {
  border:none;
  border:1px solid #95B8E7;
  height: 25px;
  border-radius: 5px
}
</style>
<script type="text/javascript">
  $(function() {
	  
	  jeDate("#beginRecordDate",{format: "YYYY-MM-DD"});
	  jeDate("#endRecordDate",{format: "YYYY-MM-DD"});

    // // 起始日期为当月第一天
    // if ($('#beginRecordDate').val() != '') {
    //   $('#beginRecordDate').val(formatDate(getCurrentMonthFirst()));
    // }

	  $("tbody tr:odd").addClass("even");
    // 返回
    $("#query").click(function() {
    	if (compareDate("beginRecordDate", "endRecordDate")) {
    		commit("taskDetails", "getTaskGsDetail");
    	}
    });
    // 合计大写
    $('#sumMoneyTd').html(daxie($('#sumMoney').val()));
  });
  function getCurrentMonthFirst(){
    var date=new Date();
    date.setDate(1);
    return date;
  }
</script>
</head>
<body>
  <form id="taskDetails">
  <div class="main">
    <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">生产管理 > 工时明细</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="margin-top: 3px;">
          <c:import url="../main/left.jsp"/>
          <div>
            <table style="border:0px;margin: 0 auto;">
              <thead>  
                <tr>              
                <td style="border: 0px">登记日期：
                <input class="text" type="text" id="beginRecordDate" name="beginRecordDate" 
                  value="${param.beginRecordDate}" readonly="readonly"></td>
                <td style="border: 0px">至
                  <input type="text" class="text" id="endRecordDate" name="endRecordDate" value="${param.endRecordDate}" readonly="readonly"></td>
                <td style="border: 1px">生产班组：
                  <select id="teamId" name="teamId">
                    <c:if test="${!empty requestScope.teams}">
                      <c:forEach items="${requestScope.teams}" var="team">
                        <c:choose>
                          <%--客服李正伟124、马健484，查看装轴工序--%>
                          <c:when test="${((gate.ord eq 124) or (gate.ord eq 484))}">
                            <c:if test="${team.id eq 15}"><option <c:if test='${param.teamId eq team.id}'>selected</c:if> value="${team.id}">${team.name}</option></c:if>
                          </c:when>
                          <c:otherwise><option <c:if test='${param.teamId eq team.id}'>selected</c:if> value="${team.id}">${team.name}</option></c:otherwise>
                        </c:choose>
                      </c:forEach>
                    </c:if>
                  </select>
                </td>
                <td style="border: 1px">工时类型：
                  <select id="title" name="title" style="width: 70px">
                    <option value="">合计</option>
                    <option value="2" <c:if test="${param.title eq 2}">selected</c:if>>标准</option>
                    <option value="3" <c:if test="${param.title eq 3}">selected</c:if>>加配</option>
                    <option value="4" <c:if test="${param.title eq 4}">selected</c:if>>零工</option>
                  </select>
                </td>
                <td style="border: 0px"><input type="button" id="query" name="query" value="查询"></td>
                </tr>
              </thead>
            </table>
            <script>
              // 起始日期为当月第一天
              if ($('#beginRecordDate').val() == '') {
                $('#beginRecordDate').val(formatDate(getCurrentMonthFirst()));
              }
            </script>
          </div>
          <div class="detail">
          <table style="width: 95%;margin:auto;">
            <thead>
              <tr>
              <td width="4%" class="vert">序号</td>
              <td width="6%" class="vert">合同号</td>
              <td width="5%" class="vert">生产号</td>
              <td width="12%" class="vert">车型</td>
              <td width="5%" class="vert">工序</td>
              <td width="6%" class="vert">登记日期</td>
              <td width="20%" class="vert">工作内容</td>
              <td width="4%" class="vert">单位</td>
              <td width="5%" class="vert">单价(元)</td>
              <td width="3%" class="vert">数量</td>
              <td width="6%" class="vert">工时费(元)</td>
              <td width="6%" class="vert">工作人员</td>
              <td width="5%" class="vert">工时(h)</td>
              <td width="8%" class="vert">备注</td>
             </tr>
            </thead>
            <!-- 做工资相加 -->
            <c:set var="sumMoney" value="0" />
            <c:set var="indexNo" value="0" />
            <c:if test="${!empty requestScope.taskDetails}">
              <tbody>
                <c:forEach items="${requestScope.taskDetails.taskDetail}" var="detail" varStatus="status">
                  <tr>
                  <td align="center">${status.index+1}</td>
                    <c:set var="indexNo" value="${status.index+1}" />
                  <td align="center">${detail.contractNo}</td>
                  <td align="center">
                    <c:choose>
                       <c:when test="${!empty detail.prodNo}">${detail.prodNo}</c:when>
                       <c:otherwise><span style="color:red">无数据</span></c:otherwise>
                     </c:choose>
                  </td>
                  <td align="left">${detail.typeName}</td>
                  <td align="center">${detail.processName}</td>
                  <td align="center">
                    <fmt:formatDate value="${detail.recordDate}" pattern="yyyy-MM-dd"/>
                  </td>
                  <td align="left">${detail.title}</td>
                  <td align="center">${detail.unit}</td>
                  <td align="right"><fmt:formatNumber value="${detail.price}" type="currency"/></td>
                  <td align="right">${detail.count}</td>
                    <c:set var="sumMoney" value="${sumMoney + detail.sdMoney}"/>
                  <td align="right"><fmt:formatNumber value="${detail.sdMoney}" type="currency"/></td>
                  <td align="center">${detail.worker}</td>
                  <td align="center">${detail.hour}</td>
                  <td align="center">${detail.sdRemark}</td>
                  </tr>
                </c:forEach>
                <c:forEach items="${requestScope.taskDetails.taskDetailLggs}" var="detail" varStatus="status">
                  <tr>
                    <td align="center">${indexNo+status.index+1}</td>
                    <td align="center">零工单</td>
                    <td align="center">——</td>
                    <td align="left">——</td>
                    <td align="center">——</td>
                    <td align="center">
                      <fmt:formatDate value="${detail.recordDate}" pattern="yyyy-MM-dd"/>
                    </td>
                    <td align="left">${detail.title}</td>
                    <td align="center">${detail.unit}</td>
                    <td align="right"><fmt:formatNumber value="${detail.price}" type="currency"/></td>
                    <td align="right">${detail.count}</td>
                    <c:set var="sumMoney" value="${sumMoney + detail.money}"/>
                    <td align="right"><fmt:formatNumber value="${detail.money}" type="currency"/></td>
                    <td align="center">${detail.worker}</td>
                    <td align="center">${detail.hour}</td>
                    <td align="center">${detail.remark}</td>
                  </tr>
                </c:forEach>
              </tbody>
              <tr>
                <td align="center" colspan="10">合计工时费：</td>
                 <td style="text-align: right;color: blue;font-weight: bold;">
                   <fmt:formatNumber value="${sumMoney}" type="currency" />
                   <input type="hidden" id="sumMoney" value="${sumMoney}">
                 </td>
                 <td colspan="10" id="sumMoneyTd" style="color: blue;font-weight: bold;"></td>
               </tr>
            </c:if>
            <c:if test="${empty requestScope.taskDetails}">
	            <tr>
	              <td colspan="20">查无资料！</td>
	            </tr>
            </c:if>
          </table>
        </div>
    </div>
    </div>
  </form>
</body>
</html>