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
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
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
      border-radius: 3px;
      padding: 0 5px;
      margin-left: 5px;
      font-size: 0.8em;
      display: none;
    }

    .even{background:#E9E9E9;} /*D5EBF9*/

    .htlb:hover{background:#E3F2BB;}
    .htlb {
      cursor:pointer;
      display:inline-block;
      width:100%;
    }
    .htlb:hover{background:#E3F2BB;}
  </style>
  <script type="text/javascript">
    //防止页面后退
    // 	history.pushState(null, null, document.URL);
    // 	window.addEventListener('popstate', function () {
    // 	    history.pushState(null, null, document.URL);
    // 	});

    function getNowFormatDate() {
      var date = new Date();
      var seperator1 = "-";
      var year = date.getFullYear();
      var month = date.getMonth() + 1;
      var strDate = date.getDate();
      if (month >= 1 && month <= 9) {
        month = "0" + month;
      }
      if (strDate >= 0 && strDate <= 9) {
        strDate = "0" + strDate;
      }
      var currentdate = year + seperator1 + month;// + seperator1 + strDate;
      return currentdate;
    }

    $(function () {

      // 隔行变色
      $("tbody tr:even").addClass("even");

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


      if ($("#ystg").html() != undefined) {
        // 预收通过
        $("#ystg").click(function () {
          window.location = "/oa/income/getYsList?status=2";
        });
      }


      // 如果电脑端打开，则显示返回pc端主页按钮
      var width = document.body.clientWidth;
      var height = document.body.clientHeight;
      if (width > height) {
        $("#mhead").append(
          '<a href="#" onclick="goPcHome()" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-arrow-l ui-btn-icon-left">主页</a>'
          // '<a href="/oa/backHome" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>'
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
    function getFunCount() {
      $.ajax({
        url:'/oa/getSpCount',
        type:'post',
        contentType:'aplication/json',
        data:'',
        success : function (result) {
          var htsp = Number(result.htsp);
          var bgsp = Number(result.bgsp);

          $(".count").hide();

          if (htsp > 0) {
            $("#htspCount").html(htsp);
            $("#htspCount").show();
          }
          if (bgsp > 0) {
            $("#bgspCount").html(bgsp);
            $("#bgspCount").show();
          }
          // 审批数量大于0显示提示音
          if ((htsp + bgsp) > 0) {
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

    // 查询备案返利
    function baDetail(rid,currentAudit) {
      $('#id').val(rid);
      // 第一审批人标识
      $('#spFlag').val($('#'+rid+'spFlag').val());
      $('#currentAudit').val(currentAudit);

      showLoader();
      commit2("rrecord", "queryRrecordDetail");
    }
  </script>
</head>
<body>
<form id="rrecord" data-ajax="false">
  <audio id="player">
  <source src="/oa/audio/dida.mp3"/>该浏览器不支持audio属性
  </audio>
  <div id="mhead" data-role="header" style="background-color:#E9E9E9;color:#000">
    <c:if test="${not ((gate.sorce eq 7) or (gate.ord eq 484) or (gate.ord eq 487) or (gate.ord eq 124))}">
      <a href="#" onclick="window.location = '/oa/rrecord/initRecordMain'" id="home" data-position-to="window" data-rel="popup"
         data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
    </c:if>
    <h1 style="text-shadow:none;">
      <c:choose>
      <c:when test="${param.state eq 0 and param.spr eq 0}"><span style="color: orange">备案所有待审</span></c:when>
        <c:when test="${param.state eq 0 and param.spr eq 1}"><span style="color: blue">备案待我审批</span></c:when>
        <c:when test="${param.state eq 1 and param.spr eq 0}"><span style="color: green">备案通过列表</span></c:when>
        <c:when test="${param.state eq 2 and param.spr eq 0}"><span style="color: red">备案不过列表</span></c:when>
      </c:choose>
    </h1>
  </div>
  <div style="width:98%;height:100%;margin: 0 auto;border-radius:5px;margin-top:2px;border: 1px #B0B4B9 solid">
    <div data-role="content" style="display: inline;" class="hand">
      <c:if test="${not empty msg}"><label style="color: red">${msg}</label></c:if>
      <table data-role="table" data-mode="" class="ui-responsive" >
        <c:forEach items="${requestScope.rrecordList}" var="rrecord" varStatus="status">
          <tr>
            <td>
              <div id="${rrecord.id}" class="htlb" onclick="baDetail(${rrecord.id}, ${rrecord.currentAudit})">
                <span>${status.index+1}.备案号：${rrecord.rno}</span>
                <span style="float:right;">${rrecord.salesUser}</span><br>

                <span style="margin-top:1px;margin-left: 1em">${rrecord.companyName}</span>
                <span style="float:right;">${rrecord.areaName}</span>
                <br>
                <span style="margin-left: 1em">审批状态：
                  <c:choose>
                    <c:when test="${rrecord.state eq 0}"><span style="color: orange">备案待审</span></c:when>
                    <c:when test="${rrecord.state eq 1}"><span style="color: green">审批通过</span></c:when>
                    <c:when test="${rrecord.state eq 2}"><span style="color: red">审批不过</span></c:when>
                  </c:choose>
                </span>
                <c:if test="${rrecord.state eq 0}">
                  <span style="float: right">审批人：<span style="color: blue">
                    <c:choose>
                      <c:when test="${not empty rrecord.auditName}">${rrecord.auditName}</c:when>
                      <c:otherwise>${requestScope.cssprBA}<input type="hidden" id="${rrecord.id}spFlag" value="BA.DYSPR"></c:otherwise>
                    </c:choose>
                  </span>
                </c:if>
              </div>
            </td>
          </tr>
        </c:forEach>
      </table>
      
      <c:if test="${empty requestScope.rrecordList}"><label style="color:#f00;">查无资料！</label></c:if>
    </div>
  </div>


  <%--footer --%>
  <c:if test="${not ((gate.sorce eq 7) or (gate.ord eq 482) or (gate.ord eq 487) or (gate.ord eq 124))}">
    <div id="footer" data-role="footer" data-position="fixed">
      <div data-role="navbar">
        <ul>
          <li>
            <%--顶端--%>
            <a href="#" onclick="backTop()" data-icon="arrow-u"></a>
          </li>
          <li>
            <%--主页--%>
            <a href="#" onclick="window.location='/oa/rrecord/initRecordMain'" data-icon="home"></a>
          </li>
        </ul>
      </div>
    </div>
  </c:if>

  <%--备案id--%>
  <input type="hidden" id="id" name="id">
  <%--当前审批人--%>
  <input type="hidden" id="currentAudit" name="currentAudit">
  <%--第一审核人标识--%>
  <input type="hidden" id="spFlag" name="spFlag">
  <%--查询返回标识--%>
  <input type="hidden" id="state" name="state" value="${param.state}">
  <input type="hidden" id="spr" name="spr" value="${param.spr}">
</form>
</body>
</html>