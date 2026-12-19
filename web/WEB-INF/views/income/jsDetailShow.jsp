<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>首达汽车企业管理</title>
<link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
<script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<style type="text/css">
input:HOVER {
  cursor: pointer;
}
.even{background:#D5EBF9;}

table tbody tr:HOVER {
  background:#FFFFEE;
}
input[type=text], input[type=button], select {
	border:none;
	border:1px solid #95B8E7;
	height: 25px;
	border-radius: 5px;
  /*border-color: #fff;*/
}
textarea {
  border:none;
  border-color: #fff;
}
	.conDetail {
		background: #E8E8E7;
		width: 550px;
		height: 550px;
		overflow:auto;
		position:fixed;
		z-index: 1000;
		filter:alpha(Opacity=95);-moz-opacity:0.95;opacity: 0.95;
		/*display: none;*/
		border-radius: 10px;
		box-shadow: 5px 5px 5px #888888;
	}
</style>
<script type="text/javascript">
  $(function() {

    $("input[type='text']").focus(function(){
      this.select();
    });

    $("tbody tr:odd").addClass("even");

    $('.jsje').keyup(function () {
      var syje = Number($('#syje').val());
      var jpje = Number($('#jpje').val());
      var jddk = Number($('#jddk').val());
      var qtyh = Number($('#qtyh').val());

      $('#sjys').val(Number(syje + jpje - jddk - qtyh));
      $('#sjysdx').html(daxie($('#sjys').val()));
      $('#cha').html(formatNumber( Number($('#ssje').val()) - Number($('#sjys').val())));
    });

    $('[name=useMoney]').keyup(function () {
      console.log($(this).attr('data-money')+$(this).attr('data-idStr'));

      var cuMoney = Number($(this).val());
      var maxMoney = Number($(this).attr('data-money'));
      if (cuMoney >= maxMoney) {
        $(this).val(maxMoney);
      }

      var sumMoney = 0;
      $('[name=useMoney]').each(function () {
        sumMoney += Number($(this).val());
      });

      $('#ssjeShow').html(formatMoney(sumMoney+Number($('#ssje').val())));
      var cha = Number(sumMoney + Number($('#dsje').val()));
      console.log(cha);
      if (cha >= 0) {
        $('#dsjeShow').removeClass("rdd");
        $('#dsjeShow').addClass("bll");
        console.log("大于零");
      }
      else {
        $('#dsjeShow').removeClass("bll");
        $('#dsjeShow').addClass("rdd");
        console.log("小于零");
      }
      $('#dsjeShow').html(formatNumber(sumMoney + Number($('#dsje').val())));
    });

    $('#qzwj').click(function () {
      if (confirm('您确定【完结】该合同业务吗？')) {
        $.ajax({
          type: 'POST',
          url: 'updateJsWj',
          contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          // traditional:true, //传统的方式来序列化数据
          data: JSON.stringify({"jsStr": $.trim($('#jsStr').val()), "jsBz": $.trim($('#jsBz').val()), "dfr": $.trim($('#dfr').val())}),
          success: function (br) {
            if (!br.status) {
              $("#message").html(br.msg);
              alert(br.msg);
            }
            window.location = "queryJsDetials?contractNo="+${model.jsDetail.contractNo};
          },
          error: function(jqXHR, textStatus, errorThrown){
            // 三个参数：jqXHR对象，错误类型文本，异常详情
            console.log("状态码：", jqXHR.status);
            console.log("textStatus：", textStatus); // timeout / error / parsererror / abort
            console.log("异常：", errorThrown);

            // 拿到后端返回的报错内容（后端返回html/错误报文）
            console.log("后端返回文本：", jqXHR.responseText);

            // 弹窗提示
            alert("请求失败：" + jqXHR.status + "，" + errorThrown);
          }
        });
      }
    });

    $('#commit').click(function () {
      if (confirm('确定要提交吗？')) {
        $.ajax({
          type: 'POST',
          url: 'updateJs',
          contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          // traditional:true, //传统的方式来序列化数据
          data: JSON.stringify({"jsStr": $.trim($('#jsStr').val()), "jsBz": $.trim($('#jsBz').val()), "dfr": $.trim($('#dfr').val())}),
          success: function (br) {
            if (!br.status) {
              $("#message").html(br.msg);
              $("#conDetail").slideUp();
              alert(br.msg);
            }
            window.location = "queryJsDetials?contractNo="+${model.jsDetail.contractNo};
          },
          error: function(jqXHR, textStatus, errorThrown){
            // 三个参数：jqXHR对象，错误类型文本，异常详情
            console.log("状态码：", jqXHR.status);
            console.log("textStatus：", textStatus); // timeout / error / parsererror / abort
            console.log("异常：", errorThrown);

            // 拿到后端返回的报错内容（后端返回html/错误报文）
            console.log("后端返回文本：", jqXHR.responseText);

            // 弹窗提示
            alert("请求失败：" + jqXHR.status + "，" + errorThrown);
          }

        });
      }
    });
  });

  function backMoney(obj, flag) {

    <%--window.location = "queryJsDetials?contractNo="+${model.jsDetail.contractNo};--%>
    <%--return;--%>

    var ff = flag === 1 ? '退回' : '退款';
    if (confirm('确定要【'+ff+'】吗？')) {
      $.ajax({
        type: 'POST',
        url: 'createJsBack',
        contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        // traditional: true, //传统的方式来序列化数据
        data: JSON.stringify({"listOrd": obj, "flag": flag}),
        success: function (br) {

          window.opener.location.reload();

          if (!br.status) {
            $("#message").html(br.msg);
            alert(br.msg);
            window.location = "queryJsDetials?contractNo="+${model.jsDetail.contractNo};
          }
          else {
            window.location = "queryJsDetials?contractNo="+${model.jsDetail.contractNo};
          }
        },
        error: function (jqXHR, textStatus, errorThrown) {
          // 三个参数：jqXHR对象，错误类型文本，异常详情
          console.log("状态码：", jqXHR.status);
          console.log("textStatus：", textStatus); // timeout / error / parsererror / abort
          console.log("异常：", errorThrown);

          // 拿到后端返回的报错内容（后端返回html/错误报文）
          console.log("后端返回文本：", jqXHR.responseText);

          // 弹窗提示
          alert("请求失败：" + jqXHR.status + "，" + errorThrown);
        }
      });
    }
  }

  function addMoney(index) {
    if ($.trim($('#useMoney'+index).val()) === '') {
      $('#useMoney'+index).focus();
      alert("金额不能为空！");
      return false;
    }

    if (confirm('确定要新增结算吗？')) {
      var data = {
        "jsStr" : $('#jsStr').val(),
        "useMoney" : $.trim($('#useMoney'+index).val()),
        "ysStr" : $.trim($('#add'+index).attr('data-str'))
      };

      $.ajax({
        type: 'POST',
        url: 'createJsAdd',
        contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        // traditional: true, //传统的方式来序列化数据
        data: JSON.stringify(data),
        success: function (br) {
          window.opener.location.reload();
          if (!br.status) {
            $("#message").html(br.msg);
            alert(br.msg);
            window.location = "queryJsDetials?contractNo="+${model.jsDetail.contractNo};
          }
          else {
            window.location = "queryJsDetials?contractNo="+${model.jsDetail.contractNo};
          }
        },
        error: function (jqXHR, textStatus, errorThrown) {
          // 三个参数：jqXHR对象，错误类型文本，异常详情
          console.log("状态码：", jqXHR.status);
          console.log("textStatus：", textStatus); // timeout / error / parsererror / abort
          console.log("异常：", errorThrown);

          // 拿到后端返回的报错内容（后端返回html/错误报文）
          console.log("后端返回文本：", jqXHR.responseText);

          // 弹窗提示
          alert("请求失败：" + jqXHR.status + "，" + errorThrown);
        }
      });
    }
  }
  <%--alert('${model}');--%>

</script>
</head>
<body>
  <form id="ysList">
    <div class="">
      <div style="width:85%;text-align: center;margin: auto;">
        <p style="text-align: left" class="grad">财务管理 > 结算明细</p>
      </div>
      <div id="message" class="msg">${model.msg}</div>
			<div style="margin-top: 3px;"><div>
        <c:set var="jsInfo" value="${model.jsdetail}"/>
        <table id="jsList" style="width:85%;margin:auto;">
          <tbody>
            <tr>
              <td align="center" width="25%">合同编号：</td>
              <td align="center" width="25%">${model.jsDetail.contractNo}</td>
              <td align="center" width="25%">成交价格：</td>
              <td align="center" width="25%"><fmt:formatNumber value="${model.jsDetail.cjje}" type="currency"/></td>
            </tr>
            <tr>
              <td align="center">结算额一：</td>

              <td align="center"><fmt:formatNumber value="${empty model.jsDetail.khfl ? 0 : model.jsDetail.khfl}" type="currency"/></td>
              <td align="center">定金金额：</td>
              <td align="center"><fmt:formatNumber value="${empty model.jsDetail.dj ? 0 : model.jsDetail.dj}" type="currency"/></td>
            </tr>
            <tr>
              <td align="center">结算额二：</td>
              <td align="center"><fmt:formatNumber value="${empty model.jsDetail.grfl ? 0 : model.jsDetail.grfl}" type="currency"/></td>
              <td align="center">应收金额：</td>
              <td align="center">
                <fmt:formatNumber value="${empty model.jsDetail.ysje ? 0 : model.jsDetail.ysje}" type="currency"/>
              </td>
            </tr>
            <tr>
              <td align="center">加配金额：</td>
              <td align="center">
                <fmt:formatNumber value="${empty model.jsDetail.jpje ? 0 : model.jsDetail.jpje}" type="currency"/>
              </td>
              <td align="center" class="rdd">旧斗抵扣：</td>
              <td align="center" class="rdd">
                <fmt:formatNumber value="${empty model.jsDetail.jddk ? 0 : model.jsDetail.jddk}" type="currency"/>
              </td>
            </tr>
            <tr>
              <td align="center" class="rdd">其他优惠：</td>
              <td align="center" class="rdd">
                <fmt:formatNumber value="${empty model.jsDetail.qtyh ? 0 : model.jsDetail.qtyh}" type="currency"/>
              </td>
              <td align="center">实际应收：</td>
              <td align="center">
                <fmt:formatNumber value="${empty model.jsDetail.sjys ? 0 : model.jsDetail.sjys}" type="currency"/>
              </td>
            </tr>
            <tr>
              <td align="center">开票金额：</td>
              <td align="center">
                <c:choose>
                  <c:when test="${empty model.jsDetail.jsType or model.jsDetail.jsType eq 2}">不开票</c:when>
                  <c:when test="${model.jsDetail.status eq 1}">
                    <div style="text-align: left">
                      <div>状态：<span class="grn">已开</span></div>
                      <div>金额：<fmt:formatNumber value="${model.jsDetail.taxAmount}" type="currency"/></div>
                      <div>抬头：${model.jsDetail.title}</div>
                    </div>
                  </c:when>
                  <c:when test="${model.jsDetail.status eq 0}">
                    <div>
                      <div>状态：<span class="blue">审批中</span></div>
                      <div>金额：<fmt:formatNumber value="${model.jsDetail.taxAmount}" type="currency"/></div>
                      <div>台头：${model.jsDetail.title}</div>
                    </div>
                  </c:when>
                  <c:otherwise><span class="rdd">未开票</span></c:otherwise>
                </c:choose>
              </td>
              <td align="center">实收金额：</td>
              <td align="center">
                <span id="ssjeShow"><fmt:formatNumber value="${empty model.jsDetail.ssje ? 0 : model.jsDetail.ssje}" type="currency"/></span>
                <input type="hidden" id="ssje" value="${model.jsDetail.ssje}">
              </td>
            </tr>
            <tr>
              <td align="center">
                <c:choose>
                  <c:when test="${model.wj eq 1}">${model.jsDetail.dfr}</c:when>
                  <c:otherwise>
                    <input type="text" id="dfr" name="dfr" value="${model.jsDetail.dfr}" placeholder="请输入垫付人">
                  </c:otherwise>
                </c:choose>
              </td>
              <td><textarea id="jsBz" name="jsBz" cols="4" style="margin:auto;width: 100%;min-height: 40px;border-radius: 5px;resize: none">${model.jsDetail.jsBz}</textarea></td>
              <td align="center">多收金额：</td>
              <c:set var="dsje" value="${empty model.jsDetail.dsje ? 0 : model.jsDetail.dsje}"/>
              <td align="center" class="${dsje > 0 ? 'bll' : 'rdd'}">
                <c:choose>
                  <c:when test="${model.wj == 1}"><span class="grn">完结</span></c:when>
                  <c:otherwise>
                    <span id="dsjeShow"><fmt:formatNumber value="${dsje}" type="currency"/></span>
                    <input type="hidden" id="dsje" value="${model.jsDetail.dsje}">
                  </c:otherwise>
                </c:choose>
              </td>
            </tr>
          </tbody>
        </table>

        <c:if test="${not empty requestScope.model.moneyDetails}">
          <c:if test="${model.wj == 0}">
            <div style="margin:auto;margin-top:10px;width: 85%;height: 30px">
              <input style="float: right;margin-right: 50px" type="button" id="commit" value="确认">
              <c:if test="${not empty role.jsqzwj}">
                <input style="float: left;margin-right: 50px;color: #bd2130;font-weight: bold" type="button" id="qzwj" value="强制完结">
              </c:if>
            </div>
          </c:if>

          <div class="" style="margin-top: 10px">
            <div style="width:85%;text-align: center;margin: auto;">
              <p style="text-align: left" class="grad">合同${model.jsDetail.contractNo}收款明细</p>
            </div>
            <table id="dataGrid" style="width: 85%;margin:auto;">
              <thead>
                <tr>
                  <td class="vert" width="3%">序号</td>
                  <td class="vert" width="8%">客户</td>
                  <td class="vert" width="6%">预收账号</td>
                  <td class="vert" width="5%">到账日期</td>
                  <td class="vert" width="8%">转账人</td>
                  <td class="vert" width="4%">类型</td>
                  <td class="vert" width="4%">金额</td>
                  <td class="vert" width="6%">操作</td>
                </tr>
              </thead>
              <tbody>
                <c:set var="total" value="0"/>
                <c:forEach items="${requestScope.model.moneyDetails}" var="ky" varStatus="status">
                  <tr>
                    <td align="center">${status.index+1}</td>
                    <td>${ky.name}</td>
                    <td align="center">${ky.bankName}</td>
                    <td align="center"><fmt:formatDate value="${ky.indate}" pattern="yyyy-MM-dd"/></td>
                    <td align="center">${ky.zzr}</td>
                    <td align="center" style="font-weight: bold">
                      <c:choose>
                        <c:when test="${ky.type eq 1}"><span class="rdd">定金</span></c:when>
                        <c:when test="${ky.type eq 2}">尾款</c:when>
                      </c:choose>

                      <c:choose>
                        <c:when test="${ky.useType eq 1}"><span class="rdd">（销售）</span></c:when>
                        <c:when test="${ky.useType eq 2}">（财务）</c:when>
                      </c:choose>
                    </td>
                    <td align="center"><span><fmt:formatNumber value="${ky.money}" type="currency"/></span></td>

                      <td align="center">
                        <c:if test="${model.wj == 0}">
                        <input type="button" name="back" onclick="backMoney('${ky.listId}', 1)" value="退回" class="blue" title="退到客户名下，可用">&nbsp;&nbsp;&nbsp;&nbsp;
                        <input type="button" name="backup" onclick="backMoney('${ky.listId}', 2)" value="退款" class="rdd" title="退给客户，不可用">
                      </c:if>
                      </td>

                    <c:set var="total" value="${total + ky.money}"/>
                  </tr>
                </c:forEach>
              </tbody>
              <tfoot>
                <tr class="bll">
                  <td style="text-align: center;font-weight: bold" colspan="6">合计</td>
                  <td align="center"><fmt:formatNumber value="${total}" type="currency"/></td>
                  <td></td>
                </tr>
              </tfoot>
            </table>
          </div>
        </c:if>

        <c:if test="${not empty requestScope.kyList}">
          <%--<div style="margin:auto;margin-top:10px;width: 85%;height: 30px">
            <input style="float: right;margin-right: 50px" type="button" id="commit" value="确认">
          </div>--%>
          <div class="" style="margin-top: 10px">
            <div style="width:85%;text-align: center;margin: auto;">
              <p style="text-align: left" class="grad">客户名下可用款项明细</p>
            </div>
            <table id="dataGrid2" style="width: 85%;margin:auto;">
              <thead>
              <tr>
                <td class="vert" width="3%">序号</td>
                <td class="vert" width="14%">预收主题</td>
                <td class="vert" width="9%">预收账号</td>
                <td class="vert" width="5%">到账日期</td>
                <td class="vert" width="10%">转账人</td>
                <td class="vert" width="4%">类型</td>
                <td class="vert" width="5%">可用金额</td>
                <td class="vert" width="5%">选择金额</td>
                <td class="vert" width="5%">操作</td>
              </tr>
              </thead>
              <tbody>
              <c:forEach items="${requestScope.kyList}" var="ky" varStatus="status">
                <tr>
                  <td align="center">${status.index+1}</td>
                  <td>${ky.title}</td>
                  <td align="center">${ky.bankName}</td>
                  <td align="center"><fmt:formatDate value="${ky.indate}" pattern="yyyy-MM-dd"/></td>
                  <td align="center">${ky.zzr}</td>
                  <td align="center" style="font-weight: bold">
                    <c:choose>
                      <c:when test="${ky.type eq 1}"><span class="rdd">定金</span></c:when>
                      <c:when test="${ky.type eq 2}">尾款</c:when>
                    </c:choose>
                  </td>
                  <td align="center"><span id=""><fmt:formatNumber value="${ky.kymoney}" type="currency"/></span></td>
                  <td align="center">
                    <input style="text-align: right;width: 80px" id="useMoney${status.index}" type="text" name="useMoney" autocomplete="off" data-idstr="${ky.idStr}" data-money="${ky.kymoney}" onkeyup="this.value=this.value.replace(/[^\d]/g,'');if(this.value[0]==='0')this.value=''">
                  </td>
                  <td align="center"><input type="button" id="add${status.index}" name="add" onclick="addMoney('${status.index}')" data-str="${ky.idStr}" value="结算" class="blue" title="只结算该笔金额"></td>
                </tr>
              </c:forEach>
              </tbody>
            </table>
          </div>
        </c:if>
			</div>
    </div>
    <input type="hidden" id="jsStr" value="${model.jsDetail.idStr}">
    <%--<input type="text" id="ys" name="ysje" value="${jsInfo.ys}">--%>
    </div>
  </form>
</body>
</html>