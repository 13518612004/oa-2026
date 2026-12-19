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
  <link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <style type="text/css">

    body {
      font-size: 16px
    }

    .v-align {
      margin: 0 auto;
      height: 50px;
      text-align: center;
      line-height: 50px;
      border: 1px solid #ddd;
      background-color:#E9E9E9;
      font-weight: bold;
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

    .even {
      background: #E9E9E9;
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

      $("tbody tr:odd").addClass("even");

      // 如果电脑端打开，则显示返回pc端主页按钮
      var width = document.body.clientWidth;
      var height = document.body.clientHeight;
      if (width > height) {
        $("#mhead").append(
          // '<a href="/oa/backHome">home</a>'
          '<a href="#" onclick="goPcHome()" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-arrow-l ui-btn-icon-left">主页</a>'
        );
      }

      // 在审批状态下，查询下级审批人
      if ($('#spr').val() == "1") {

        $.ajax({
          url : "queryCurrentAudits",
          type : "POST",
          data : JSON.stringify({"currentAudit":$('#currentAudit').val()}),
          contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          success : function (result) {

            if (result != '') {

              $("#spId").val(result.spId);
              $("#spOrd").val(result.ord);
              $("#next").val(result.next);

              // 当前审批人状态正常，方显示下级审批人
              if (result.status)

                if (result.end) {

                  $("#xjsp").append(
                    "<option value='1'>审批流程结束</option>"
                  );
                }else
                // 下级审批人
                if (result.listGate.length > 0) {

                  if (result.listGate.length > 1) {
                    $("#xjsp").append(
                      "<option value=''>请选择</option>"
                    );
                  }
                  for (var i = 0; i < result.listGate.length; i++) {
                    $("#xjsp").append(
                      "<option value='" + result.listGate[i].ord + "'>" + result.listGate[i].name + "</option>"
                    );
                  }
                }
              }
              else {
                alert("当前审批人异常，无法审批！");
                $('#commit').hide();
              }

              $("#xjsp").selectmenu('refresh');
          }
        });
      }

      // 选中‘否决’隐藏下级审批人
      $("#spjg2").change(function () {
        if ($("#spjg2").is(":checked")) {
          $('.xjsp').hide(500);
          $('#xjsp').parent().hide(500);
        }
      });

      // 选中‘同意’隐藏下级审批人
      $("#spjg1").change(function () {
        if ($("#spjg1").is(":checked")) {
          $('#xjsp').parent().show(500);
          $('.xjsp').show(500);
        }
      });

      // 合同详情
      $('#commit').click(function () {

        // 验证必输项不得为空
        var serId = 0;
        var info = "";

        // 审批结果
        if (($('input[name=spjg]:checked').val() == null)) {
          serId++;
          info += spliceInfo(serId, '审批结果');
        }
        if (($('input[name=spjg]:checked').val() == 2) && textIsEmpty("remark")) {
          serId++;
          info += spliceInfo(serId, '审批意见');
        }
        if (($('input[name=spjg]:checked').val() == 1) && textIsEmpty("xjsp")) {
          serId++;
          info += spliceInfo(serId, '下级审批人');
        }

        // 显示提示信息
        if (info.length > 0) {
          $("#data").html(info);
          $("#infoP").click();
        }
        else {
          commit2("baView", "baSp");
        }
      });

      // 修改提交
      $('#update').click(function () {
        commit2('baView','queryRrecordForUpdate');
      });
    });
    // end
  </script>
