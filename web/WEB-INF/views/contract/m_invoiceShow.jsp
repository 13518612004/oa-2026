<%--
  Created by IntelliJ IDEA.
  User: zhanglong
  Date: 2026/9/1
  Time: 16:53
  To change this template use File | Settings | File Templates.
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

    .ysInput {
      width: 4em;
      float: right;
      border: #DDDDDD .0625em solid;
      border-radius: .5em;
      text-align: right;
    }

    .red {
      color: #bd2130
    }
  </style>
  <script type="text/javascript">
    $(function () {
      $("tbody tr:even").addClass("even");

      $('#commit').click(function () {
        commit2("htList", "invoiceCheck")
      });
      $('#update').click(function () {
        commit2("htList", "queryForChange")
      });
      $('#home').click(function () {
        window.location = '/oa/contract/init';
      });

      $("#commit2").click(function () {

        let zfRemark = $('#zfRemark').val().trim();
        if (zfRemark.length === 0) {
          alert("请输入【作废意见】！");
          return;
        }
        $.ajax({
          type: "post",
          url: "kpzf",
          contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          data: JSON.stringify({"idStr": $('#idStr').val(), "zfRemark": zfRemark}),
          dataType: "json",
          success: function (data) {
            if (data.status) {
              alert("开票作废成功！");
            }
            else {
              alert(data.msg);
            }
          }
        });
      });
    });
  </script>
<html>
<head>
  <title>Title</title>
