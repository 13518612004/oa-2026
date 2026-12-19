<%--
  Created by IntelliJ IDEA.
  User: zhl
  Date: 2024/7/29
  Time: 11:35
  录入质检结果.
--%>
<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>首达汽车企业管理</title>
  <jsp:useBean id="now" class="java.util.Date" scope="page"/>
    <c:set var="date" value="${now}"/>
  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/quality/final.js?v=${now}'/>"></script>
  <style type="text/css">
    body {
      font-size: 16px
    }

    .even {
      background: #E9E9E9;
    }

    /*D5EBF9*/

    .odd {
      background: #FFFFEE;
    }

    /*文本居中*/
    .tc {
      text-align: center;
    }

    .v-align {
      margin: 0 auto;
      height: 40px;
      text-align: center;
      line-height: 40px;
      border: 1px solid #ddd;
      color: #000;
      font-weight: bold;
      background-color: #E9E9E9
    }

    .ggxx {
      height: 40px;
      background: #E9E9E9;
      margin: 0 auto;
      text-align: center;
      line-height: 40px
    }

    .ysInput {
      width: 4em;
      float: right;
      border: #DDDDDD .0625em solid;
      border-radius: .5em;
      text-align: right;
    }

    .red {
      color: red
    }
    label {
      margin-left:.1em;
      padding: .1em .2em;
    }

    * { touch-action: pan-y; }
  </style>
  <script type="text/javascript">
    $(function () {
      $("#home").click(function () {
        window.location = "/oa/contract/init";
      });

      // 返回上一页
      $("#back").click(function () {
        showLoader();
        commit2("quality", "/oa/contract/getContractDetail");// 返回上一页
      });
    });
  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="quality" data-ajax="false">
    <div data-role="header" data-position="fixed">
      <a href="#" id="home" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>终检验车登记</h1>
      <a href="#" onclick="backTop()" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
    </div>
    <div data-role="content" id="content">
      <table data-role="table" data-mode="" class="ui-responsive" id="myTable2">
        <tr>
          <td>合同号：${contract.conNo}</td>
        </tr>
        <tr>
          <td>车样式：${contract.gcysName}</td>
        </tr>
      </table>
      <table data-role="table" data-mode="" class="ui-responsive" id="myTable1">
      </table>

      <div id="caokong" class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
      <%--  <div class="ui-block-a" style="width:50%;border-radius: 5px;">
          <input type="button" name="commit" id="zc" value="暂存">
        </div>--%>
        <div class="ui-block-b" style="width:100%;border-radius: 5px;">
          <input type="button" name="commit" id="tj" value="提交">
        </div>
      </div>
    </div>

    <input type="hidden" id="qualityData" name="qualityData">
    <input type="text" id="contractId" name="contractId" value="${contract.contractId}">
    <input type="hidden" id="conListId" name="conListId" value="${contract.conListId}">
    <input type="hidden" id="type" name="type" value="${contract.type}">
    <%--明细状态--%>
    <input type="hidden" id="status" name="status" value="${contract.status}">
    <%--合同状态--%>
    <input type="hidden" id="cstatus" name="cstatus" value="${contract.cstatus}">
    <input type="hidden" id="typeId" name="typeId" value="${contract.typeId}">
    <input type="hidden" id="companyId" name="companyId" value="${contract.companyId}">
    <input type="hidden" id="trans" name="trans" value="${contract.trans}">
    <input type="hidden" id="salesStatus" name="salesStatus" value="${contract.salesStatus}">
    <input type="hidden" id="version" name="version" value="${contract.version}">
    <input type="hidden" id="person" name="person" value="${contract.person}">
    <input type="hidden" id="contractNo" name="contractNo" value="${param.contractNo}">
    <input type="hidden" id="gcysName" name="gcysName" value="${contract.gcysName}">
    <input type="hidden" id="qualityJd" name="qualityJd" value="${contract.qualityJd}">
    <input type="hidden" id="finalQuality" name="finalQuality" value="${contract.finalQuality}">
    <input type="text" id="khId" name="khId">


    <div data-role="panel" id="teamPanel" data-display="push" data-position="right" data-position-fixed="true">
      <div id="teamList" style="border: .1em #DDDDDD solid;border-radius: .3em;padding: 0em .3em">
        <p style="font-size: 1.2em;text-align: center;font-weight: bold">班组考核金额</p>
      </div>
      <a href="#" id="close" data-role="button">确定</a>
    </div>

    <%--<input type="button" value="打开" onclick="$('#SignPanel').panel('open');">

    <div data-role="panel" id="SignPanel" data-display="push" data-position="center" data-position-fixed="true">
      <div id="signPic" style="border: .1em #DDDDDD solid;border-radius: .3em;padding: 0em .3em">
        <canvas></canvas>
        <div>
          <button onclick="cancel()">取消</button>
          <button onclick="save()">保存</button>
          &lt;%&ndash;<img id='myImage'>&ndash;%&gt;
        </div>
      </div>
      <a href="#" id="queDing" data-role="button">确定</a>
    </div>--%>


  <%--  <a data-rel="popup" href="#openSign">openSign</a>
    &lt;%&ndash;<div data-role="popup" id="openSign" data-position-to="window" data-overlay-theme="a" data-theme="d" data-corners="false">&ndash;%&gt;
    <div data-role="popup" id="openSign" data-position-to="window">
      <div style="min-width: 90%">
        <canvas></canvas>
        <div>
          <button onclick="cancel()">取消</button>
          <button onclick="save()">保存</button>
          <img id='myImage'>
        </div>
      </div>
    </div>--%>

    <div id="footer" data-role="footer" data-position="fixed">
      <div data-role="navbar">
        <ul>
          <li>
            <a href="#" id="back" data-icon="arrow-l">返回</a>
          </li>
        </ul>
      </div>
    </div>
  </form>
  <%--<a href="#pagetwo">第二页</a>--%>
