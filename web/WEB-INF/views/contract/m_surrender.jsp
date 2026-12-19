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

    .red {
      color: red
    }

    div .ui-li-thumb {
      width: 100%;
      text-align: left;
    }
  </style>
  <script type="text/javascript">

    $(function () {

      $('#xjsp').change();

      // 给销售内勤审批时提醒
      $("#typeId").change(function () {
        alert("当前所选车型为：\n【" + $("#typeId option:selected").text() + "】\n请再次确认！");
      });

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

      // 转到修改页面
      $("#update").click(function () {
        $("#listId").val("");
        commit2("bzxcck", "initUpdateBzxc");
      });

      // 审批结果事件
      $("[name=spjg]").change(function () {
        // 否决
        if ($(this).val() == 2) {

          // 隐藏公告区域
          $("#ggdiv").hide(200);
          // 团购折算系数、车型、下级审批人隐藏
          $("#spqy").hide(200);

        }
        // 同意
        else if ($(this).val() == 1) {
          $("#ggdiv").show(200);
          // 团购折算系数、车型、下级审批人
          $("#spqy").show(200);
        }
      });

      // 提交审批
      $("#commit").click(function () {

       var serId = 0;
        var info = "";

        if ($.trim($('#reason').val()) == '') {
          serId++;
          info += serId + "、【投降备注】不能为空！\n"
        }

        if ($.trim($('#iamges').val()) == '') {
          serId++;
          info += serId + "、【截屏图片】不能为空！\n"
        }

        if (!($("input[name='sp1']:checked").length > 0 && $("input[name='sp2']:checked").length > 0 && $("input[name='sp3']:checked").length > 0
              && $("input[name='sp4']:checked").length > 0 && $("input[name='sp5']:checked").length > 0)) {
          serId++;
          info += serId + "、【审批人】不能为空！\n"
        }

        if (info.length > 0) {
          alert(info);
          return;
        }

        commit2("surrender", "createSurrender");

        /*
       // 否决时必须填写审批意见
       if ($("input[name='spjg']:checked").val() == 2 && $.trim($("#remark").val()) == "") {
         serId++;
         info += serId + "、【审批意见】不能为空！\n"
       }

       // 销售内勤审批必须选择车型




        // 显示提示信息
        if (info.length > 0) {
          alert(info);
          return;
        }

        return null;
        commit2("surrender", "createSurrender");

        /*if (($("#xjsp").val()) == "") {
          if (confirm("提交后审批流程结束，确定提交吗？")) {
            commit2("bzxcck", "htsp");
          }
        }
        else {
          var spjg = $("input[name='spjg']:checked").attr("val");

          if (spjg == '否决') {
            if (confirm("审批结果【" + spjg + "】,合同将退回到发起人, 确认提交吗！")) {
              commit2("bzxcck", "htsp");
            }
          }
          else {
            var xjsp = $("#xjsp").find("option:selected").text();

            var chexing = ($("#typeId").val() != undefined) ? "\n所选车型【" + $("#typeId option:selected").text() + "】" : "";
            if (confirm("审批结果【" + spjg + "】,下级审批人【" + xjsp + "】," + chexing + "\n 确认提交吗！")) {
              commit2("bzxcck", "htsp");
            }
          }
        }*/
      });

      // 返回上一页
      $("#back").click(function () {
        showLoader();
        commit2("surrender", "getKucun");// 返回上一页
        /*if ($.trim($("#type").val()) == '') {
          commit2("bzxcck", "init"); // 返回主页
        }
        else if ($.trim($("#type").val()) == 3) {
          commit2("bzxcck", "getKucun");
        }
        else {
          commit2("surrender", "getHtList");// 返回上一页
        }*/
      });



      // // 加载图片
      // getImageIds();
    }); // end


    // 回到页面最顶端
    backTop = function () {
      $('body,html').animate({scrollTop: $('#page1').offset().top}, 200);
    };

    // 合同详情
    htDetail = function (id) {
      $("#conListId").val(id);
      commit2("bzxcck", "getContractDetail");
    };

  </script>