</head>
<body>
<div data-role="page" id="page1">
  <form id="htList" data-ajax="false">
    <div data-role="header" data-position="fixed">
      <a href="#" id="home" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
      <h1 style="color:#000">开票申请明细</h1>
    </div>
    <div data-role="content">

      <c:set var="msg" value="${requestScope.dataModel.msg}"/>
      <c:choose>
        <c:when test="${not empty msg}"><span style="color: #bd2130">${msg}</span></c:when>
        <c:otherwise>
          <c:set var="invoiceApply" value="${requestScope.dataModel.invoiceApply}"/>
          <c:if test="${not empty invoiceApply}">
            <table data-role="table" data-mode="" class="ui-responsive" id="myTable">
              <tbody>
                <tr>
                  <td style="width: 35%">合同号：</td>
                  <td style="width: 65%">${invoiceApply.contractNo}</td>
                </tr>
                <tr>
                  <td style="width: 25%">客户名称：</td>
                  <td style="width: 75%">${invoiceApply.customer}</td>
                </tr>
                <tr>
                  <td style="width: 25%">开票名称：</td>
                  <td style="width: 75%">${invoiceApply.title}</td>
                </tr>
                <tr>
                  <td>预开票日期：</td>
                  <td><fmt:formatDate value="${invoiceApply.appointmentDate}" pattern="yyyy-MM-dd"/></td>
                </tr>
                <tr>
                  <td>挂车样式：</td>
                  <td>${invoiceApply.pname}</td>
                </tr>
                <tr>
                  <td>办临牌：</td>
                  <td>
                    <c:choose>
                      <c:when test="${invoiceApply.blp eq 1}">是</c:when>
                      <c:when test="${invoiceApply.blp eq 2}"><span class="red">否</span></c:when>
                    </c:choose>
                  </td>
                </tr>
                <c:if test="${invoiceApply.trans eq 1}">
                <tr>
                  <td>开票明细：</td>
                  <td>
                    <c:choose>
                      <c:when test="${invoiceApply.detail eq 1}">厢体</c:when>
                      <c:when test="${invoiceApply.detail eq 2}">轮胎</c:when>
                      <c:when test="${invoiceApply.detail eq 3}">其它</c:when>
                    </c:choose>
                  </td>
                </tr>
                </c:if>
                <tr>
                  <td>开票性质：</td>
                  <td>
                    <c:choose>
                      <c:when test="${invoiceApply.nature eq 1}">正常开票</c:when>
                      <c:when test="${invoiceApply.nature eq 2}">提前开票
                        <c:set var="flag" value="true"/>
                      </c:when>
                    </c:choose>
                  </td>
                </tr>

                <%--提前开票--%>
                <c:if test="${flag}">
                  <tr>
                    <td>开票押金：</td>
                    <td>
                      <c:choose>
                        <c:when test="${invoiceApply.deposit eq 1}">有</c:when>
                        <c:when test="${invoiceApply.deposit eq 2}"><span class="red">无</span></c:when>
                      </c:choose>
                    </td>
                  </tr>
                  <tr>
                    <td>提前开票描述：</td>
                    <td>${invoiceApply.beforeRemark}</td>
                  </tr>
                </c:if>

                <tr>
                  <td>开票类型：</td>
                  <td> <c:choose>
                    <c:when test="${invoiceApply.type1 eq 1}">机动车销售统一发票-上户票</c:when>
                    <c:when test="${invoiceApply.type1 eq 2}">山东增值税专用发票-增值税</c:when>
                  </c:choose>
                  </td>
                </tr>

                <tr>
                  <td>定金额：</td>
                  <td style="color: #b31a06"><fmt:formatNumber value="${invoiceApply.dj}" type="currency"/></td>
                </tr>
                <tr>
                  <td>成交价：</td>
                  <td style="color: #b31a06"><fmt:formatNumber value="${invoiceApply.cjj}" type="currency"/></td>
                </tr>
                <tr>
                  <td>开票金额：</td>
                  <td style="color: #1a73e8"><fmt:formatNumber value="${invoiceApply.taxAmount}" type="currency"/></td>
                </tr>
                <tr>
                  <td>证件交接：</td>
                  <td> <c:choose>
                    <c:when test="${invoiceApply.handover eq 1}">邮寄合格证</c:when>
                    <c:when test="${invoiceApply.handover eq 2}">客户带走</c:when>
                    <c:when test="${invoiceApply.handover eq 3}">其它</c:when>
                  </c:choose>
                  </td>
                </tr>
                <tr>
                  <td>邮寄地址：</td>
                  <td>${invoiceApply.address}</td>
                </tr>
                <tr>
                  <td>备注：</td>
                  <td>${invoiceApply.remark}</td>
                </tr>
                <tr>
                  <td>发起人：</td>
                  <td>${invoiceApply.createUser}</td>
                </tr>
                <tr>
                  <td>发起时间：</td>
                  <td><fmt:formatDate value="${invoiceApply.createDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                </tr>
              </tbody>
            </table>
          </c:if>
        </c:otherwise>
      </c:choose>

      <c:if test="${empty requestScope.dataModel.invoiceApply}">
        <div>查无资料！</div>
      </c:if>

      <%-- 显示图片区域 --%>
      <c:import url="../common/showImg.jsp"/>
      <%-- 显示图片区域end --%>


      <!-- 审批片段开始 -->
      <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
        <!-- 是审批人并且状态为我的审批 -->

        <c:if test="${role.invoiceS eq 0 and fn:contains(invoiceApply.checkUsers, role.uid)}">
          <div class="v-align">开票申请审批</div>
          <label>审批结果：</label>
          <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
            <label style="margin-left:5px;padding: 1px 8px;">
              <input type="radio" style="font-size: 10px" name="result" id="spjg1" value="1" checked val="同意"><span>同意</span></label>
            <label style="margin-left:5px;padding: 1px 8px;">
              <input type="radio" style="font-size: 10px" name="result" id="spjg2" value="2"val="否决">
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
            <a href="#" id="commit" data-role="button" data-ajax="false"
               style="margin:auto;background-color:#3388DC;width:25%">提交</a>
          </div>
        </c:if>

        <div class="v-align" style="margin-top:20px">审批记录</div>
        <table data-role="table" data-mode="" class="ui-responsive" id="myTable2" style="margin-top:5px">
          <c:forEach items="${requestScope.dataModel.spList}" var="detail">
            <tr>
              <td style="border: 1px solid #DDDDDD">
                <div>
                  <div class="ui-grid-a">
                    <div class="ui-block-a" style="width:20%">审批:</div>
                    <div class="ui-block-b" style="width:80%">${detail.checkName}</div>
                  </div>
                  <div class="ui-grid-a">
                    <div class="ui-block-a" style="width:20%">阶段:</div>
                    <div class="ui-block-b" style="width:80%">${detail.step}${detail.stepName}</div>
                  </div>
                  <div class="ui-grid-a">
                    <div class="ui-block-a" style="width:20%">用时:</div>
                    <div class="ui-block-b" style="width:80%">${detail.approvalDuration}h</div>
                  </div>
                  <div class="ui-grid-a">
                    <div class="ui-block-a" style="width:20%">结果:</div>
                    <div class="ui-block-b" style="width:80%">
                      <c:if test="${detail.result eq 1}"><span style="color:green">审批通过</span></c:if>
                      <c:if test="${detail.result eq 2}"><span class="red">不通过</span></c:if>
                    </div>
                  </div>
                  <div class="ui-grid-a">
                    <div class="ui-block-a" style="width:20%">时间:</div>
                    <div class="ui-block-b" style="width:80%"><fmt:formatDate value="${detail.checkDate}" pattern="yyyy-MM-dd HH:mm:ss"/></div>
                  </div>
                  <div class="ui-grid-a">
                    <div class="ui-block-a" style="width:20%">意见:</div>
                    <c:if test="${detail.result eq 1}">
                      <div class="ui-block-b" style="width:80%">${detail.remark}</div>
                    </c:if>
                    <c:if test="${detail.result eq 2}">
                      <div class="ui-block-b red" style="width:80%;">${detail.remark}</div>
                    </c:if>
                  </div>
                </div>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty requestScope.dataModel.spList}">
            <tr>
              <td>暂无审批记录！</td>
            </tr>
          </c:if>
        </table>
      </div>

      <div data-role="panel" id="overlayPanel2" data-display="push" data-position="right" data-position-fixed="true">
          <label><span style="color: red">*</span>作废意见：</label>
          <textarea rows="1" cols="10" id="zfRemark" name="zfRemark"></textarea>
          <input type="hidden" id="idStr" name="idStr" value="${dataModel.invoiceApply.idStr}"/>

          <div style="text-align: center;margin-top:15px;">
            <a href="#" id="commit2" data-role="button" data-ajax="false" style="margin:auto;background-color:#3388DC;width:25%">作废</a>
          </div>
      </div>


      <div id="footer" data-role="footer" data-position="fixed">
        <div data-role="navbar">
          <ul>
            <li>
              <a href="#overlayPanel" id="sp" data-icon="comment">
                <c:choose>
                  <c:when test="${fn:contains(invoiceApply.checkUsers, role.uid)}">审批</c:when>
                  <c:otherwise>审批记录</c:otherwise>
                </c:choose>
              </a>
            </li>
            <c:if test="${role.invoiceZf eq 0 and invoiceApply.status eq 1}">
              <li>
                <a href="#overlayPanel2" id="kpzf" data-icon="comment">作废</a>
              </li>
            </c:if>
            <c:if test="${gate.ord eq invoiceApply.createUid and invoiceApply.status eq 2}">
              <li>
                <a href="#" id="update" data-icon="comment">修改</a>
              </li>
            </c:if>
            <li>
              <a href="#" id="back" onclick="window.location='queryInvoiceList/${invoiceApply.status}'" data-icon="arrow-l">返回</a>
            </li>
          </ul>
        </div>
      </div>

      <input type="hidden" id="funId" value="${invoiceApply.id}">
      <input type="hidden" id="invoiceApplyId" name="invoiceApplyId" value="${invoiceApply.id}">
      <input type="hidden" id="id" name="id" value="${invoiceApply.id}">
      <input type="hidden" id="status" name="status" value="${invoiceApply.status}">
    </div>
  </form>
</div>
</body>
</html>