</div>

<%--<div data-role="page" id="pagetwo">
  <div data-role="header">
    <h1> welcome to my pagetwo</h1>
  </div>
  <div data-role="content">
    <p>click the link will go to the</p>
    <div style="min-width: 90%">
      <canvas width="400" height="300" style="border: 1px solid red;z-index: 1000" ></canvas>
      <div>
        <button onclick="cancel()">取消</button>
        <button onclick="save()">保存</button>
      </div>
    </div>
  </div>
  <script>
    // 配置内容
    var config = {
      width: 400, // 宽度
      height: 200, // 高度
      lineWidth: 5, // 线宽
      strokeStyle: "red", // 线条颜色
      lineCap: "round", // 设置线条两端圆角
      lineJoin: "round", // 线条交汇处圆角
    };

    // 获取canvas 实例
    var canvas = document.querySelector("canvas");
    // 设置宽高
    canvas.width = config.width;
    canvas.height = config.height;
    // 设置一个边框
    canvas.style.border = "1px solid #000";
    // 创建上下文
    var ctx = canvas.getContext("2d");

    // 设置填充背景色
    ctx.fillStyle = "transparent";
    // 绘制填充矩形
    ctx.fillRect(
        0, // x 轴起始绘制位置
        0, // y 轴起始绘制位置
        config.width, // 宽度
        config.height // 高度
    );

    // 保存上次绘制的 坐标及偏移量
    var client = {
      offsetX: 0, // 偏移量
      offsetY: 0,
      endX: 0, // 坐标
      endY: 0,
    };

    // 判断是否为移动端
    var mobileStatus = /Mobile|Android|iPhone/i.test(navigator.userAgent);

    // 初始化
    const init = (event) => {
      // 获取偏移量及坐标
      var { offsetX, offsetY, pageX, pageY } = mobileStatus
          ? event.changedTouches[0]
          : event;

      // 修改上次的偏移量及坐标
      client.offsetX = offsetX;
      client.offsetY = offsetY;
      client.endX = pageX;
      client.endY = pageY;

      // 清除以上一次 beginPath 之后的所有路径，进行绘制
      ctx.beginPath();
      // 根据配置文件设置相应配置
      ctx.lineWidth = config.lineWidth;
      ctx.strokeStyle = config.strokeStyle;
      ctx.lineCap = config.lineCap;
      ctx.lineJoin = config.lineJoin;
      // 设置画线起始点位
      ctx.moveTo(client.endX, client.endY);
      // 监听 鼠标移动或手势移动
      window.addEventListener(mobileStatus ? "touchmove" : "mousemove", draw);
    };
    // 绘制
    const draw = (event) => {
      // 获取当前坐标点位
      var { pageX, pageY } = mobileStatus ? event.changedTouches[0] : event;
      // 修改最后一次绘制的坐标点
      client.endX = pageX;
      client.endY = pageY;

      // 根据坐标点位移动添加线条
      ctx.lineTo(pageX, pageY);

      // 绘制
      ctx.stroke();
    };
    // 结束绘制
    const cloaseDraw = () => {
      // 结束绘制
      ctx.closePath();
      // 移除鼠标移动或手势移动监听器
      window.removeEventListener("mousemove", draw);
    };
    // 创建鼠标/手势按下监听器
    window.addEventListener(mobileStatus ? "touchstart" : "mousedown", init);
    // 创建鼠标/手势 弹起/离开 监听器
    window.addEventListener(mobileStatus ? "touchend" : "mouseup", cloaseDraw);

    // 取消-清空画布
    var cancel = () => {
      // 清空当前画布上的所有绘制内容
      ctx.clearRect(0, 0, config.width, config.height);
    };
    // 保存-将画布内容保存为图片
    var save = () => {

      var imageURL = canvas.toDataURL("image/png"); // 默认是PNG，也可以指定为"image/jpeg"并设置质量
      alert(imageURL);
      // 将图片显示在<img>标签中
      var img = document.getElementById("myImage");
      img.src = imageURL;

      // 将canvas上的内容转成blob流
      canvas.toBlob((blob) => {
        // 获取当前时间并转成字符串，用来当做文件名
        const date = Date.now().toString();
      // 创建一个 a 标签
      var a = document.createElement("a");
      // 设置 a 标签的下载文件名
      a.download = '${date}.png';
      // 设置 a 标签的跳转路径为 文件流地址
      a.href = URL.createObjectURL(blob);
      // 手动触发 a 标签的点击事件
      a.click();
      // 移除 a 标签
      a.remove();
    });
    };
  </script>

  <div id="caokong" class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
    <div class="ui-block-a" style="width:50%;border-radius: 5px;">
      <input type="button" name="commit" id="zc" value="暂存">
    </div>
    <div class="ui-block-b" style="width:50%;border-radius: 5px;">
      <input type="button" name="commit" id="tj" value="提交">
    </div>
  </div>
</div>--%>
</body>
</html>