</head>
<body>
<div data-role="page" id="page1">
  <form id="surrender" data-ajax="false">
    <%-- 		<embed src="<c:url value='/js/my.mp3'/>" autoplay="true" loop="false" name="firstSound"></embed> --%>
    <%-- 	<c:import url='htmodel.jsp'/> --%>
    <div data-role="header" data-position="fixed">
      <a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1>合同投降</h1>
      <a href="#" onclick="backTop()" data-position-to="window" data-rel="popup" data-inline="true"
         class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
    </div>
      <%--<img src="/oa/img/sjj.png" style="position: absolute;top: 4em;width: 4em;height: 4em;right: 1em">--%>
    <div data-role="content">
      <table>
        <input type="hidden" id="funId" value="${contract.contractId}">
        <table data-role="table" data-mode="" class="ui-responsive" id="myTable1">
          <tr>
            <td>合同号${contract.status}:</td>
            <td style="font-weight:bold;">${contract.contractNo}
          </tr>
          <tr>
            <td>销售人员:</td>
            <td>${contract.areaName}-${contract.salesUser}</td>
          </tr>
          <tr>
            <td>汽贸(客户):</td>
            <td>${contract.companyName}</td>
          </tr>
          <tr>
            <td>联系人:</td>
            <td>${contract.lxrxx}</td>
          </tr>
          <tr>
            <td>库龄:</td>
            <c:set var="tlVar" value=""/>
            <c:if test="${not empty contract.tl}" >
              <c:set var="tlVar" value="/调${contract.tl}天"/>
            </c:if>
            <td><c:out value="预${contract.yl}天/实${contract.sl}天${tlVar}"/></td>
          </tr>
          <tr>
            <td>新旧车:</td>
            <td>
              <c:if test="${contract.trans eq 0}">新车</c:if>
              <c:if test="${contract.trans eq 1}">置换</c:if>
            </td>
          </tr>
          <%--<tr>
            <td>销售状态:</td>
            <td>
              <c:if test="${contract.salesStatus eq 0}">已定</c:if>
              <c:if test="${contract.salesStatus eq 1}"><span class="red">样车</span></c:if>
              <c:if test="${contract.tcStatus eq 1}"><span style="color: #3686CA">(调车)</span></c:if>
            </td>
          </tr>--%>
          <tr>
            <td>挂车样式:</td>
            <td>${contract.n1}</td>
          </tr>
          <tr>
            <td>规格型号:</td>
            <td>${contract.ggxx}</td>
          </tr>
          <tr>
            <td>颜色(车厢/底盘):</td>
            <td>${contract.n2}/${contract.n29}</td>
          </tr>
         <%-- <tr>
            <td>轮圈:</td>
            <td>${contract.n21}
              <c:if test="${contract.gqsl gt 0}">(${contract.gqsl}个) </c:if>
            </td>
          </tr>
          <tr>
            <td>轮胎:</td>
            <td>${contract.n22}
              <c:if test="${contract.ltsl gt 0}">(${contract.ltsl}个)</c:if>
            </td>
          </tr>--%>
          <%--<tr>--%>
            <%--<td>ABS:</td>--%>
            <%--<td>${contract.n17}</td>--%>
          <%--</tr>--%>
          <%--<tr>
            <td>车轴:</td>
            <td>
              <c:choose>
                <c:when test="${fn:length(contract.n23) gt 20}">
                  ${fn:substring(contract.n23, 0, 16)}<br>
                  ${fn:substring(contract.n23, 16, fn:length(contract.n23))}
                </c:when>
                <c:otherwise>${contract.n23}</c:otherwise>
              </c:choose>
            </td>
          </tr>--%>
          <tr class="red">
            <td>定金(元):</td>
            <td>
              <fmt:formatNumber value="${contract.dj}" type="currency"/>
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
            <td>成交价(元):</td>
            <td><fmt:formatNumber value="${contract.cjj}" type="currency"/></td>
          </tr>
          <tr>
            <c:choose>
            <c:when test="${contract.dj > 0}">
            <td><span class="red">*</span>投降备注:</td>
            <td>
              <textarea id="reason" name="reason"></textarea>
            </td>
            </c:when>
              <c:otherwise>
                <td colspan="2"><span class="red">合同无定金，无法申请投降！</span></td>
              </c:otherwise>
            </c:choose>
          </tr>
      </table>
        <c:if test="${empty contract}">
        <div>查无资料！</div>
        </c:if>
    </div>

    <c:if test="${contract.dj > 0}">
      <!-- 合同列表id隐藏 -->
      <input type="hidden" id="conListId" name="conListId" value="${contract.id}">
      <label style="text-align: center"><span class="red">请上传发送给客户的《库存告知函》聊天截屏图片</span></label>

      <div style="width: 94%; margin: auto">
      <%--上传图片组件--%>
      <c:import url="../common/uploadImg.jsp"/>
      <%--上传图片组件结束--%>
      </div>

      <label style="width: 94%; margin: auto;margin-top: 2em;"><h3>审批流程：</h3></label>
      <ul data-role="listview" data-theme="a" style="width: 94%; margin: auto">
        <c:forEach var="sp" items="${spList}">
          <%--<li class="ui-li-has-thumb">--%>
          <li>
          <a href="#">
            <div class="ui-li-thumb">
              <h5><c:if test="${sp.ord eq 2}"><span class="red">*</span></c:if>${sp.ord}:${sp.name}</h5>
            </div>
              <fieldset data-role="controlgroup" data-type="horizontal">
                <c:forEach items="${sp.listGate}" var="gate" varStatus="status">
<%--                  <c:choose>--%>
<%--                    <c:when test="${sp.ord eq 1}">--%>
                      <label>
                          <input type="checkbox" name="sp${sp.ord}" value="${gate.ord}" checked>${gate.name}
                      </label>
