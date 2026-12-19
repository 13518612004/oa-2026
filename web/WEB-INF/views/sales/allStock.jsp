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
  <%--<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">--%>

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/echarts5.4.0.min.js'/>"></script>
  <%--<script type="text/javascript" src="https://fastly.jsdelivr.net/npm/echarts@5.4.0/dist/echarts.min.js"></script>--%>
  <%--<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>--%>
  <%--<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/sales/allStock.js?v=240402'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>--%>
  <%--<script type="text/javascript" src="<c:url value='/js/oa/task.js'/>"></script>--%>
  <%--<script type="text/javascript" src="<c:url value='/js/oa/monthlyChart.js'/>"></script>--%>
  <%--<script type="text/javascript" src="<c:url value='/js/watermark.js'/>"></script>--%>
  <style type="text/css">

  </style>
  <script type="text/javascript">
    var f = "${gate.sorce eq 0}";
    if (f == 'false') {
      window.onload = function (ev) {
        watermark({watermark_txt: '${gate.username} ${gate.name}'+formatDate(new Date())})
      };
      //onresize时触发水印绘制
      window.onresize = function () {
        watermark({ watermark_txt: '${gate.username} ${gate.name}',watermark_width:50 })
      };
    }
    initF()
  </script>
</head>
<%--<body style="background: #080b30;">--%>
<body>
<form id="allStock">
  <div class="main" >
    <c:import url='../main/top.jsp'/>
    <div style="width:100%;text-align: center;margin: auto;">
      <p style="text-align: left;" class="grad">销售管理 > 库存统计 </p>
    </div>
    <div id="message" class="msg">${message}</div>
    <div style="margin-top: 10px">
      <c:import url='../main/left.jsp'/>
      <%--<div style="text-align:center;margin:0 auto;"></div>--%>
      <div style="position:absolute;margin-left: 18%;margin-top:20px;font-family: 微软雅黑;font-size: 2em;color: #000;font-weight: bolder;text-align: center;width: 70%;">
        <div style="margin: auto">车辆库存<span id="total"></span></div>
        <div id="allStockBi" style="margin-left:-20px;margin-top:50px;height: 300px;width: 87%;display: inline-block;"></div>
        <table id="stockTable" style="margin-top:30px;width: 100%;margin-left: -3px">
          <tr>
            <td class="vert">类型</td>
            <td class="vert">7天内</td>
            <td class="vert">7-15天</td>
<%--            <td class="vert">15-30天</td>--%>
<%--            <td class="vert">1-2个月</td>--%>
            <td class="vert">15-45天</td>
            <td class="vert">1.5-2月</td>
            <td class="vert">2-3月</td>
            <td class="vert">3-6月</td>
            <td class="vert">6-12月</td>
            <td class="vert">1-1.5年</td>
            <td class="vert">1.5-2年</td>
            <td class="vert">2-2.5年</td>
            <td class="vert">2.5年以上</td>
            <td class="vert" style="color: blue">合计数量</td>
          </tr>
        </table>
        <div style="color: red;text-align: left;font-size: 12px">
          <p>注：</p>
          <p>1、以上数据系统设定1个月=30天，1年=12个月；</p>
          <p>2、订单数据为零的默认不显示；</p>
          <p>3、如需改进，请联系信息科。</p>
        </div>

      </div>
    </div>
  </div>


</form>
</body>
</html>