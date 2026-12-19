<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>首达汽车企业管理</title>
  <%--<link rel="stylesheet" href="//apps.bdimg.com/libs/jqueryui/1.10.4/css/jquery-ui.min.css">--%>
  <%--<link rel="stylesheet" href="http://jqueryui.com/resources/demos/style.css">--%>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/m_table.css'/>" type="text/css">
  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>

  <%--<script src="//apps.bdimg.com/libs/jqueryui/1.10.4/jquery-ui.min.js"></script>--%>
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

    function calcDeliveryDate() {
      $.ajax({
        url : '/oa/contract/deliveryDate',
        type : 'post',
        contentType : 'application/json',
        // data : JSON.stringify({'state':0 , 'spr':1}),
        success : function (date) {
          // alert(JSON.stringify(date));
          // console.log(JSON.stringify(date));
          if (date.length > 0) {
            $('#tab tbody').remove();
            var detail = '<tbody>';

            for(var item in date) {
              detail += '<tr">'
                  +'<td>'+date[item].ccrqStr+'</td>'
                  +'<td>'+date[item].rate+'</td></tr>';
            }
            // var tab = '<table style="width: 100%;"><thead><tr style="background-color: #5b6b82;font-weight: bold;text-align: center;color: #fff"><td>交付日期</td><td>剩余产能</td></tr></thead>' + detail+
            //     '</table>';

            detail += '</tbody>';
            $('#tab').append(detail);

            $('#deliery').popup("open");
          }


        }
      });
    }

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
    /* // 创建一个函数，用来显示弹窗
     function showAlert() {
     // 调用JQuery Mobile的弹窗方法
       $.mobile.showPageLoadingMsg("a", "弹窗已弹出...");
     }*/

    $(function () {
      if (${empty flag}) {
        $.ajax({
          type: "post",
          url: "updateLogInfo",
          contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          data: JSON.stringify({bs: bshenniu.encode('ord:${gate.ord}')}),
          dataType: "json",
          success: function (data) {
            if (data != 200) {
              alert('更新登录异常！'+data);
            }
          }
        });

        var data = $('#loginfo').val();
        if (data.length > 0) {
          if (isJSON(data)) {
            data = JSON.parse(data);
            var str = "上次登录信息:\n\n"
                + "登录IP：" + data.ip + "\n"
                + "运营商：" + data.isp + "\n"
                + "地址：" + data.addr + "\n"
                + "时间：" + data.log;
            // alert(str);
            // $('#infoStr').html(str);
            $('#logInfo').append(
                '<p>IP：'+data.ip+'</p>'
                +'<p>网络：'+data.isp+'</p>'
                +'<p>地址：'+data.addr+'</p>'
                +'<p>时间：'+data.log+'</p>'
                // +'<a href="#" data-role="button" style="textalign:center;" data-inline="true" data-rel="back" data-theme="c">确定</a>'
            );
            $('#mDialog').popup("open");
            console.log("ddd")
          } else {
            alert('获取上次登录异常！');
          }
        }
      }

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
          // if (getNowFormatDate() == '2020-04') {
          //   alert("5月2日下午培训完后开始提报合同！");
          //   return;
          // }
          window.location = "/oa/contract/initBzxc";
        });
      }

      if ($("#sydsp").html() != undefined) {
        // 所有待审批
        $("#sydsp").click(function () { // cstatus=-2仅仅作为标识用
          window.location = "/oa/contract/getHtList?type=2&status=0&cstatus=-2&version=-1";
        });
      }

      if ($("#htsp").html() != undefined) {
        // 合同审批
        $("#htsp").click(function () {
          window.location = "/oa/contract/getHtList?type=1&status=0&cstatus=0&version=-1";
        });
      }

      if ($("#bgbg").html() != undefined) {
        // 变更不过
        $("#bgbg").click(function () {
          window.location = "/oa/contract/getHtList?type=2&status=-1&cstatus=1&version=-1";
        });
      }

      if ($("#bgsp").html() != undefined) {
        // 变更审批
        $("#bgsp").click(function () {
          window.location = "/oa/contract/getHtList?type=1&status=0&cstatus=1&version=-1";
        });
      }

      if ($("#spbtg").html() != undefined) {
        // 合同不通过
        $("#spbtg").click(function () {
          window.location = "/oa/contract/getHtList?type=2&status=-1&cstatus=0&version=-1";
        });
      }

      if ($("#httg").html() != undefined) {
        // 合同通过
        $("#httg").click(function () { // status=-2 作为区分用
          window.location = "/oa/contract/getHtList?type=2&status=-2&cstatus=1&version=-1";
        });
      }

      if ($("#httg1").html() != undefined) {
        // 合同通过
        $("#httg1").click(function () { // status=-2 作为区分用
          window.location = "/oa/contract/getHtList?type=2&status=-2&cstatus=1&version=-1";
        });
      }
      // 240429 add
      if ($("#bgjl").html() != undefined) {
        // 变更记录
        $("#bgjl").click(function () { // status=-3 不作为查询条件
          window.location = "/oa/contract/getHtList?type=2&status=1&cstatus=1&version=1";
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

      if ($("#ystb").html() != undefined) {
        // 查看权限内提车申请列表
        $("#ystb").click(function () {
          if ('${role.ysC}' == '') {
            roleMsg();
            return;
          }
          window.location = "/oa/income/initYs";
        });
      }

      if ($("#ysds").html() != undefined) {
        // 预收待审
        $("#ysds").click(function () {
          window.location = "/oa/income/getYsList?status=1";
        });
      }

      if ($("#ysbg").html() != undefined) {
        // 预收不过
        $("#ysbg").click(function () {
          window.location = "/oa/income/getYsList?status=3";
        });
      }

      if ($("#ystg").html() != undefined) {
        // 预收通过
        $("#ystg").click(function () {
          window.location = "/oa/income/getYsList?status=2";
        });
      }

      // 获取备案待审数量
      if ($("#baSRole").val() != '') {
        mgetBAAuditCount();

        window.setInterval(function() {
          mgetBAAuditCount();
        }, 10*1000*60);
      }


      // 查询待审核项的数量
      if ($("#spRole").val()) {
        getFunCount();

        window.setInterval(function() {
          getFunCount();
        }, 10*1000*60);
      }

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
        showLoader();
        window.location = location;
      }
      // window.location = location;
    }

    function postTo(role, url) {
      if (role.replace(/\s/g, "") == "") {
        $("#info").popup("open");
      }
      else {
        showLoader();
        commit2("contract", url)
      }
      // window.location = location;
    }

    // 获取备案待审数量
    function mgetBAAuditCount() {
      $.ajax({
        url : '/oa/rrecord/queryAuditCount',
        type : 'post',
        contentType : 'application/json',
        data : JSON.stringify({'state':0 , 'spr':1}),
        success : function (count) {
          $('#baspCount').hide();
          if (count > 0) {
            $('#baspCount').html(count);
            $('#baspCount').show(200);
            $("#player")[0].play();
          }
        }
      });
    }

    // 获取备案待审数量
    function getInvoiceSpCount() {
      $.ajax({
        url : '/oa/contract/queryInvoiceSpCount',
        type : 'post',
        contentType : 'application/json',
        data : '',
        success : function (count) {
          $('#kpspCount').hide();
          if (count > 0) {
            $('#kpspCount').html(count);
            $('#kpspCount').show(200);
            $("#player")[0].play();
          }
        }
      });
    }

    // 获取备案待审数量
    if ("${role.invoiceS}" != '') {
      getInvoiceSpCount();

      window.setInterval(function() {
        getInvoiceSpCount();
      }, 10*1000*60);
    }

    // 查询待审核项的数量
    function getFunCount() {
      $.ajax({
        url:'/oa/getSpCount',
        type:'post',
        contentType:'application/json',
        data:'',
        success : function (result) {
          var htsp = Number(result.htsp);
          var bgsp = Number(result.bgsp);

          $("#htspCount").hide();
          $("#bgspCount").hide();

          if (htsp > 0) {
            $("#htspCount").html(htsp);
            $("#htspCount").show(200);
          }
          if (bgsp > 0) {
            $("#bgspCount").html(bgsp);
            $("#bgspCount").show(200);
          }
          // 审批数量大于0显示提示音
          if ((htsp + bgsp) > 0) {
            $("#player")[0].play();
          }
        }
      });
    }

    // function playMusic() {
    //   var player = $("#player")[0];
    //   /*jquery对象转换成js对象*/
    //   if (player.paused) { /*如果已经暂停*/
    //     player.play();
    //     /*播放*/
    //   } else {
    //     player.pause();
    //     /*暂停*/
    //   }
    // }


    // window.location = "/oa/backHome";

  </script>
</head>
<body>
<form id="contract" data-ajax="false">
  <audio id="player">
    <source src="/oa/audio/dida.mp3"/>该浏览器不支持audio属性
  </audio>
  <div id="mhead" data-role="header" style="background-color:#3085CB;color:#fff">
    <!-- 		  <a href="#" data-ajax="false" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a> -->
    <h1 style="text-shadow:none;">企业管理系统${result.htsp}</h1>
  </div>

  <div data-role="popup" id="mDialog" data-overlay-theme="a" data-theme="a" style="max-width:400px;" class="ui-corner-all" data-history="false">
    <div data-role="header" data-theme="a" class="ui-corner-top">
      <h1>上次登录信息</h1>
    </div>
    <div id="logInfo" data-role="content" data-theme="d" class="ui-corner-bottom ui-content">
    </div>
  </div>

  <div data-role="popup" id="deliery" data-overlay-theme="a" data-theme="a" style="max-width:400px;" class="ui-corner-all" data-history="false">
    <div data-role="header" data-theme="a" class="ui-corner-top">

    </div>
    <div id="deliveryInfo" data-role="content" data-theme="d" class="ui-corner-bottom ui-content">
      <table id="tab" style="width: 100%;"><thead><tr style="background-color: #5b6b82;font-weight: bold;text-align: center;color: #fff"><td>交付日期</td><td>剩余产能</td></tr></thead>
      </table>
      <h4>
        每日产能：7台</br>
        基础工期：13天(当天排满往后排)</br>
        占用产能：1.0(常规车型)</br>
        占用产能：1.5(侧翻/后翻车型)</br>
        占用产能：2.0(外贸低平板车型)
      </h4>
    </div>
  </div>

  <!-- 提示信息开始 -->
  <%--  <div data-role="popup" id="myConfirm"  data-position-to="window" data-transition="fade">--%>
  <%--    <div data-role="header"><h1>上次登录</h1></div>--%>
  <%--    <div data-role="main" class="ui-content">--%>
  <%--      <p style="color:red;margin-left:20px">登录IP：<span id="ip"></span></p>--%>
  <%--      <p style="color:red;margin-left:20px">运营商：<span id="isp"></span></p>--%>
  <%--      <p style="color:red;margin-left:20px">登录地址：<span id="addr"></span></p>--%>
  <%--      <p style="color:red;margin-left:20px">登录时间：<span id="log"></span></p>--%>
  <%--    </div>--%>
  <%--    <div class="ui-grid-a" style="width: 100%;text-align: center">--%>
  <%--        <a data-rel="back" class="ui-btn ui-btn-inline ui-corner-all">已知悉</a>--%>
  <%--    </div>--%>
  <%--  </div>--%>

  <div style="width:98%;height:100%;margin: 0 auto;border-radius:5px;margin-top:2px;border: 1px #B0B4B9 solid">
    <div style="display: inline;" class="hand">
      <%--高层、张龙105、
        王岩78, 邱丽569 公晴765 乔金晴743
        王亮766  高洪伟768 徐翠777
        王家磊654 马中元697 赵庆698  徐军704 刘梦媛714 魏加斌745 牛中华727  孙哲725 李文玉710 胡家亮796 李拾非742 张胜753 公文764
       --%>
      <c:if test="${(gate.sorce eq 0) or (gate.ord eq 105)
        or (gate.ord eq 78) or (gate.ord eq 569) or (gate.ord eq 765) or (gate.ord eq 743)
        or (gate.ord eq 766) or (gate.ord eq 768) or (gate.ord eq 777)
        or (gate.ord eq 654) or (gate.ord eq 697) or (gate.ord eq 698) or (gate.ord eq 704) or (gate.ord eq 714) or (gate.ord eq 745)
        or (gate.ord eq 727) or (gate.ord eq 725) or (gate.ord eq 710) or (gate.ord eq 796) or (gate.ord eq 742)or (gate.ord eq 753) or (gate.ord eq 764)}">
        <c:choose>
          <c:when test="${not empty role.xsrb}">
            <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
              <div class="ui-block-a v-align click" style="width:33%;background-color:royalblue;border-radius: 5px;" onclick="forwardTo('${role.baR}', '/oa/rrecord/initRecordMain')">备案返利<span id="baspCount" class="count"></span></div>
              <div class="ui-block-b v-align click" style="width:33%;background-color:#25a6e1;border-radius: 5px;" onclick="calcDeliveryDate()">工期查询</div>
              <div class="ui-block-c v-align click" style="width:33%;background-color:#A7241A;border-radius: 5px;" onclick="forwardTo('${role.xsrb}', '/oa/contract/initContDays')">销售战报</div>
            </div>
          </c:when>
          <c:otherwise>
            <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
              <div class="ui-block-a v-align click" style="width:49%;background-color:royalblue;border-radius: 5px;" onclick="forwardTo('${role.baR}', '/oa/rrecord/initRecordMain')">备案返利<span id="baspCount" class="count"></span></div>
              <div class="ui-block-b v-align click" style="width:50%;background-color:#25a6e1;border-radius: 5px;" onclick="calcDeliveryDate()">工期查询</div>
            </div>
          </c:otherwise>
        </c:choose>

        <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
          <div id="bzcx" class="ui-block-a v-align click" style="width:16.6%;background-color:#C3D08B;border-radius: 5px;">常规</div>
          <div id="wxht" onclick="forwardTo('${role.ysC}', '/oa/contract/initWxMaintain')" class="ui-block-d v-align click" style="width:16.6%;background-color:#C3D08B;border-radius: 5px;">维修</div>
          <div id="gjht" onclick="forwardTo('${role.ysC}', '/oa/contract/initGjMaintain')" class="ui-block-c v-align click" style="width:16.6%;background-color:#C3D08B;border-radius: 5px;">骨架</div>
          <div id="cfht" onclick="forwardTo('${role.ysC}', '/oa/contract/initCfMaintain')" class="ui-block-c v-align click" style="width:16.6%;background-color:#C3D08B;border-radius: 5px;">侧翻</div>
          <div id="dpbht" onclick="forwardTo('${role.ysC}', '/oa/contract/initDpbMaintain')" class="ui-block-c v-align click" style="width:16.6%;background-color:#C3D08B;border-radius: 5px;">低平板</div>
          <div id="dcht" onclick="forwardTo('${role.ysC}', '/oa/contract/initDcMaintain')" class="ui-block-b v-align click" style="width:16.6%;background-color:#C3D08B;border-radius: 5px;">单车</div>
        </div>
      </c:if>

      <%--
        高层、张龙105、李兆远89 王立彬749 石钰656
        王岩78  邱丽569 公晴765 乔金晴743
        王家磊654 马文博741(审核外贸) 马中元697 赵庆698 徐军704
        刘梦媛714 魏加斌745 牛中华727  孙哲725 李文玉710 胡家亮796 李拾非742 张胜753 公文764
        王亮766  高洪伟768 徐翠	777
      --%>
      <c:if
          test="${(gate.sorce eq 0) or (gate.ord eq 105) or (gate.ord eq 89) or (gate.ord eq 749) or (gate.ord eq 656)
        or (gate.ord eq 78) or (gate.ord eq 569) or (gate.ord eq 765)  or (gate.ord eq 743)
        or (gate.ord eq 654) or (gate.ord eq 741) or (gate.ord eq 697) or (gate.ord eq 698) or (gate.ord eq 704)
        or (gate.ord eq 714) or (gate.ord eq 745) or (gate.ord eq 727) or (gate.ord eq 725) or (gate.ord eq 710) or (gate.ord eq 796) or (gate.ord eq 742) or (gate.ord eq 753) or (gate.ord eq 764)
        or (gate.ord eq 766) or (gate.ord eq 768) or (gate.ord eq 777) }">
        <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
          <div id="sydsp" class="ui-block-a v-align click" style="width:50%;background-color:orange;border-radius: 5px;">所有待审</div>
          <div id="htsp" class="ui-block-b v-align click" style="width:50%;background-color:blue;border-radius: 5px;">合同审批<span id="htspCount" class="count"></span></div>
        </div>

        <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
            <%--<div id="bgbg" class="ui-block-a v-align click" style="width:50%;background-color:#F85016;border-radius: 5px;">变更不过</div>--%>
          <div class="ui-block-a v-align" style="width:50%;border-radius: 5px;">
            <div id="bgbg" class="ui-block-a v-align click" style="width:50%;background-color:#F85016;border-radius: 5px;">变更不过</div>
            <div id="spbtg" class="ui-block-b v-align click" style="width:50%;background-color:#F85016;border-radius: 5px;">合同不过</div>
          </div>
          <div id="bgsp" class="ui-block-b v-align click" style="width:50%;background-color:#3D4FFB;border-radius: 5px;">变更审批<span id="bgspCount" class="count"></span></div>
        </div>

        <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
            <%--<div id="spbtg" class="ui-block-a v-align click" style="width:50%;background-color:red;border-radius: 5px;">合同不过</div>--%>
          <div id="bgjl" class="ui-block-a v-align click" style="width:50%;background-color: #2b9fde;border-radius: 5px;">变更记录</div>
          <div id="httg" class="ui-block-b v-align click" style="width:50%;background-color:green;border-radius: 5px;">合同通过</div>
        </div>
      </c:if>

      <%--高层、张龙105、
        王岩78 邱丽569 公晴765 乔金晴743
        王亮766  高洪伟768
        王家磊654 马中元697 赵庆698 徐军704 刘梦媛714 魏加斌745
        牛中华727 孙哲725 李文玉710 胡家亮796 李拾非742 张胜753 公文764 徐翠	777
       --%>
      <c:if test="${(gate.sorce eq 0) or (gate.ord eq 105)
        or (gate.ord eq 78) or (gate.ord eq 569) or (gate.ord eq 765)  or (gate.ord eq 743)
        or (gate.ord eq 766) or (gate.ord eq 768)
        or (gate.ord eq 654) or (gate.ord eq 697) or (gate.ord eq 698) or (gate.ord eq 704) or (gate.ord eq 714) or (gate.ord eq 745)
        or (gate.ord eq 727) or (gate.ord eq 725) or (gate.ord eq 710) or (gate.ord eq 796) or (gate.ord eq 742)or (gate.ord eq 753) or (gate.ord eq 764) or (gate.ord eq 777)}">
        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div id="gxkc" class="ui-block-a v-align click" style="width:50%;background-color:#F8CBAD;border-radius: 5px;">共享库存</div>
            <%--<div id="yckc" class="ui-block-b v-align click" style="width:33%;background-color:#FFB437;border-radius: 5px;">已出库</div>--%>
          <div id="wdkc" class="ui-block-c v-align click" style="width:50%;background-color:#2B9FDE;border-radius: 5px;">我的库存</div>
        </div>


        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div class="ui-block-a v-align click" onclick="forwardTo('${role.invoiceR}', '/oa/contract/queryInvoiceList/2')" style="width:33%;background-color:#f85016;border-radius: 5px;">开票不过</div>
          <div class="ui-block-b v-align click" onclick="forwardTo('${role.invoiceR}', '/oa/contract/queryInvoiceList/0')" style="width:33%;background-color:orange;border-radius: 5px;">开票待审<span id="kpspCount" class="count"></span></div>
          <div class="ui-block-c v-align click" onclick="forwardTo('${role.invoiceR}', '/oa/contract/queryInvoiceList/1')" style="width:34%;background-color:#008000;border-radius: 5px;">开票通过</div>
        </div>


        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div class="ui-block-a v-align click" onclick="forwardTo('${role.txR}', '/oa/contract/querySurrenderList/1')" style="width:33%;background-color:#008000;border-radius: 5px;">投降通过</div>
          <div class="ui-block-b v-align click" onclick="forwardTo('${role.txR}', '/oa/contract/querySurrenderList/0')" style="width:33%;background-color:orange;border-radius: 5px;">投降待审</div>
          <div class="ui-block-c v-align click" onclick="forwardTo('${role.txR}', '/oa/contract/querySurrenderList/2')" style="width:34%;background-color:#0000FF;border-radius: 5px;">投降我审</div>
        </div>

        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div id="ystb" class="ui-block-a v-align click" onclick="forwardTo('${role.ysC}', '/oa/income/initYs')" style="width:50%;background-color:#C3D08B;border-radius: 5px;">预收提报</div>
          <div id="ysds" class="ui-block-c v-align click" onclick="forwardTo('${role.ysR}', '/oa/income/getYsList?status=1')" style="width:50%;background-color:#0000FF;border-radius: 5px;">预收待审</div>
        </div>
        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div class="ui-block-a v-align click" onclick="forwardTo('${role.ysR}', '/oa/income/getYsList?status=3')" style="width:50%;background-color:#F85016;border-radius: 5px;">预收不过</div>
          <div class="ui-block-c v-align click" onclick="forwardTo('${role.ysR}', '/oa/income/getYsList?status=2')" style="width:50%;background-color:#008000;border-radius: 5px;">预收通过</div>
        </div>

        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div class="ui-block-a v-align click" onclick="forwardTo('${role.tcC}', '/oa/contract/initSqSwitch')" style="width:50%;background-color:#C3D08B;border-radius: 5px;">调车申请</div>
          <div class="ui-block-c v-align click" onclick="forwardTo('${role.tcR}', '/oa/contract/getSwitchList?status=1')" style="width:50%;background-color:#0000FF;border-radius: 5px;">调车待审</div>
        </div>

        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto; margin-bottom: 5px;margin-top:2px">
          <div class="ui-block-a v-align click" onclick="forwardTo('${role.tcR}', '/oa/contract/getSwitchList?status=-1')" style="width:50%;background-color:#F85016;border-radius: 5px;">调车不过</div>
          <div class="ui-block-c v-align click" onclick="forwardTo('${role.tcR}', '/oa/contract/getSwitchList?status=2')" style="width:50%;background-color:#008000;border-radius: 5px;">调车通过</div>
        </div>
      </c:if>

      <%--财务查看内容--%>
      <c:if test="${gate.sorce eq 7}">
        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div class="ui-block-a v-align click" onclick="forwardTo('${role.ysC}', '/oa/income/initYs')" style="width:50%;background-color:#C3D08B;border-radius: 5px;">预收提报</div>
          <div class="ui-block-c v-align click" onclick="forwardTo('${role.ysR}', '/oa/income/getYsList?status=1')" style="width:50%;background-color:#0000FF;border-radius: 5px;">预收待审</div>
        </div>
        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div class="ui-block-a v-align click" onclick="forwardTo('${role.ysR}', '/oa/income/getYsList?status=3')" style="width:50%;background-color:#F85016;border-radius: 5px;">预收不过</div>
          <div class="ui-block-c v-align click" onclick="forwardTo('${role.ysR}', '/oa/income/getYsList?status=2')" style="width:50%;background-color:#008000;border-radius: 5px;">预收通过</div>
        </div>

        <div class="ui-grid-a hand" style="width: 97%;margin: 0 auto;margin-top:2px">
            <%--    <div id="spbtg" class="ui-block-a v-align click" style="width:50%;background-color:red;border-radius: 5px;">合同不过</div>--%>
          <div id="httg" class="ui-block-b v-align click" style="width:100%;background-color:green;border-radius: 5px;">合同通过</div>
        </div>

        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div class="ui-block-a v-align click" onclick="forwardTo('${role.invoiceR}', '/oa/contract/queryInvoiceList/2')" style="width:33%;background-color:#f85016;border-radius: 5px;">开票不过</div>
          <div class="ui-block-b v-align click" onclick="forwardTo('${role.invoiceR}', '/oa/contract/queryInvoiceList/0')" style="width:33%;background-color:orange;border-radius: 5px;">开票待审<span id="kpspCount" class="count"></span></div>
          <div class="ui-block-c v-align click" onclick="forwardTo('${role.invoiceR}', '/oa/contract/queryInvoiceList/1')" style="width:34%;background-color:#008000;border-radius: 5px;">开票通过</div>
        </div>


        <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div class="ui-block-a v-align click" onclick="forwardTo('${role.txR}', '/oa/contract/querySurrenderList/1')" style="width:33%;background-color:#008000;border-radius: 5px;">投降列表</div>
          <div class="ui-block-b v-align click" onclick="forwardTo('${role.txR}', '/oa/contract/querySurrenderList/0')" style="width:33%;background-color:orange;border-radius: 5px;">投降待审</div>
          <div class="ui-block-c v-align click" onclick="forwardTo('${role.txR}', '/oa/contract/querySurrenderList/2')" style="width:34%;background-color:#0000FF;border-radius: 5px;">投降我审</div>
        </div>

      </c:if>

      <%--        出库模块--%>
      <c:if test="${not empty role.ckC}">
        <div class="ui-grid-a" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
          <div class="ui-block-a v-align click" onclick="forwardTo('${role.ckC}', '/oa/depot/initkuout')" style="width:50%;background-color:#C3D08B;border-radius: 5px;">出库申请</div>
          <div class="ui-block-c v-align click" onclick="postTo('${role.ckR}', '/oa/depot/queryKuoutList')" style="width:50%;background-color:#0000FF;border-radius: 5px;">出库待审</div>
        </div>
        <input type="hidden" name="complete1" value="1">
        <input type="hidden" name="status" value="4">
        <input type="hidden" name="del" value="1">
      </c:if>
    </div>

    <%--王冉494  王兆鹏755--%>
    <c:if test="${(gate.ord eq 494) or (gate.ord eq 755)}">
      <div id="httg" class="ui-block-b v-align click" style="width:100%;background-color:green;border-radius: 5px;">合同通过</div>
    </c:if>
  </div>

  <%--高层和销售、王岩--%>
  <%--      <c:if test="${(gate.sorce eq 0) or (gate.sorce2 eq 9) or (gate.ord eq 78)}">
          <div class="ui-grid-a hand" style="width: 97%; margin: 0 auto;margin-bottom: 5px;margin-top:2px">
            <div id="tcsq" class="ui-block-a v-align click" style="width:50%;background-color:#C3D08B;border-radius: 5px;">提车申请</div>
            <div id="tcsqlb" class="ui-block-c v-align click" style="width:50%;background-color:#0000FF;border-radius: 5px;">提车申请列表</div>
          </div>
        </c:if>
      </div>--%>

  <div id="footer" data-role="footer" data-position="fixed">
    <div data-role="navbar">
      <ul>
        <li>
          <a href="#" id="user" data-icon="" style="text-align:left;">当前用户：
            <c:choose>
              <c:when test="${empty gate.name}">${gate.username}</c:when>
              <c:otherwise>${gate.name}</c:otherwise>
            </c:choose>
            <%--<span style="float: right">v4.5.2(20210516)</span>--%>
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
  <input type="hidden" id="baSRole" value="${role.baS}">
  <input type="hidden" id="loginfo" value='${gate.loginfo}'>

  <%--<div id="progressbar"></div>--%>
  <%--<label for="slider-fill">Slider with fill and step of 50:</label>--%>
  <%--<input type="range" name="slider-fill" id="slider-fill" value="20" min="0" max="100" step="1" data-mini="true" data-highlight="true" readonly>--%>
  <%--<input >--%>
</form>
</body>
</html>