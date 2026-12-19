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

  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <style type="text/css">

    body {
      font-size: 16px
    }

    .v-align {
      margin: 0 auto;
      /* 		width: 200px; */
      height: 60px;
      text-align: center;
      line-height: 60px;
      border: 1px solid #ddd;
      color: #fff;

    }

    /*显示待审批数量*/
    .count {
      background-color: #FF0000;
      border-radius: 3px;
      padding: 0 5px;
      margin-left: 5px;
      font-size: 0.8em;
      display: none;
    }

    div {
      cursor: pointer;
    }

    div, h1 {
      text-shadow: none;
    }

    .hand:hover {
      cursor: pointer;
    }

    .click:active {
      filter: alpha(Opacity=80);
      -moz-opacity: 0.5;
      opacity: 0.5;
    }

    /*显示待审批数量*/
    .count {
      background-color: #FF0000;
      border-radius: 10px;
      padding: 0 5px;
      margin-left: 5px;
      font-size: 0.8em;
      display: none;
    }
  </style>
  <script type="text/javascript">
    //防止页面后退
    // 	history.pushState(null, null, document.URL);
    // 	window.addEventListener('popstate', function () {
    // 	    history.pushState(null, null, document.URL);
    // 	});


    $(function () {

      var counter = 0;
      if (window.history && window.history.pushState) {
        $(window).on('popstate', function () {
          window.history.pushState('forward', null, '#');
          window.history.forward(1);
          $("#label").html("第" + (++counter) + "次单击后退按钮。");
        });
      }
      window.history.pushState('forward', null, '#'); //在IE中必须得有这两行
      window.history.forward(1);

      // 获取待审数量
      getBAAuditCount();

      // 如果电脑端打开，则显示返回pc端主页按钮
      var width = document.body.clientWidth;
      var height = document.body.clientHeight;
      if (width > height) {
        $("#mhead").append(
          '<a href="#" onclick="goPcHome()">home</a>'
        );
      }
    });
    // end

    // 跳转
    function forwardTo(role, location) {
      if (role.replace(/\s/g, "") == "") {
        $("#info").popup("open");
      }
      else {
        window.location = location;
      }
    }

    // 查询待审核项的数量
    function getBAAuditCount() {
      $.ajax({
        url : '/oa/rrecord/queryAuditCount',
        type : 'post',
        contentType : 'application/json',
        data : JSON.stringify({'state':0 , 'spr':1}),
        success : function (count) {
          if (count > 0) {
            $('#baspCount').html(count);
            $('#baspCount').show(200);
          }

          // 审批数量大于0显示提示音
          if (count > 0) {
            $("#player")[0].play();
            var date=new Date();
            var year=date.getYear;
            var month=date.getMonth+1;
            var day=date.getDate;
            //document.write(year+'-'+month+'-'+day);
            console.log("提醒一次"+year+'-'+month+'-'+day)
          }
        }
      });
    }
  </script>
</head>
<body>
<form id="contract" data-ajax="false">
  <audio id="player">
  <source src="/oa/audio/dida.mp3"/>该浏览器不支持audio属性
  </audio>
  <div id="mhead" data-role="header" style="background-color:#E9E9E9;color:#000">
    <a href="#" onclick="window.location = '/oa/contract/init'" id="home" data-position-to="window" data-rel="popup"
       data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>

    <h1 style="text-shadow:none;">返利备案模块</h1>
  </div>

  <div style="width:98%;height:100%;margin: 0 auto;border-radius:5px;margin-top:2px;border: 1px #B0B4B9 solid">
    <div style="display: inline;" class="hand">

      <div id="bzcx" class="v-align click" onclick="forwardTo('${role.baC}','/oa/rrecord/initMaintain')" style="background-color:#C3D08B;border-radius: 5px;width: 97%;margin: 0 auto;margin-top:2px;">新增备案</div>
      <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
        <div id="" class="ui-block-a v-align click" style="width:50%;background-color:orange;border-radius: 5px;" onclick="forwardTo('${role.baR}','/oa/rrecord/queryList?state=0&spr=0')">所有待审</div>
        <div id="sptg" class="ui-block-b v-align click" style="width:50%;background-color:blue;border-radius: 5px;"  onclick="forwardTo('${role.baS}','/oa/rrecord/queryList?state=0&spr=1')">备案审批<span id="baspCount" class="count"></span></div>
      </div>
      <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
        <div id="spbg" class="ui-block-a v-align click" style="width:50%;background-color:#F85016;border-radius:5px;"  onclick="forwardTo('${role.baR}','/oa/rrecord/queryList?state=2&spr=0')">审批不过</div>
        <div id="bgsp" class="ui-block-b v-align click" style="width:50%;background-color:green;border-radius: 5px;"  onclick="forwardTo('${role.baR}','/oa/rrecord/queryList?state=1&spr=0')">备案通过</div>
      </div>
    </div>
  </div>

  <div id="footer" data-role="footer" data-position="fixed">
    <div data-role="navbar">
      <ul>
        <li>
          <a href="#" id="user" data-icon="" style="text-align:left;">当前用户：
            <c:choose>
              <c:when test="${empty gate.name}">${gate.username}</c:when>
              <c:otherwise>${gate.name}</c:otherwise>
            </c:choose>
            <c:import url="../common/version.jsp"/>
          </a>
        </li>
      </ul>
    </div>
  </div>

  <div id="info" data-role="popup" data-position-to="window">
    <p id="data" style="color:red">暂未开放(*^▽^*)</p>
  </div>
  <input type="hidden" id="spRole" value="${spRole}">
</form>
</body>
</html>