<%--
  销售日报
  User: zhl
  Date: 2022/12/20
  Time: 10:43
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>首达汽车企业管理</title>
  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/echarts5.4.0.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
</head>
<style>
  /*div {*/
    /*width: 100%;*/
    /*height: 100%;*/
    /*!*background-image: url("/oa/img/bi/contdays.png");*!*/
  /*}*/

  .horizontal {
    /*添加left:可实现竖向排列*/
    float: left;
    /*border: 1px solid black;*/
    /*margin-left: 10px;*/
  }

  .bg_l {
    height: 100%;
    /*width: 70%;*/
    background: url('/oa/img/bi/zb_left.png') no-repeat;
    background-size: cover;
    /*position: absolute;*/
    overflow: hidden;
    border: #fff3a5 1px solid
    /*float: left;*/
  }

  .bg_r {
    height: 100%;
    /*width: 50%;*/
    background: url('/oa/img/bi/zb_right.png') no-repeat;
    background-size: cover;
    /*position: absolute;*/
    overflow: hidden;
    border: red 1px solid;
    /*float: right;*/
  }

  .bg1 {
    height: 600px;
    width: 424px;
    background: url('/oa/img/bi/zb1.png') no-repeat;
    background-size: cover;
    /*position: absolute;*/
    overflow: hidden;
    border: red 1px solid;
    /*float: right;*/
    margin: auto;
    border-radius: 3px;
  }
</style>
<script>
  // alert("body.clientWidth:"+document.body.clientWidth);

  $(function () {
    // alert("window.innerHeight:"+window.innerHeight);
    // alert("window.innerHeight:"+window.innerWidth);
    var width = parseInt(window.innerWidth*0.95);
    var height = parseInt(width*1.415);

    $('#mainDays').css("height", height);
    $('#mainDays').css("width", width);
  });
</script>
<body>
  <div data-role="page">
    <div data-role="header">
      <a href="#" onclick="window.location = 'init'" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>销售日报表</h1>
      <%--<a href="#" onclick="backTop()" data-position-to="window"  data-rel="popup" data-icon="arrow-u" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>--%>
    </div>
    <div data-role="content">
      <div class="ui-grid-a">
        <%--<div id="bzcx" class="ui-block-a bg_l" style="height: 700px;width: 65%">--%>
          <%--<div id="complete" style="width: 100%;height: 87%;margin-top: 5px"></div>--%>
        <%--</div>--%>
        <%--<div id="wxht" class="ui-block-d bg_r" style="height: 700px;width: 35%"></div>--%>
        <%--<div id="mainDays" class="bg1">--%>
          <%--<div style="border: green 1px solid;margin-top: 25%;height: 70%;width: 65%;float: left">--%>
            <%--<div style="margin-left: .2rem;margin-top: 1rem;font-size:1.2rem;font-weight: bold">华南战区</div>--%>
            <%--<div style="margin-left: 2rem;padding-top: .5rem;font-weight: bold">鲁西区：1台（老国标上装）</div>--%>
            <%--<div style="margin-left: 2rem;padding-top: .5rem;font-weight: bold">鲁西区：1台（老国标厢式）</div>--%>
            <%--<div style="margin-top: 1rem;font-weight: bold">华北战区</div>--%>
            <%--<div style="margin-top: 1rem;margin-left: 2rem">临沂区：1台（老国标厢式）</div>--%>
            <%--<div style="margin-left: 2rem;padding-top: .5rem;font-weight: bold">鲁西区：1台（老国标厢式）</div>--%>
            <%--<div style="margin-left: 2rem;padding-top: .5rem;font-weight: bold">鲁西区：1台（老国标厢式）</div>--%>
          <%--</div>--%>

          <%--<div style="border: green 1px solid;margin-top: 25%;height: 70%;width: 32%;float: left">--%>
            <%--<div style="margin-top: 15rem;font-weight:bold;color: #fff;font-size: 2rem;text-align: center; border: black 1px solid;">10台</div>--%>
            <%--<div style="margin-top: 2rem;color: #fff;font-size: 1.2rem;text-align: center; border: black 1px solid;">2022年12月21日</div>--%>
          <%--</div>--%>
        <%--</div>--%>
          <img id="mainDays" src="${pageContext.request.contextPath}/contract/queryContDays">
      </div>
    </div>
    <%--<div data-role="footer">--%>
      <%--<div class="ui-grid-a">--%>
        <%--<div class="ui-block-a bg_l">--%>
          <%--<a data-role="button">aaa</a>--%>
        <%--</div>--%>
        <%--<div class="ui-block-d bg_r">--%>
          <%--<a data-role="button">aaa</a>--%>
        <%--</div>--%>
      <%--</div>--%>
    <%--</div>--%>

    <%--<div id="footer" data-role="footer" data-position="fixed">
      <div data-role="navbar">
        <ul>
          <li>
            <a href="#" id="1" data-icon="arrow-l"></a>
          </li>
          <li>
            <a href="#" id="33" data-icon="arrow-r"></a>
          </li>
        </ul>
      </div>
    </div>--%>
  </div>
</body>
<script>
  /*var compChart = echarts.init(document.getElementById('complete'));
  var compOption;

  compOption = {
    title: {
      text:'业绩分析'
    },
    series: [
      {
        type: 'gauge',
        radius: '85%',
        center: ['50%', '50%'],
        min: 0,
        max: 100,
        splitNumber: 10,
        axisLine: {
          lineStyle: {
            width: 30,
            color: [
              [0.25, '#67e0e3'],
              [0.5, '#37a2da'],
              [0.75, '#11666d'],
              [1, '#fd666d']
            ]
          }
        },
        pointer: { // 指针颜色
          itemStyle: {
            color: 'auto'
          }
        },
        axisTick: { // 内点
          distance: -6,
          length: 4,
          lineStyle: {
            color: '#fff',
            width: 2
          }
        },
        splitLine: { // 外长线
          distance: -30,
          length: 30,
          lineStyle: {
            color: '#fff',
            width: 1
          }
        },
        // 控制内环字
        axisLabel: {
          color: 'auto',
          distance: 35,
          fontSize: 18
        },
        detail: {
          valueAnimation: true,
          formatter: '{value}%',
          color: 'auto'
        },
        data: [
          {
            value: 100
          }
        ]
      }
    ]
  };

  // setInterval(function () {
  //   compChart.setOption({series: [{data: [{value: +(Math.random() * 100).toFixed(0)}]}]});
  // }, 2000);

  if (compOption && typeof compOption === 'object') {
    compChart.setOption(compOption);
  }
  window.addEventListener('resize', compChart.resize);*/
</script>
</html>
