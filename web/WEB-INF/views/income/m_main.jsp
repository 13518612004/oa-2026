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
      height: 80px;
      text-align: center;
      line-height: 80px;
      border: 1px solid #ddd;
      color: #fff;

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
  </style>
  <script type="text/javascript">
    //防止页面后退
    // 	history.pushState(null, null, document.URL);
    // 	window.addEventListener('popstate', function () {
    // 	    history.pushState(null, null, document.URL);
    // 	});

    $(function () {

// 		if (window.history && window.history.pushState) {
// 			$(window).on('popstate', function () {

// 				// 当点击浏览器的 后退和前进按钮 时才会被触发， 
//         window.history.pushState('forward', null, '#'); 
//         window.history.forward(1);
//         alert("stop!");
//         });
// 		}
// 		window.history.pushState('forward', null, '#');  //在IE中必须得有这两行
// 		window.history.forward(1); 


// 		alert("window.history："+window.history);
// 	    alert("window.history.pushState:"+window.history.pushState);
// 	    if (window.history && window.history.pushState) { alert("第一层");
// 	        $(window).on('popstate', function () {alert("第二层");
// 	           // 当点击浏览器的 后退和前进按钮 时才会被触发， 
// 	            window.history.pushState('forward', null, ''); 
// 	            window.history.forward(1);
// 	        });
// 	    }
// 	//
// 	        window.history.pushState('forward', null, '');  //在IE中必须得有这两行
// 	        window.history.forward(1);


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

      if ($("#bzcx").html() != undefined) {
        // 创建合同
        $("#bzcx").click(function () {
          window.location = "/oa/contract/initBzxc";
        });
      }

      if ($("#sydsp").html() != undefined) {
        // 所有待审批
        $("#sydsp").click(function () { // cstatus=-2仅仅作为标识用
          window.location = "/oa/contract/getHtList?type=2&status=0&cstatus=-2";
        });
      }

      if ($("#htsp").html() != undefined) {
        // 合同审批
        $("#htsp").click(function () {
          window.location = "/oa/contract/getHtList?type=1&status=0&cstatus=0";
        });
      }

      if ($("#bgbg").html() != undefined) {
        // 变更不过
        $("#bgbg").click(function () {
          window.location = "/oa/contract/getHtList?type=2&status=-1&cstatus=1";
        });
      }

      if ($("#bgsp").html() != undefined) {
        // 变更审批
        $("#bgsp").click(function () {
          window.location = "/oa/contract/getHtList?type=1&status=0&cstatus=1";
        });
      }

      if ($("#spbtg").html() != undefined) {
        // 合同不通过
        $("#spbtg").click(function () {
          window.location = "/oa/contract/getHtList?type=2&status=-1&cstatus=0";
        });
      }

      if ($("#httg").html() != undefined) {
        // 合同通过
        $("#httg").click(function () { // status=-2 作为区分用
          window.location = "/oa/contract/getHtList?type=2&status=-2&cstatus=1";
        });
      }

      if ($("#gxkc").html() != undefined) {
        // 查看共享库存
        $("#gxkc").click(function () {
          window.location = "/oa/contract/getGxkc?type=3"; // 查看库存
        });
      }

      if ($("#wdkc").html() != undefined) {
        // 查看权限内我的库存
        $("#wdkc").click(function () {
          window.location = "/oa/contract/getKucun?type=3"; // 查看库存
        });
      }

      if ($("#tcsq").html() != undefined) {
        // 初始提车申请画面
        $("#tcsq").click(function () {
          window.location = "/oa/contract/initApply";
        });
      }

      if ($("#tcsqlb").html() != undefined) {
        // 查看权限内提车申请列表
        $("#tcsqlb").click(function () {
          window.location = "/oa/contract/initTicheList";
        });
      }

      // 查询待审核项的数量
      if ($("#spRole").val()) {
        getFunCount();

        window.setInterval(function() {
          getFunCount();
        }, 10*1000*60);
      }
    });
    // end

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
  </script>
</head>
<body>
<form id="contract" data-ajax="false">
  <audio id="player">
  <source src="/oa/audio/dida.mp3"/>该浏览器不支持audio属性
  </audio>
  <div data-role="header" style="background-color:#3085CB;color:#fff">
    <!-- 		  <a href="#" data-ajax="false" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a> -->
    <h1 style="text-shadow:none;">定单管理系统${result.htsp}</h1>
  </div>
  <div style="width:98%;height:100%;margin: 0 auto;border-radius:5px;margin-top:2px;border: 1px #B0B4B9 solid">
    <div style="display: inline;" class="hand">
      <%--高层和销售、王岩、张龙 --%>
      <c:if test="${(gate.sorce eq 0) or (gate.sorce2 eq 9) or (gate.ord eq 78) or (gate.ord eq 105)}">
        <div id="bzcx" class="v-align click"
             style="background-color:#C3D08B;border-radius: 5px;width: 97%;margin: 0 auto;margin-top:2px;">添加合同
        </div>
      </c:if>

      <%--高层和销售、王岩、李兆远、王洪强、李庆建、孙燕 --%>
      <c:if
        test="${(gate.sorce eq 0) or (gate.sorce2 eq 9) or (gate.ord eq 78) or (gate.ord eq 89) or (gate.ord eq 143) or (gate.ord eq 100) or (gate.ord eq 337)}">
        <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
          <div id="sydsp" class="ui-block-a v-align click" style="width:50%;background-color:orange;border-radius: 5px;">所有待审</div>
          <div id="htsp" class="ui-block-b v-align click" style="width:50%;background-color:blue;border-radius: 5px;">合同审批<span id="htspCount" class="count"></span></div>
        </div>

        <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
          <div id="bgbg" class="ui-block-a v-align click" style="width:50%;background-color:#F85016;border-radius: 5px;">变更不过</div>
          <div id="bgsp" class="ui-block-b v-align click" style="width:50%;background-color:#3D4FFB;border-radius: 5px;">变更审批<span id="bgspCount" class="count"></span></div>
        </div>

        <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
          <div id="spbtg" class="ui-block-a v-align click" style="width:50%;background-color:red;border-radius: 5px;">合同不过</div>
          <div id="httg" class="ui-block-b v-align click" style="width:50%;background-color:green;border-radius: 5px;">合同通过</div>
        </div>
      </c:if>

      <%--高层和销售、王岩、孙燕 --%>
      <c:if test="${(gate.sorce eq 0) or (gate.sorce2 eq 9) or (gate.ord eq 78) or (gate.ord eq 337)}">
        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div id="gxkc" class="ui-block-a v-align click" style="width:50%;background-color:#F8CBAD;border-radius: 5px;">共享库存</div>
            <%--<div id="yckc" class="ui-block-b v-align click" style="width:33%;background-color:#FFB437;border-radius: 5px;">已出库</div>--%>
          <div id="wdkc" class="ui-block-c v-align click" style="width:50%;background-color:#2B9FDE;border-radius: 5px;">我的库存</div>
        </div>
      </c:if>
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
          </a>
        </li>
      </ul>
    </div>
  </div>

  <input type="hidden" id="spRole" value="${spRole}">
</form>
</body>
</html>