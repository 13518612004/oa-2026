<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%--查询所有车型及其工时费--%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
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

	  $("tbody tr:odd").addClass("even");

    // 返回
    // $("#query").click(function() {
    //   commit("carTypeList", "queryUnitPayByTypeId");
    // });

    $('#carType').change(function () {
      commit("carTypeList", "queryUnitPayByTypeId");
    });
  });
</script>
</head>
<body>
  <form id="carTypeList">
    <div class="main">
      <c:import url='../main/top.jsp'/>
      <div style="width:100%;text-align: center;margin: auto;">
        <p style="text-align: left;" class="grad">生产管理 > 车型标准工时</p>
      </div>
      <div id="message" class="msg">${message}</div>
        <div style="margin-top: 3px;">
          <c:import url="../main/left.jsp"/>
          <div>
            <table style="border:0px;margin: 0 auto;">
              <thead>
                <tr>
                  <td style="border: 1px">车辆类型：
                    <select id="carType" name="carType">
                      <option>请选择</option>
                      <c:forEach items="${requestScope.carTypes}" var="type">
                        <option <c:if test='${param.carType eq type.id}'>selected</c:if> value="${type.id}">${type.name}</option>
                      </c:forEach>
                    </select>
                </td>
                <%--<td style="border: 0px"><input type="button" id="query" name="query" value="查询"></td>--%>
                </tr>
              </thead>
            </table>
          </div>
          <div class="detail">
            <table style="width: 70%;margin:auto;">
              <thead>
                <tr>
                <td width="5%" class="vert">序号</td>
                <td width="8%" class="vert">车型</td>
                <td width="8%" class="vert">工序</td>
                <td width="8%" class="vert">工时</td>
                <td width="24%" class="vert">备注</td>
               </tr>
              </thead>
              <c:set var="total" value="0"/>
              <c:forEach items="${requestScope.unitPayList}" var="pay" varStatus="status">
                <tbody>
                  <tr>
                    <td align="center">${status.index+1}</td>
                    <td align="center">${pay.name}</td>
                    <td align="center">${pay.processName}</td>
                    <td align="center"><fmt:formatNumber value="${pay.unitPay}" type="currency"/></td>
                    <td align="left">${pay.remark}</td>
                  </tr>
                </tbody>
                <c:set var="total" value="${total+pay.unitPay}"/>
                </c:forEach>
              <tr>
                <td colspan="3" style="text-align: center;font-weight: bold;color: blue">合计工时</td>
                <td style="text-align: center;font-weight: bold;color: blue"><fmt:formatNumber value="${total}" type="currency"/></td>
                <td></td>
              </tr>

              <c:if test="${empty requestScope.unitPayList}">
                <tr>
                  <td colspan="20">查无资料！</td>
                </tr>
              </c:if>
            </table>
          </div>
        </div>
      </div>
    </div>
  </form>
</body>
</html>