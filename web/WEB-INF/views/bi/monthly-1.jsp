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
  <link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/echarts5.4.0.min.js'/>"></script>
  <%--<script type="text/javascript" src="https://fastly.jsdelivr.net/npm/echarts@5.4.0/dist/echarts.min.js"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/oa/task.js'/>"></script>--%>
  <%--<script type="text/javascript" src="<c:url value='/js/oa/monthlyChart.js'/>"></script>--%>
  <style type="text/css">
    input[type=text], input[type=number], input[type=button], select {
      border:none;
      border:1px solid #95B8E7;
      height: 25px;
      border-radius: 5px
    }
  </style>
  <script type="text/javascript">
    $(function() {
      // $('#year').change(function () {
      //   getMcostBI();
      // });


      // getMcostBI();

      /*$(document).on('keydown', function (e) {
        var e = event || window.event || arguments.callee.caller.arguments[0];
        alert(e.keyCode);
        if(e && e.keyCode == 122){//捕捉F11键盘动作
          e.preventDefault();  //阻止F11默认动作
          var el = document.documentElement;
          var rfs = el.requestFullScreen || el.webkitRequestFullScreen || el.mozRequestFullScreen || el.msRequestFullScreen;//定义不同浏览器的全屏API
          //执行全屏
          if (typeof rfs != "undefined" && rfs) {
            rfs.call(el);
          } else if(typeof window.ActiveXObject != "undefined"){
            var wscript = new ActiveXObject("WScript.Shell");
            if (wscript!=null) {
              wscript.SendKeys("{F11}");
            }
          }
          //监听不同浏览器的全屏事件，并件执行相应的代码
          document.addEventListener("webkitfullscreenchange", function() {//
            if (document.webkitIsFullScreen) {
              //全屏后要执行的代码
            }else{
              //退出全屏后执行的代码
            }
          }, false);

          document.addEventListener("fullscreenchange", function() {
            if (document.fullscreen) {
              //全屏后执行的代码
            }else{
              //退出全屏后要执行的代码
            }
          }, false);

          document.addEventListener("mozfullscreenchange", function() {
            if (document.mozFullScreen) {
              //全屏后要执行的代码
            }else{
              //退出全屏后要执行的代码
            }
          }, false);

          document.addEventListener("msfullscreenchange", function() {
            if (document.msFullscreenElement) {
              //全屏后要执行的代码
            }else{
              //退出全屏后要执行的代码
            }
          }, false)
        }
      });*/
    });

    /*//全屏
    var docElm = document.documentElement;
    //W3C
    if (docElm.requestFullscreen) {
      docElm.requestFullscreen();
    }
    //FireFox
    else if (docElm.mozRequestFullScreen) {
      docElm.mozRequestFullScreen();
    }
    //Chrome等
    else if (docElm.webkitRequestFullScreen) {
      docElm.webkitRequestFullScreen();
    }
    //IE11
    else if (elem.msRequestFullscreen) {
      elem.msRequestFullscreen();
    }*/



    //实现全屏
  /*  function fullScreen() {
      // documentElement 属性以一个元素对象返回一个文档的文档元素
      var el = document.documentElement;
      el.requestFullscreen || el.mozRequestFullScreen || el.webkitRequestFullscreen || el.msRequestFullScreen ?
          el.requestFullscreen() || el.mozRequestFullScreen() || el.webkitRequestFullscreen() || el.msRequestFullscreen() : null;
    }*/


    alert(0)

  </script>
</head>
<body>
<form id="processMonthly">
  <div class="main">
    <div id="container" style="width: 500px;height: 500px;border: 1px solid red;background: #F1F3F4;"></div>
    <%--<c:import url='../main/top.jsp' />--%>
    <%--<div style="width: 100%; text-align: center; margin: auto;">--%>
      <%--<p style="text-align: left;" class="grad">销售月度看板</p>--%>
    <%--</div>--%>
    <%--<div id="message" style="color: red; margin: 0 auto;">${message}</div>--%>
    <%--<div style="margin-top: 3px;">--%>
      <%--<c:import url="../main/left.jsp"/>--%>
      <%--<button onclick="fullScreen();fullScreen()">浏览器全屏</button>--%>
      <%--<div style="text-align: right;margin-right: 5%;padding-top: 10px"><span style="font-family: '微软雅黑';font-weight: bold;font-size: 18px">年份：</span>--%>
        <%--<select id="year" name="year">--%>
          <%--<option value="2022" selected>2022</option>--%>
        <%--</select>--%>
      <%--</div>--%>

      <%--<div>--%>
        <%--<div style="margin-left:150px;width:90%;height:40%;text-align: left;">--%>

          <%--&lt;%&ndash;<div id="processMcostMonth" style="float: left;height: 100%;width: 39.5%;display: inline-block;"></div>&ndash;%&gt;--%>
        <%--</div>--%>
        <%--<div style="margin-left:150px;margin-top: 20px;width:90%;height:40%;text-align: left;" class="costBi">--%>
          <%--<div id="processMcost11" style="float: left;height: 100%;width: 60%;display: inline-block;">--%>
            <%--<p style="font-family: '微软雅黑';font-size: 18px;font-weight: bold;"></p>--%>
            <%--<table id="tb" style="width: 99%;margin-left: 0;text-align: center;display: none"></table>--%>
          <%--</div>--%>
          <%--<div id="yearAvg" style="float: left;height: 100%;width: 39.5%;display: inline-block;"></div>--%>
        <%--</div>--%>
      <%--</div>--%>
    <%--</div>--%>
  </div>

<script type="javascript">

  alert(1)

    alert()
    /*var dom = document.getElementById('container');
    var myChart = echarts.init(dom); //, null, {
    // var myChart = echarts.init( dom, null, {
    //   renderer: 'canvas',
    //   useDirtyRect: false
    // });
    var app = {};

    var option;

    option = {
      series: [
        {
          type: 'gauge',
          min: 0,
          max: 160,
          splitNumber: 16,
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
          pointer: {
            itemStyle: {
              color: 'auto'
            }
          },
          axisTick: {
            distance: -6,
            length: 4,
            lineStyle: {
              color: '#fff',
              width: 2
            }
          },
          splitLine: {
            distance: -30,
            length: 30,
            lineStyle: {
              color: '#fff',
              width: 4
            }
          },
          axisLabel: {
            color: 'auto',
            distance: 40,
            fontSize: 20
          },
          detail: {
            valueAnimation: true,
            formatter: '{value} %',
            color: 'auto'
          },
          data: [
            {
              value: 70
            }
          ]
        }
      ]
    };
    setInterval(function () {
      myChart.setOption({
        series: [
          {
            data: [
              {
                value: +(Math.random() * 100).toFixed(2)
              }
            ]
          }
        ]
      });
    }, 2000);

    if (option && typeof option === 'object') {
      myChart.setOption(option);
    }

    window.addEventListener('resize', myChart.resize);*/


</script>
</form>
</body>
</html>