<%--                    </c:when>--%>
<%--                    <c:when test="${sp.ord eq 2}">--%>
<%--                      <label class="red">--%>
<%--                        <input type="radio" name="sp${sp.ord}" value="${gate.ord}" >${gate.name}--%>
<%--                      </label>--%>
<%--                    </c:when>--%>
<%--                    <c:otherwise>--%>
<%--                      <label>--%>
<%--                        <input type="radio" name="sp${sp.ord}" value="${gate.ord}" checked>${gate.name}--%>
<%--                      </label>--%>
<%--                    </c:otherwise>--%>
<%--                  </c:choose>--%>
                </c:forEach>
              </fieldset>
            <%--</div>--%>
          </a>
          </li>
        </c:forEach>
      </ul>

      <input id="commit" type="button" data-role="button" value="提交">

        <!-- 审批片段开始 -->
        <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
          <!-- 是审批人并且状态为我的审批 -->
          <c:if test="${isSPR and param.type eq 1}">
            <div class="v-align">合同审批</div>
            <label>审批结果：</label>
            <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
              <label style="margin-left:5px;padding: 1px 8px;">
                <input type="radio" style="font-size: 10px" name="spjg" id="spjg1" value="1" checked val="同意"><span>同意</span></label>
              <label style="margin-left:5px;padding: 1px 8px;">
                <input type="radio" style="font-size: 10px" name="spjg" id="spjg2" value="2" val="否决">
                <span>否决</span>
              </label>
            </fieldset>

            <label>审批意见：</label>
            <textarea rows="1" cols="10" id="remark" name="remark"></textarea>
            <!-- 当前审批流id和合同id -->
            <input type="hidden" id="listId" name="listId" value="${contract.spLid}"/>
            <input type="hidden" id="ord" name="ord" value="${contract.id}"/>
            <input type="hidden" id="name" name="name" value="${contract.spLname}"/>

            <div style="text-align: center;margin-top:15px;">
              <a href="#" id="commit" data-role="button" data-ajax="false" style="margin:auto;background-color:#3388DC;width:25%">提交</a>
            </div>
          </c:if>
          <div class="v-align" style="margin-top:20px">审批记录</div>
          <table data-role="table" data-mode="" class="ui-responsive" id="myTable2" style="margin-top:5px">
            <c:forEach items="${spDetails}" var="detail">
              <tr>
                <td style="border: 1px solid #DDDDDD">
                  <div>
                    <div class="ui-grid-a">
                      <div class="ui-block-a" style="width:20%">审批:</div>
                      <div class="ui-block-b" style="width:80%">${detail.spUser}</div>
                    </div>
                    <div class="ui-grid-a">
                      <div class="ui-block-a" style="width:20%">阶段:</div>
                      <div class="ui-block-b" style="width:80%">${detail.name}</div>
                    </div>
                    <div class="ui-grid-a">
                      <div class="ui-block-a" style="width:20%">结果:</div>
                      <div class="ui-block-b" style="width:80%">
                        <c:if test="${detail.spjg eq 1}"><span style="color:green">审批通过</span></c:if>
                        <c:if test="${detail.spjg eq 2}"><span style="color:red">不通过</span></c:if>
                      </div>
                    </div>
                    <div class="ui-grid-a">
                      <div class="ui-block-a" style="width:20%">时间:</div>
                      <div class="ui-block-b" style="width:80%"><fmt:formatDate value="${detail.date}" pattern="yyyy-MM-dd HH:mm:ss"/></div>
                    </div>
                    <div class="ui-grid-a">
                      <div class="ui-block-a" style="width:20%">意见:</div>
                      <c:if test="${detail.spjg eq 1}">
                        <div class="ui-block-b" style="width:80%">${detail.remark}</div>
                      </c:if>
                      <c:if test="${detail.spjg eq 2}">
                        <div class="ui-block-b" style="width:80%;color:red">${detail.remark}</div>
                      </c:if>
                    </div>
                  </div>
                </td>
              </tr>
            </c:forEach>
            <c:if test="${empty spDetails}">
              <tr>
                <td>暂无审批记录！</td>
              </tr>
            </c:if>
          </table>
        </div>
        <!-- 审批片段结束-->
      </c:if>

    <!-- 页脚b -->
    <div id="footer" data-role="footer" data-position="fixed">
      <div data-role="navbar">
        <ul>
          <li>
            <a href="#" id="back" data-icon="arrow-l">返回</a>
          </li>
        </ul>
      </div>
    </div>
    <!-- 页脚e -->

    <!-- 不为空提示信息 end -->

    <%-- ######回传值##### --%>
    <%--类型--%>
    <input type="hidden" id="type" name="type" value="${param.type}">
    <%--<input type="text" id="cdj" name="cdj" value="${contract.dj}">--%>

    <%--合同id--%>
    <input type="hidden" id="contractId" name="contractId" value="${contract.contractId}">
    <input type="hidden" id="contractId" name="contractId" value="${contract.id}">

    <%-- ######回传值##### --%>
  </form>
</div>
</body>
</html>