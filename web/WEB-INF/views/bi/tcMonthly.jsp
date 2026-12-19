<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
  <%--<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">--%>
  <%--<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">--%>
  <link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/echarts5.4.0.min.js'/>"></script>
  <%--<script type="text/javascript" src="https://fastly.jsdelivr.net/npm/echarts@5.4.0/dist/echarts.min.js"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>--%>
  <%--<script type="text/javascript" src="<c:url value='/js/oa/task.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/oa/bi/tcMonthlyChart.js?ver=25032301'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/watermark.js'/>"></script>
  <style type="text/css">
    .horizontal {
      /*添加left:可实现竖向排列*/
      float: left;
      /*border: 1px solid black;*/
      margin-left: 10px;
    }
    ul {
      margin-top: 10px;
      padding: 0;
      list-style: none;
    }
    li {
      float: left;
      width: 19%;
      height: 40%;
      text-align: center;
      /*transform: translate(-50%,-50%);*/
      /*border: 1px solid yellow;*/
    }

    .div_border {
      border-radius:10px;
      /*border: #0480B2 solid 2px;*/
      border: #1a52cae7 solid 1px;

      box-shadow: 2px 1px 2px 1px #1a52cae7;
      /*Chrome 6+, Firefox 4+, IE 9+, iOS 5+, Opera 10.50+*/
      -webkit-box-shadow: 2px 1px 2px 1px #1a52cae7;
      -moz-box-shadow: 2px 1px 2px 1px #1a52cae7;
      /*background-clip: padding-box;*/
      opacity: 0.9;
      /*透明度*/
    }
    .month_left {
      float: left;
    }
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
  </script>
</head>
<%--<body style="background: #1F1F1F">--%>
<body style="background: #080b30;">
<form id="bi">
  <div style="margin-top:20px;font-family: 微软雅黑;font-size: 2em;color: #fff;font-weight: bolder;text-align: center;width: 100%;"><span id="ymt"><c:out value="${param.yearMonth}" default="${yearMonth}"/></span>提车数据看板</div>
  <div id="result" style="width: 15%;height:27px;position: absolute;right: 15%;top:0;"></div>
  <div id="sel" style="position: absolute;right: 18%;top:30px;display: none;z-index: 1000">
    <label for="yearMonth" style="color: #f0f0f0">提车年月：</label>
    <input type="text" id="yearMonth" name="yearMonth" style="width: 80px" readonly>
    <input type="button" id="query" value="查询">
    <input type="button" id="back" onclick="window.location='/oa/backHome'" value="返回">
  </div>
  <div style="width: 1300px;height: 90%;margin:auto;margin-top:10px;">
    <div style="height: 100%;width:300px;margin-left:10px;" class="horizontal">
      <div style="margin: auto;margin-top:10px;text-align: center;height: 45%; width: 300px;padding: 0;" class="div_border">
        <div style="float:right;margin-top: -13px;margin-right: 20px;font-family: 微软雅黑;font-weight: bolder;font-size: 18px;color: #fff">
          <p>月度提车<span id="monthTotal"></span>台</p>
          <%--<p id="monthTotal" style="margin-top: -20px">56</p>--%>
        </div>
        <div id="complete" style="width: 100%;height: 87%;margin-top: 5px"></div>
        <%--<div style="width:100%;margin-top: -40px;text-align: center;font-weight: bolder;color: #fff" class="horizontal">--%>
          <%--<div class="month_left" style="width: 24%;height: 25px">新下单</div>--%>
          <%--<div class="month_left" style="width: 45%">调带户</div>--%>
          <%--<div class="month_left" style="width: 24%">调新车</div>--%>
        <%--</div>--%>
        <%--<div style="width:100%;margin-top: -10px;text-align: center;font-weight: bolder;color: #fff" class="horizontal">--%>
          <%--<div class="month_left" style="width: 24%;height: 25px" id="m11xd"></div>--%>
          <%--<div class="month_left" style="width: 45%" id="m11td">&nbsp;</div>--%>
          <%--<div class="month_left" style="width: 24%" id="m11tx"></div>--%>
        <%--</div>--%>
      </div>
      <div id="rankings" class="div_border" style="margin: auto;margin-top:10px;border-radius:10px;text-align: center;height: 49%; width: 300px;padding: 0">
        <div id="yxsfyb" style="height: 100%;width: 100%;margin-top: 5px"></div>
      </div>
    </div>
    <div class="horizontal" style="width: 660px;height: 100%">
      <div class="div_border" style="width: 100%;height: 45%;margin-top: 10px;text-align: center;color: #fff">
        <%--产品分析--%>
        <div id="monthlyXl" style="float:right;margin-top: -10px;margin-right: 20px;font-family: 微软雅黑;font-weight: bolder;font-size: 18px;color: #fff">
          <p>今日提车<span id="todayTotal"></span>台</p>
          <%--<p id="mt"></p>--%>
        </div>
        <div id="prodInfo" style="width: 99%;height: 98%;margin-top: 5px;margin-left: 10px"></div>
      </div>
      <%--<div class="div_border" style="width: 100%;height: 10%;margin-top: 10px;font-family: 微软雅黑;font-weight: bolder;color: #fff">--%>
        <%--<ul style="margin-top: 5px;margin-left: 10px">--%>
          <%--<li>销售人员数</li>--%>
          <%--<li>月人均战力</li>--%>
          <%--<li>日均定单量</li>--%>
          <%--<li>月度定单量</li>--%>
          <%--<li>累计订单量</li>--%>
        <%--</ul>--%>
        <%--<ul style="font-size: 28px;margin-left: 10px;">--%>
          <%--<li id="m221">0</li>--%>
          <%--<li id="m222">0</li>--%>
          <%--<li id="m223">0</li>--%>
          <%--<li id="m224">0</li>--%>
          <%--<li id="m225">0</li>--%>
        <%--</ul>--%>
      <%--</div>--%>
      <div class="div_border" style="width: 100%;height: 49%;margin-top: 10px;">
        <div id="monthlyCom" style="width: 100%;height: 100%;margin-top: 5px"></div>
      </div>
    </div>
    <div class="horizontal" style="width: 300px;height: 100%">
      <div class="div_border" style="height: 45%;margin-top: 10px;">
        <div id="accounted" style="width: 100%;height: 100%;margin-top: 5px"></div>
      </div>
      <div class="div_border" style="height: 49%;margin-top: 10px;">
        <%--战区销量--%>
        <div id="zjpm" style="height: 100%;width: 100%;margin-top: 5px"></div>
      </div>
      <%--<div class="div_border" style="height: 31%;margin-top: 10px;">--%>
        <%--<div id="fenleiHuan" style="height: 90%;width: 100%;margin-top: 5px"></div>--%>
      <%--</div>--%>
    </div>
  </div>
<script type="text/javascript">
  doChart();
</script>
  <input type="hidden" id="yearMonthV" value="${yearMonthV}">
</form>
</body>
</html>