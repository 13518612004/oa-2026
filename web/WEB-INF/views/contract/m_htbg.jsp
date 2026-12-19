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
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>

  <style type="text/css">
    body {
      font-size: 16px
    }

    .even {
      background: #E9E9E9;
    }

    .odd {
      background: #FFFFEE;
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

      // 去掉number滚动事件
      $("input[type='number']").each(function (i) {
        $(this)[0].addEventListener('DOMMouseScroll', MouseWheel, false);

        function MouseWheel(event) {
          event = event || window.event;
          event.preventDefault();
        }
      });

      // 修改时提示
      if ($("#flag").val() == 2) {
        $('body,html').animate({scrollTop: $('#bz').offset().top}, 200);
        // 提示信息
        setTimeout('$("#showMsg").click()', 500);
      }

      $("tbody tr:even").addClass("even");

      $("#home").click(function () {
        window.location = "init";
      });

      $("#toTop").click(function () {
        backTop();
      });

      // 给备注字段赋值
      $("#bz").val($.trim($("#bz").val()));
      $("#bgxz").val($.trim($("#bgxz").val()));
      $("#bgqtjl").val($.trim($("#bgqtjl").val()));

      // 光标移动到最后
      $.fn.selectRange = function (start, end) {
        return this.each(function () {
          if (this.setSelectionRange) {
            this.focus();
            this.setSelectionRange(start, end);
          } else if (this.createTextRange) {
            var range = this.createTextRange();
            range.collapse(true);
            range.moveEnd('character', end);
            range.moveStart('character', start);
            range.select();
          }
        });
      };

      var ser = 2;
      // 动态添加备注信息
      $("#addBz").click(function () {
        $("#qtxz").append(
          '<div class="ui-grid-a">' +
          '<div class="ui-block-a" style="width: 73%">' +
          '<textarea rows="1" cols="50" id="bz' + ser + '" name="bzList"></textarea>' +
          '</div>' +
          '<div class="ui-block-b" style="width:25%;float:right">' +
          '<input type="number" id="cprice' + ser + '" name="cpriceList" class="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">' +
          '</div>' +
          '</div>'
        ).trigger("create");
        // 文字后焦点
        // $("#bz" + ser).selectRange(3, 5);
        $("#bz" + ser).focus();
        ser++;
      });

      $("body").delegate(".cprice_input", "keyup", function () { //change
        if ($("#price").val() == "") {
          alert("请输入【标准单价】！");
          $("#price").focus();
          $(this).val("0");
        }
        // 历史加配价
        var sumPrice = $("#ajpj").val();
        if (sumPrice != null || sumPrice != '') {
          sumPrice = Number(sumPrice);
        }
        else {
          sumPrice = 0;
        }

        $("input[name='cpriceList']").each(function () {
          sumPrice += Number($(this).val());
        });

        $("#jpj").val(sumPrice);
        $("#jpj").keyup();
      });

      // 动态计算成交价
      $("#jpj").keyup(function () {
        calcCjj();
        checkCjj();
      });
      $("#yhj").keyup(function () {
        calcCjj();
        checkCjj();
      });
      $("#yf").keyup(function () {
        calcCjj();
        checkCjj();
      });

      // 提交
      $("#commit").click(function () {

        // 验证必输项不得为空
        var serId = 0;
        var info = "";

        // 判断成交价
        if ($.trim($("#cjj").val()) == "" || Number($("#cjj").val()) <= 0) {
          serId++;
          info += serId + "、【成交价】必须大于零！<br>\n"
        }

        $('[name="bzList"]').each(function(i) {
          $(this).val($.trim($(this).val()));
          if ($(this).val() == '' && $('[name="cpriceList"]').eq(i).val() != '') {
            serId++;
            info += spliceInfo(serId, '差价'+$('[name="cpriceList"]').eq(i).val()+'元', '备注为空不允许填差价')
          }
        });

        if (info.length > 0) {
          $("#data").html(info);
          $("#infoP").click();
        }
        else {
          $(this).hide(100);
          commit2("htbg", "updateHt");
        }
      });

      // 加载图片
      // getImageIds();
    }); // end

    // 加载修改时，重新核算加配总额
    calcJpze = function (sumPrice) {
      console.log("sumPrice:" + sumPrice);
      $("input[name='cpriceList']").each(function () {
        sumPrice += Number($(this).val());
        console.log("sumPrice:" + sumPrice);
      });

      $("#jpj").val(sumPrice);
      $("#jpj").keyup();
    };

    // 成交价不得小于零
    checkCjj = function () {
      var cjj = $("#cjj");
      if (cjj.val() <= 0) {
        alert("成交价必须大于零！");
      }
    };

    // 回到页面最顶端
    backTop = function () {
      // $(window).scrollTop(500);
      $('body,html').animate({scrollTop: $('#page1').offset().top}, 200);
    }
  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="htbg" data-ajax="false">
    <div data-role="header" data-position="fixed">
      <a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>合同明细</h1>
      <a href="#" onclick="backTop()" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
    </div>

    <a href="#info" id="infoP" data-rel="popup" data-position-to="window" data-role="none"></a>
    <div id="info" data-role="popup">
      <h3>请完善以下数据：</h3>
      <p id="data" style="color:red"></p>
    </div>

    <div data-role="content">
      <c:if test="${not empty contract}">
        <input type="hidden" id="funId" name="funId" value="${contract.contractId}">

        <%--合同明细 --%>
        <c:import url="m_htdetail.jsp"/>


        <table data-role="table" data-mode="" class="ui-responsive" id="myTable2">
          <tr>
            <td width="18%">其它<br>选装：</td>
            <td width="82%">
	            <textarea id="bz" style="width: 100%;margin: 0 auto" readonly="readonly">
                  ${conBg.qtxz}
              </textarea>
            </td>
          </tr>
          <c:if test="${not empty conBg.bgjl}">
            <tr>
              <td>变更<br>记录：</td>
              <td>
	              <textarea id="bgqtjl" style="width: 100%;margin: 0 auto" readonly="readonly">
                    ${conBg.bgjl}
                </textarea>
              </td>
            </tr>
          </c:if>
          <c:if test="${not empty conBg.bgxz}">
            <tr>
              <td style="color: red">审批<br>不过：</td>
              <td>
                <textarea id="bgxz" style="width: 100%;margin: 0 auto;color: red" readonly="readonly">
                    ${conBg.bgxz}
                </textarea>
                <span style="color:blue">请重新编辑【审批不过】内容，本次提交时会删除以上变更！以新提交变更为准！</span>
              </td>
            </tr>
          </c:if>
          <tr>
            <td style="display:table-cell; vertical-align:middle">变更<br>选装:</td>
            <td>
              <div id="qtxz">
                <div class="ui-grid-a">
                  <div class="ui-block-a" style="width: 73%">
                    <textarea rows="1" cols="50" id="bz1" name="bzList"></textarea>
                  </div>
                  <div class="ui-block-b" style="width:25%;float:right">
                    <input type="number" id="cprice1" name="cpriceList" class="cprice_input" onkeyup="this.value=numberCheck(this.value,0)"
                           placeholder="差价"
                           value="">
                  </div>
                </div>
              </div>

              <%--<div>--%>
                <%--<div class="ui-grid-a">--%>
                    <%--&lt;%&ndash;<div class="ui-block-a" style="width: 50%">&ndash;%&gt;--%>
                    <%--&lt;%&ndash;<a href="#" id="addXpj" style="color: red" class="ui-btn">下盘件变更</a>&ndash;%&gt;--%>
                    <%--&lt;%&ndash;</div>&ndash;%&gt;--%>
                  <%--<div class="ui-block-b"><a href="#" id="addBz" style="color: red" class="ui-btn">添加选装变更</a></div>--%>
                <%--</div>--%>
              <%--</div>--%>

              <a href="#" id="addBz" style="color: red;background-color: #fff;border-radius: .4em" class="ui-btn">添加选装变更</a>


              <!-- 提示信息 -->
              <a href="#mypop" id="showMsg" style="display:none;" data-rel="popup" data-position-to="#addBz"></a>
              <div data-role="popup" id="mypop" class="ui-content" data-arrow="t">
                <p style="color:red">请重新编辑上面【红色字体】变更内容！</p>
              </div>

            </td>
          </tr>
        </table>

        <!-- 价格、人员信息 -->
        <table data-role="table" data-mode="" class="" id="myTable3">
          <tr>
            <td width="40%">标准单价(元):</td>
            <td width="60%" style="text-align: center;">
              <fmt:formatNumber value="${contract.price}" type="currency"/>
              <!-- 标准价隐藏 -->
              <input type="hidden" id="price" value="<fmt:formatNumber value="${contract.price}" pattern="##"/>">
            </td>
          </tr>
          <tr>
            <td>加配价(元):</td>
            <td>
              <!-- 修改和变更初始化 显示的加配价格不同 -->
              <c:set var="ajpj" value="0"/>
              <c:choose>
                <%-- 					   <fmt:formatNumber value="${contract.jpj}" pattern="##"/> --%>
                <c:when test="${flag eq 1}"><c:set var="ajpj" value='${contract.jpj}'/></c:when>
                <c:when test="${flag eq 2}"><c:set var="ajpj" value='${conBg.lsze}'/></c:when>
              </c:choose>

              <!-- 加配价初始化数量 -->
              <input type="hidden" id="ajpj" name="ajpj" value="<fmt:formatNumber value="${ajpj}" pattern="##"/>">

              <!-- 变更：加配价初始化 -->
              <c:if test="${flag eq 1}">
                <input style="text-align:center;color:red" type="number" id="jpj" name="jpj" readonly
                       value='<fmt:formatNumber value="${contract.jpj}" pattern="##"/>'>
              </c:if>
              <!-- 修改：加配价初始化 -->
              <c:if test="${flag eq 2}">
                <input style="text-align:center;color:red" type="number" id="jpj" name="jpj" readonly
                       value='${conBg.lsze}'>
              </c:if>
            </td>

              <%-- 					   <fmt:formatNumber value="${contract.jpj}" pattern="##"/> --%>
          </tr>

          <!-- 价格权限 -->
          <c:if test="${hasYhjRole}">
            <tr>
              <td>优惠价(元):</td>
              <td><input style="text-align:center;" type="number" id="yhj" name="yhj" placeholder="仅限第一次提交合同填写" readonly
                         value='<fmt:formatNumber value="${contract.yhj}" pattern="##"/>'></td>
              <%--<td><input style="text-align:center;" type="number" id="yhj" name="yhj" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写"  readonly--%>
                         <%--value='<fmt:formatNumber value="${contract.yhj}" pattern="##"/>'></td>--%>
            </tr>
            <%--<tr>
              <td>实际优惠价(元):</td>
              <td><input style="text-align:center;" type="number" id="sjyh" name="sjyh" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="价格"
                         value='<fmt:formatNumber value="${contract.sjyh}" pattern="##"/>'></td>
            </tr>--%>
          </c:if>

          <tr>
            <td>运费价(元):</td>
            <td><input style="text-align:center;" type="number" id="yf" name="yf" onplaceholder="仅限第一次提交合同填写" readonly
                       value='<fmt:formatNumber value="${contract.yf}" pattern="##"/>'></td>
          </tr>
          <tr>
            <td>成交价(元):</td>
            <td>
              <input style="text-align:center;" type="number" id="cjj" name="cjj" readonly
                     value='<fmt:formatNumber value="${contract.cjj}" pattern="##"/>'>

              <!-- 合同列表id -->
              <input type="hidden" id="id" name="id" value="${contract.id}">
            </td>
          </tr>

          <tr>
            <td>定金(元):</td>
            <td>
              <c:choose>
                <c:when test="${empty contract.dj or contract.dj lt 1}">无</c:when>
                <c:otherwise>
                  <fmt:formatNumber value="${contract.dj}" type="currency"/>
                  <%--<a href="#info" id="infoP" data-rel="popup" data-position-to="window" data-role="none" style="float:right;margin-right: 10px">定金明细</a>--%>
                </c:otherwise>
              </c:choose>
            </td>
          </tr>
          <tr>
            <td>客户返利(元):</td>
            <td><fmt:formatNumber value="${contract.khfl}" type="currency"/><c:if test="${empty contract.khfl}">无</c:if></td>
          </tr>
          <tr>
            <td>个人返利(元):</td>
            <td><fmt:formatNumber value="${contract.grfl}" type="currency"/><c:if test="${empty contract.grfl}">无</c:if></td>
          </tr>


          <tr>
            <td>提交人员:</td>
            <td>${contract.createUser}</td>
          </tr>
          <tr>
            <td>提交日期:</td>
            <td><fmt:formatDate value="${contract.createDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
          </tr>
        </table>

        <%--上传图片组件--%>
          <c:import url="../common/uploadImg.jsp"/>
        <%--上传图片组件结束--%>

        <a href="#" id="commit" data-role="button" data-ajax="false">提交</a>
      </c:if>

      <c:if test="${empty contract}">
        <div>查无资料！</div>
      </c:if>
    </div>

    <div id="footer" data-role="footer" data-position="fixed">
      <div data-role="navbar">
        <ul>
          <li>
            <a href="#" onclick="backTop()" data-icon="arrow-u">顶端</a>
          </li>
          <li>
            <a href="#" onclick="commit2('htbg', 'getContractDetail')" data-icon="arrow-l">返回</a>
          </li>
        </ul>
      </div>
    </div>


    <!-- 合同列表id -->
    <input type="hidden" id="conListId" name="conListId" value="${contract.id}">
    <!-- 变更修改标识： -->
    <input type="hidden" id="flag" name="flag" value="${param.flag}">


    <%-- ######回传值##### --%>
    <!-- 类型 -->
    <input type="hidden" id="type" name="type" value="${param.type}">
    <!-- 明细状态 -->
    <input type="hidden" id="status" name="status" value="${param.status}">
    <!-- 合同状态 -->
    <input type="hidden" id="cstatus" name="cstatus" value="${param.cstatus}">
    <!-- 流水号 -->
    <input type="hidden" id="serNum" name="serNum" value="${param.serNum}">
    <!-- 合同号 -->
    <input type="hidden" id="contractNo" name="contractNo" value="${param.contractNo}">
    <!-- 客户名称 -->
    <input type="hidden" id="companyName" name="companyName" value="${param.companyName}">
    <!-- 生产进度 -->
    <input type="hidden" id="scjd" name="scjd" value="${param.scjd}">
    <!-- 合同提交日期b -->
    <input type="hidden" id="htrqBegin" name="htrqBegin" value="${param.htrqBegin}">
    <!-- 合同提交日期e -->
    <input type="hidden" id="htrqEnd" name="htrqEnd" value="${param.htrqEnd}">
    <%-- ######回传值##### --%>

  </form>
</div>
</body>
</html>