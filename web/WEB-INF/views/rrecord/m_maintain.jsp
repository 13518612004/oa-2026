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
  <script type="text/javascript" src="<c:url value='/js/record/record.js'/>"></script>
  <style type="text/css">
    body {
      font-size: 16px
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

    /*文本居中*/
    .tc {
      text-align: center;
    }

    input::-webkit-outer-spin-button,
    input::-webkit-inner-spin-button {
    / / chrome -webkit-appearance: none;
      appearance: none;
      margin: 0;
    }

    input::-webkit-inner-spin-button {
      -webkit-appearance: textfield;
    }

    input[type="number"] {
      -moz-appearance: textfield;
    }

  </style>
  <script type="text/javascript">
    $(function () {

      $('form').on('focus', 'input[type=number]', function (e) {
        $(this).on('mousewheel.disableScroll', function (e) {
          e.preventDefault();
        });
      });

      $('form').on('blur', 'input[type=number]', function (e) {
        $(this).off('mousewheel.disableScroll');
      });

      $("input[type='number']").each(function (i) {
        $(this)[0].addEventListener('DOMMouseScroll', MouseWheel, false);

        function MouseWheel(event) {
          event = event || window.event;
          event.preventDefault();
        }
      });

      // 引入日历盒
      $("#dateBox").DateTimePicker();

      $("#home").click(function () {
        $("body").mLoading();
        window.location = "/oa/contract/init";
      });

      // 提交
      $("#commit").click(function () {

        // 验证必输项不得为空
        var serId = 0;
        var info = "";

        // 公司名称
        if (textIsEmpty("company")) {
          serId++;
          info += spliceInfo(serId, '经销商名称');
        }
        // 常用联系人
        if (textIsEmpty("rperson")) {
          serId++;
          info += spliceInfo(serId, '常用联系人');
        }
        // 联系方式1
        if (textIsEmpty("mobile1")) {
          serId++;
          info += spliceInfo(serId, '联系方式1');
        }
        // 联系方式2
        if (textIsEmpty("mobile2")) {
          serId++;
          info += spliceInfo(serId, '联系方式2');
        }
        // 公司法人
        if (textIsEmpty("legalPerson")) {
          serId++;
          info += spliceInfo(serId, '公司法人');
        }
        // 返利不能为空
        if (textIsEmpty("zcfl") && textIsEmpty("dcfl") && textIsEmpty("szfl")) {
          serId++;
          info += spliceInfo(serId, '返利金额');
        }

        // 显示提示信息
        if (info.length > 0) {
          $("#data").html(info);
          $("#infoP").click();
        }
        else {
          showLoader();
          // 若个人返利不为空，则新增一个空的放最下面
          if ($('[name="personList"]').size() > 0) {
            $('#personDiv').append("<input type='hidden' name='personList'>");
          }

          if ($('#updateFlag').val() == 1) {
            commit2("m_maintain", 'updateRecord')
          }
          else {
            commit2("m_maintain", "createRecord");
          }
        }
      });

      // 公司常用联系人change
      $('#rperson').change(function () {
        var pstr = $('#rperson').find('option:selected').text();
        if (pstr != '请选择') {
          $('#mobile1').val(pstr.split('-')[1]);
          $('#rname').val(pstr.split('-')[0]);
        }
      });

      // 个人联系人change
      $('#bperson').change(function () {
        var pstr = $('#bperson').find('option:selected').text();
        if (pstr != '请选择') {
          $('#bmobile').val(pstr.split('-')[1]);
          $('#bname').val(pstr.split('-')[0]);
        }
      });

      // // 修改返利备案
      // $('#update').click(function () {
      //   // 若个人返利不为空，则新增一个空的放最下面
      //   if ($('[name="personList"]').size() > 0) {
      //     $('#personDiv').append("<input type='hidden' name='personList'>");
      //   }
      //   commit2("m_maintain", 'updateRecord')
      // });
    });
  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="m_maintain" data-ajax="false">
    <div data-role="header" data-position="fixed">
      <a href="#myConfirm" data-position-to="window" data-rel="popup" data-inline="true" onclick="window.location = '/oa/rrecord/initRecordMain'"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>返利备案维护</h1>
      <a href="#" onclick="backTop()" data-position-to="window" data-rel="popup" data-icon="arrow-u" data-inline="true"
         class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
    </div>

    <!-- 提示信息开始 -->
    <div data-role="popup" id="myConfirm" data-dismissible="false" data-transition="slideup" data-overlay-theme="b">
      <div data-role="header"><h1>温馨提示</h1></div>
      <div data-role="main" class="ui-content">
        <h3>您确定要返回主页吗？</h3>
        <p style="color:red;float:right;margin-right:20px">若返回，未保存数据会丢失！ </p>
      </div>
      <div class="ui-grid-a" style="width: 100%">
        <div class="ui-block-a" style="width:50%;text-align:center;">
          <a data-rel="back" class="ui-btn ui-btn-inline ui-corner-all">取消</a>
        </div>
        <div class="ui-block-b" style="width:50%;text-align:center;">
          <a id="home" class="ui-btn ui-btn-inline">确定</a>
        </div>
      </div>
    </div>
    <!-- 提示信息结束 -->

    <a href="#info" id="infoP" data-rel="popup" data-position-to="window" data-role="none"></a>
    <div id="info" data-role="popup">
      <h3>请完善以下数据：</h3>
      <p id="data" style="color:red"></p>
    </div>

    <div data-role="main">
      <c:if test="${not empty msg}">
        <div data-role="content" style="color: red">${msg}</div>
      </c:if>
      <div class="ui-field-contain">

        <c:if test="${not empty rrecordDetail.rno}">
          <label style="width:100%;">备案编号：</label>
          <label style="width:100%;">${rrecordDetail.rno}</label>
        </c:if>
        <label style="width:100%;">销售区域：</label>
        <select id="area" name="area" style="width:80%">
          <c:if test="${not empty ywqy}">
            <c:forEach items="${ywqy}" var="yw">
              <option <c:if test="${fn:substring(yw.aid, 0, 4) eq rrecordDetail.area}">selected </c:if> value="${fn:substring(yw.aid, 0, 4)}">${yw.qy}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;">销售人员：</label>
        <select id="salesUid" name="salesUid">
          <option value="${user.ord}">${user.name}</option>
        </select>

        <div class="ui-grid-a">
          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>经销商名称：</label>
          <div class="ui-block-a" style="width:85%">
            <input type="text" name="companyName" id="companyName" readonly placeholder="点击右侧查询按钮选择客户">
            <%--经销商id--%>
            <input type='hidden' id="company" name="company" value="${rrecordDetail.company}">
          </div>
          <div class="ui-block-b" style="width:15%">
            <a href="#overlayPanel" data-role="button" data-icon="search" data-iconpos="notext"></a>
          </div>
        </div>

        <!-- 客户列表开始 -->
        <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
          <h2>我的客户</h2>
          <div class="ui-filterable">
            <input id="myFilter" data-type="search" placeholder="根据名称搜索..">
          </div>

          <ul data-role="listview" data-filter="true" data-input="#myFilter" data-autodividers="true" data-inset="true">
            <c:forEach items="${requestScope.customers}" var="customer">
              <li>
                <a href="#" onclick="comClick(this);" id="${customer.ord}">${customer.name}</a>
                <%--若公司id相匹配则给经销商名称赋值--%>
                <c:if test="${rrecordDetail.company eq customer.ord}">
                  <script>
                    $(function () {
                      $("#companyName").val('${customer.name}');
                      recordGetPersons(${customer.ord});
                    });
                  </script>
                </c:if>
              </li>
            </c:forEach>
          </ul>
          <c:if test="${empty requestScope.customers}">
            <div>查无资料！<p style="color:red;font-weight:bold;">请到ERP中添加客户信息！</p></div>
          </c:if>
        </div>
        <!-- 客户列表结束-->

        <a href="#mypop" id="showm" style="display:none;" data-rel="popup" data-position-to="#rperson"></a>
        <div data-role="popup" id="mypop" class="ui-content" data-arrow="t">
          <p style="color:red">请选择联系人！</p>
        </div>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>常用联系人： </label>
        <select id="rperson" name="rperson">
          <option value=''>请选择</option>
        </select>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>联系人姓名： </label>
        <input type="text" id="rname" name="rname" value="${rrecordDetail.rname}">
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>联系方式1： </label>
        <%--<input type="text" id="mobile1" name="mobile1" onkeyup="this.value=this.value.replace(/^(0|[1-9][0-9]*)$/,'')">--%>
        <input type="text" id="mobile1" name="mobile1" value="${rrecordDetail.mobile1}">

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>联系方式2： </label>
        <%--onkeyup="this.value= this.value.replace(/^(((\d{3,4}-)?[0-9]{7,8})|(1(3|4|5|6|7|8|9)\d{9}))$/g,'')"--%>
        <input type="text" id="mobile2" name="mobile2" onkeydown="" value="${rrecordDetail.mobile2}">

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>公司法人： </label>
        <input type="text" id="legalPerson" name="legalPerson" value="${rrecordDetail.legalPerson}">

        <c:if test="${not empty rrecordDetail.rrecord}">
          <c:set value="${fn:split(rrecordDetail.rrecord, ',')}" var="myrrecord" />
        </c:if>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>经销商返利：</label>
        <%--新国标返利--%>
        <div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <p style="text-align: right">新标返利：</p>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <input type="text" id="xbfl" name="xbfl" onkeyup="this.value=this.value.replace(/\D|^0/g,'')" onafterpaste="this.value=this.value.replace(/\D|^0/g,'')"
                   placeholder="金额" value="${myrrecord[0]}">
          </div>
        </div>
        <%--板簧车返利--%>
        <div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <p style="text-align: right">板簧车返利：</p>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <input type="text" id="zcfl" name="zcfl" onkeyup="this.value=this.value.replace(/\D|^0/g,'')" onafterpaste="this.value=this.value.replace(/\D|^0/g,'')"
                   placeholder="金额" value="${myrrecord[0]}">
          </div>
        </div>

        <%--单车返利--%>
        <div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <p style="text-align: right">单车返利：</p>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <input type="text" id="dcfl" name="dcfl" onkeyup="this.value=this.value.replace(/\D|^0/g,'')" onafterpaste="this.value=this.value.replace(/\D|^0/g,'')" placeholder="金额"
                   value="${myrrecord[1]}">
          </div>
        </div>

        <%--上装车返利--%>
        <div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <p style="text-align: right">上装返利：</p>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <input type="text" id="szfl" name="szfl" onkeyup="this.value=this.value.replace(/\D|^0/g,'')" onafterpaste="this.value=this.value.replace(/\D|^0/g,'')" placeholder="金额"
                   value='<c:out value="${myrrecord[2]}" default="0"/>'>
          </div>
        </div>

        <%--备注信息--%>
        <label style="margin-top:.8em;width:100%;">备注信息： </label>
        <input type="text" id="remark" name="remark" value="${rrecordDetail.remark}">

        <%--个人备案弹窗模块 开始--%>
        <div data-role="panel" id="addPersonRecord" data-display="push" data-position="right"
             data-position-fixed="true">
          <h2>新增个人备案</h2>
          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>备案人： </label>
          <select id="bperson" name="bperson">
            <option value=''>请选择</option>
          </select>

          <%--个人备案id--%>
          <input class="rrperson" type="hidden" id="bpId" name="bpId">

          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>个人姓名： </label>
          <input class="rrperson" type="text" id="bname" name="bname" maxlength="20">
          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>联系方式： </label>
          <input class="rrperson" type="text" id="bmobile" name="bmobile" maxlength="18">

          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>身份证号： </label>
          <input class="rrperson" type="text" id="idNum" name="idNum" maxlength="18">

          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>账号/微信号： </label>
          <input class="rrperson" type="text" id="bankId" name="bankId" maxlength="50" placeholder="号码+银行名称/微信">

          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>个人返利：</label>
<%--          新标返--%>
          <div class="ui-grid-a">
            <div class="ui-block-a" style="width:45%">
              <p style="text-align: right">新标返利：</p>
            </div>
            <div class="ui-block-b" style="margin-left:5px;width:45%">
              <input class="rrperson" type="text" id="pxbfl" placeholder="金额" maxlength="5">
            </div>
          </div>
          <%--板簧车返利--%>
          <div class="ui-grid-a">
            <div class="ui-block-a" style="width:45%">
              <p style="text-align: right">板簧车返：</p>
            </div>
            <div class="ui-block-b" style="margin-left:5px;width:45%">
              <input class="rrperson" type="text" id="pzcfl" placeholder="金额" maxlength="5">
            </div>
          </div>

          <%--单车返利--%>
          <div class="ui-grid-a">
            <div class="ui-block-a" style="width:45%">
              <p style="text-align: right">单车返利：</p>
            </div>
            <div class="ui-block-b" style="margin-left:5px;width:45%">
              <input class="rrperson" type="text" id="pdcfl" placeholder="金额" maxlength="5">
            </div>
          </div>

          <%--上装车返利--%>
          <div class="ui-grid-a">
            <div class="ui-block-a" style="width:45%">
              <p style="text-align: right">上装返利：</p>
            </div>
            <div class="ui-block-b" style="margin-left:5px;width:45%">
              <input class="rrperson" type="text" id="pszfl" placeholder="金额" maxlength="5" value="0">
            </div>
          </div>

          <div data-role="content">
            <a href="#" data-role="button" id="add" onclick="addPerson()">确认</a>
          </div>
        </div>

        <div id="personDiv" data-role="content">
          <c:if test="${not empty rrecordDetail.rrPersonList}">
            <c:forEach items="${rrecordDetail.rrPersonList}" var="rrPerson">
              <p id="prrPerson${rrPerson.id}" style='padding-left: 1em;border: #B0B4B9 1px solid; border-radius: .3em;width: 99%;margin:0 auto;margin-top: 1em' name='person'>
                备案人：${rrPerson.bname}<br>
                手机号：${rrPerson.bmobile}<br>
                身份证：${rrPerson.idNum}<br>
                账户名：${rrPerson.bankId}<br>
                <c:set var="prrecord" value="${fn:split(rrPerson.rrecord, ',')}"/>
                新标返：<fmt:formatNumber value="${prrecord[0]}" type="currency" /><br>
                整车返：<fmt:formatNumber value="${prrecord[1]}" type="currency" /><br>
                单车返：<fmt:formatNumber value="${prrecord[2]}" type="currency" /><br>
                上装返：<fmt:formatNumber value="${prrecord[3]}" type="currency" /><br>
                <input type='button' id='del${rrPerson.id}' onclick='rrPersonDel(${rrPerson.id})' value='删除'>
                <input type='button' id='updateP${rrPerson.id}' onclick='rrPersonUpdate(${rrPerson.id})' value='修改'>

                <%--个人备案信息json--%>
                <input type='text' id='personJson${rrPerson.id}' name='personList' value='
                      {"bpId":"${rrPerson.id}",
                      "bperson":"${rrPerson.bperson}",
                      "bname":"${rrPerson.bname}",
                      "bmobile":"${rrPerson.bmobile}",
                      "idNum":"${rrPerson.idNum}",
                      "bankId":"${rrPerson.bankId}",
                      "pxbfl":"${prrecord[0]}",
                      "pzcfl":"${prrecord[1]}",
                      "pdcfl":"${prrecord[2]}",
                      "pszfl":"${prrecord[3]}"
                      }'>
              </p>
            </c:forEach>
          </c:if>
        </div>

        <%--新增个人返利--%>
        <div data-role="content">
          <a href="#addPersonRecord" id="addPR" data-role="button" style="margin-top: 1em">添加个人返利</a>
        </div>

        <%--上传图片组件--%>
        <c:import url="../common/uploadImg.jsp"/>
        <%--上传图片组件结束--%>

        <div data-role="content">
          <a href="#" id="commit" style="margin-top: 20px" data-role="button" data-ajax="false">
          <c:choose>
            <c:when test="${param.updateFlag eq 1}">修改备案</c:when>
            <c:otherwise>新增备案</c:otherwise>
          </c:choose>
        </a>
        </div>

        <div style="height:20px;"></div>
      </div>
    </div>

    <%--备案id--%>
    <input type="hidden" id="id" name="id" value="${rrecordDetail.id}">
    <input type="hidden" id="funId" value="${rrecordDetail.id}">
    <input type="hidden" id="updateFlag" value="${param.updateFlag}">
    <div id="dateBox"></div>
  </form>
</div>
</body>
</html>