</head>
<body>
<form id="baView" data-ajax="false">
  <audio id="player">
    <source src="/oa/audio/dida.mp3"/>该浏览器不支持audio属性
  </audio>
  <div id="mhead" data-role="header" style="background-color:#E9E9E9;color:#000">
    <c:if test="${not ((gate.sorce eq 7) or (gate.ord eq 482) or (gate.ord eq 487) or (gate.ord eq 124))}">
      <a href="#" onclick="window.location = '/oa/rrecord/initRecordMain'" data-ajax="false"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
    </c:if>
    <h1 style="text-shadow:none;">备案明细</h1>
  </div>

  <c:if test="${not empty requestScope.rrecordDetail}">
    <input type="hidden" id="id" name="id" value="${rrecordDetail.id}">
    <div style="width:98%;height:100%;margin: 0 auto;border-radius:5px;margin-top:2px;border: 1px #B0B4B9 solid">
      <table data-role="table" data-mode="" class="ui-responsive" id="myTable1">
        <tr>
          <td style="width: 40%">备案号:</td>
          <td style="width: 60%">${rrecordDetail.rno}</td>
        </tr>
        <tr>
          <td>销售区域:</td>
          <td>${rrecordDetail.areaName}</td>
        </tr>
        <tr>
          <td>销售经理:</td>
          <td>${rrecordDetail.salesUser}</td>
        </tr>
        <tr>
          <td>经销商:</td>
          <td>${rrecordDetail.companyName}</td>
        </tr>
        <tr>
          <td>公司法人:</td>
          <td>${rrecordDetail.legalPerson}</td>
        </tr>
        <tr>
          <td>常用联系人:</td>
          <td>${rrecordDetail.rname}</td>
        </tr>
        <tr>
          <td>联系方式1:</td>
          <td>${rrecordDetail.mobile1}</td>
        </tr>
        <tr>
          <td>联系方式2:</td>
          <td>${rrecordDetail.mobile2}</td>
        </tr>
        <tr>
          <td>公司返利:</td>
          <c:set var="crrecord" value="${fn:split(rrecordDetail.rrecord, ',')}"/>
          <td>
            新国标：<fmt:formatNumber value="${crrecord[0]}" type="currency"/><br>
            板簧车：<fmt:formatNumber value="${crrecord[1]}" type="currency"/><br>
            单车：<fmt:formatNumber value="${crrecord[2]}" type="currency"/><br>
            上装：<fmt:formatNumber value="${crrecord[3]}" type="currency"/><br>
          </td>
        </tr>
        <tr>
          <td>审批状态：</td>
          <td>
            <c:choose>
              <c:when test="${rrecordDetail.state eq 0}"><span style="color: orange">备案待审</span></c:when>
              <c:when test="${rrecordDetail.state eq 1}"><span style="color: green">备案通过</span></c:when>
              <c:when test="${rrecordDetail.state eq 2}"><span style="color: red">备案不过</span></c:when>
            </c:choose>
          </td>
        </tr>
        <tr>
          <td>备注：</td>
          <td>${rrecordDetail.remark}</td>
        </tr>
        <tr>
          <td>通过时间:</td>
          <td>
            <c:choose>
              <c:when test="${not empty rrecordDetail.throughDate}">
                <fmt:formatDate value="${rrecordDetail.throughDate}" pattern="yyyy-MM-dd HH:mm:ss" />
              </c:when>
              <c:otherwise><span style="color: red">未生成</span></c:otherwise>
            </c:choose>
          </td>
        </tr>
        <tr>
          <td>申请时间:</td>
          <td><fmt:formatDate value="${rrecordDetail.createDate}" pattern="yyyy-MM-dd HH:mm:ss" /></td>
        </tr>
      </table>

      <%--当前审批人--%>
      <input type="hidden" id="currentAudit" value="${rrecordDetail.currentAudit}">
    </div>

    <c:if test="${not empty requestScope.rrecordDetail.rrPersonList}">
      <div data-role="content" style="text-align: center;font-weight: bold;margin: auto;">个人返利信息</div>
      <c:forEach items="${requestScope.rrecordDetail.rrPersonList}" var="rrperson">
        <div style="border: #B0B4B9 1px solid;border-radius: 5px;width: 98%;margin-top: .5em;margin: auto;margin-top: 1em">
          <table data-role="table" data-mode="" class="ui-responsive">
            <tr>
              <td style="width: 40%">个人姓名:</td>
              <td style="width: 60%">${rrperson.bname}</td>
            </tr>
            <tr>
              <td>个人电话:</td>
              <td>${rrperson.bmobile}</td>
            </tr>
            <tr>
              <td>个人账号:</td>
              <td>${rrperson.bankId}</td>
            </tr>
            <tr>
              <td>身份证号:</td>
              <td>${rrperson.idNum}</td>
            </tr>
            <tr>
              <td>个人返利:</td>
              <c:set var="brrecord" value="${fn:split(rrperson.rrecord, ',')}"/>
              <td>
                新国标：<fmt:formatNumber value="${brrecord[0]}" type="currency"/><br>
                板簧车：<fmt:formatNumber value="${brrecord[1]}" type="currency"/><br>
                单车：<fmt:formatNumber value="${brrecord[2]}" type="currency"/><br>
                上装：<fmt:formatNumber value="${brrecord[3]}" type="currency"/><br>
              </td>
            </tr>
          </table>
        </div>
      </c:forEach>
      </c:if>
    </c:if>

  <%--查看图片组件--%>
    <%--返利id--%>
    <input type="hidden" id="funId" value="${requestScope.rrecordDetail.id}">
  <c:import url="../common/showImg.jsp"/>
  <%--查看图片组件结束--%>

  <!-- 审批片段开始 -->
  <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
    <!-- 当前是审批页面 -->
    <c:if test="${param.spr eq 1}">
      <div class="v-align">备案审批</div>
      <label>审批结果：</label>
      <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
        <label style="margin-left:5px;padding: 1px 8px;">
          <input type="radio" style="font-size: 10px" name="spjg" id="spjg1" value="1" val="同意"><span>同意</span></label>
        <label style="margin-left:5px;padding: 1px 8px;">
          <input type="radio" style="font-size: 10px" name="spjg" id="spjg2" value="2" val="否决">
          <span>否决</span>
        </label>
      </fieldset>

      <label>审批意见：</label>
      <textarea rows="1" cols="10" id="remark" name="remark"></textarea>

      <label  class="xjsp">下级审批人：</label>
      <select class="xjsp" id="xjsp" name="xjsp"></select>
      <%--审批功能模块id--%>
      <input type="hidden" id="spId" name="spId">
      <%--当前审批阶段--%>
      <input type="hidden" id="spOrd" name="spOrd">
      <%--下级审批id--%>
      <input type="hidden" id="next" name="next">

      <div style="text-align: center;margin-top:15px;">
        <a href="#" id="commit" data-role="button" data-ajax="false"
           style="margin:auto;background-color:#3388DC;width:25%">提交</a>
      </div>
    </c:if>
    <div class="v-align" style="margin-top:20px">审批记录</div>
    <table data-role="table" data-mode="" class="ui-responsive" id="myTable2" style="margin-top:5px">
      <c:forEach items="${spLogList}" var="spLog">
        <tr>
          <td style="border: 1px solid #DDDDDD">
            <div>
              <div class="ui-grid-a">
                <div class="ui-block-a" style="width:20%">审批:</div>
                <div class="ui-block-b" style="width:80%">${spLog.spUser}</div>
              </div>
              <div class="ui-grid-a">
                <div class="ui-block-a" style="width:20%">阶段:</div>
                <div class="ui-block-b" style="width:80%">${spLog.spName}</div>
              </div>
              <div class="ui-grid-a">
                <div class="ui-block-a" style="width:20%">结果:</div>
                <div class="ui-block-b" style="width:80%">
                  <c:if test="${spLog.spjg eq 1}"><span style="color:green">审批通过</span></c:if>
                  <c:if test="${spLog.spjg eq 2}"><span style="color:red">不通过</span></c:if>
                </div>
              </div>
              <div class="ui-grid-a">
                <div class="ui-block-a" style="width:20%">意见:</div>
                <c:if test="${spLog.spjg eq 1}">
                  <div class="ui-block-b" style="width:80%">${spLog.remark}</div>
                </c:if>
                <c:if test="${spLog.spjg eq 2}">
                  <div class="ui-block-b" style="width:80%;color:red">${spLog.remark}</div>
                </c:if>
              </div>
              <div class="ui-grid-a">
                <div class="ui-block-a" style="width:20%">时间:</div>
                <div class="ui-block-b" style="width:80%"><fmt:formatDate value="${spLog.spDate}" pattern="yyyy-MM-dd HH:mm:ss"/></div>
              </div>
            </div>
          </td>
        </tr>
      </c:forEach>
      <c:if test="${empty spLogList}">
        <tr>
          <td style="color:#f00;">暂无审批记录！</td>
        </tr>
      </c:if>
    </table>
  </div>
  <!-- 审批片段结束-->

  <!-- 页脚b -->
  <div id="footer" data-role="footer" data-position="fixed">
    <div data-role="navbar">
      <ul>
        <li>
          <a href="#overlayPanel" id="sp" data-icon="comment">
            <c:choose>
              <c:when test="${param.spr eq 1}">审批</c:when>
              <c:otherwise>审批记录</c:otherwise>
            </c:choose>
          </a>
        </li>
        <c:if test="${(param.state eq 2) and (rrecordDetail.createUid eq gate.ord) and (role.baU eq gate.ord)}">
          <li>
            <a href="#" id="update" data-icon="gear">修改</a>
            <!-- flag:2 修改 -->
            <input type="hidden" id="updateFlag" name="updateFlag" value="1">
          </li>
        </c:if>
        <li>
          <a href="#" id="back" data-icon="arrow-l" onclick="window.location='queryList?state=${param.state}&spr=${param.spr}'">返回</a>
        </li>
      </ul>
    </div>
  </div>
  <!-- 页脚e -->

  <%--弹窗--%>
  <c:import url="../common/infoWindow.jsp" />
  <input type="hidden" id="state" name="state" value="${param.state}">
  <input type="hidden" id="spr" name="spr" value="${param.spr}">

</form>
</body>
</html>