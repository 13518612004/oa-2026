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
      var ysje = Number($('#ysje').val());
      var jpje = Number($('#jpje').val());
      var jddk = Number($('#jddk').val());
      var qtyh = Number($('#qtyh').val());

      $('#sjys').val(Number(ysje + jpje - jddk - qtyh));
      $('#sjysdx').html(daxie($('#sjys').val()));
      $('#cha').html(formatNumber( Number($('#ssje').val()) - Number($('#sjys').val())));
    });



    $('[name=userMoney]').keyup(function () {
      console.log($(this).attr('data-money')+$(this).attr('data-idStr'));

      var cuMoney = Number($(this).val());
      var maxMoney = Number($(this).attr('data-money'));
      if (cuMoney >= maxMoney) {
        $(this).val(maxMoney);
      }

      var sumMoney = 0;
      $('[name=userMoney]').each(function () {
        sumMoney += Number($(this).val());
      });

      $('#ssje').val(sumMoney);
      $('#ssjedx').html(daxie(sumMoney));
      $('#cha').html(formatNumber( sumMoney - Number($('#sjys').val())));
    });

    $('#commit').click(function () {
      var ssje = $('#ssje').val();
      if (ssje === '0' || ssje !== '' && Number(ssje) > 0) {
        if (confirm('确定要结算吗？')) {

          $('#useMoney').val('');
          var useMoneyStr = "";
          $('[name=userMoney]').each(function () {
            var thisVal = $.trim($(this).val());
            if (thisVal !== '') {
              useMoneyStr += $(this).attr('data-idstr') + '@' + thisVal + ",";
            }
          });
          $('#useMoney').val(useMoneyStr.slice(0, -1));
          $.ajax({
            type: 'POST',
            url: 'createJs',
            // contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            // traditional:true, //传统的方式来序列化数据
            data: $("form").serialize(),
            success: function (br) {
              $('[name=userMoney]').each(function () {
                $(this).val('');
              });

              if (!br.status) {
                $("#message").html(br.msg);
                alert(br.msg);
              }
              // else {
                // 1. 刷新主页面（重载）
                window.opener.location.reload();

                /*// 2. 主页面跳转到指定url
                window.opener.location.href = '/xxx/list.html';

                // 3. 替换历史跳转（回退不到上一页）
                window.opener.location.replace('/xxx/list.html');

                // 4. 刷新 + 关闭子窗口（提交后常用）
                window.opener.location.reload();
                window.close();*/


                window.location = '/oa/income/queryJsDetials?contractNo='+$('#contractNo').val();
              // }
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
      else {
        alert("请输入尾款！");
      }
    });
  });

  /*// 计算金额
  function calcMoney() {
    var syje = Number($('#syje').val());
    var jpje = Number($('#jpje').val());
    var jddk = Number($('#jddk').val());
    var qtyh = Number($('#qtyh').val());

    $('#sjys').val(Number(syje + jpje - jddk - qtyh));
  }*/
</script>
</head>
<body>
  <form id="ysList">
    <div class="">
      <div style="width:85%;text-align: center;margin: auto;">
        <p style="text-align: left" class="grad">财务管理 > 结算明细</p>
      </div>
      <div id="message" class="msg">${message}</div>
			<div style="margin-top: 3px;"><div>
				<%--<div id="conDetail" class="">--%>
					<%--<div style="width: 100%;height:500px;overflow: auto;margin-top: 10px">--%>
        <table id="jsList" style="width:85%;margin:auto;">
          <tbody>
            <tr>
              <td align="center" width="25%">合同编号：</td>
              <td align="center" width="25%">${jsInfo.contractNo}</td>
              <td align="center" width="25%">成交价格：</td>
              <td align="center" width="25%"><fmt:formatNumber value="${jsInfo.cjj}" type="currency"/></td>
            </tr>
            <tr>
              <td align="center">结算额一：</td>
              <td align="center"><fmt:formatNumber value="${empty jsInfo.khfl ? 0 : jsInfo.khfl}" type="currency"/></td>
              <td align="center">定金金额：</td>
              <td align="center">
                <%--<fmt:formatNumber value="${empty jsInfo.dj ? 0 : jsInfo.dj}" type="currency"/>--%>
                <c:if test="${not empty jsInfo.yssyList}">
                  <c:forEach items="${jsInfo.yssyList}" var="yssy">
                    <fmt:formatNumber value="${yssy.money}" type="currency"/>（${yssy.remark}）<br>
                    ${yssy.zzr}<br>
                  </c:forEach>
                </c:if>
              </td>
            </tr>
            <tr>
              <td align="center">结算额二：</td>
              <td align="center"><fmt:formatNumber value="${empty jsInfo.grfl ? 0 : jsInfo.grfl}" type="currency"/></td>
              <td align="center">应收金额：</td>
              <td align="center">
                <fmt:formatNumber value="${empty jsInfo.ys ? 0 : jsInfo.ys}" type="currency"/>
                <input type="hidden" id="ysje" name="ysje" value="${jsInfo.ys}">
              </td>
            </tr>
            <tr>
              <td align="center">加配金额：</td>
              <td align="center">
                <input class="jsje" style="text-align: right;width: 80px" maxlength="6" type="text" id="jpje" name="jpje" placeholder="金额  " value="0" onkeyup="$('#jpjedx').html(daxie(this.value));this.value=this.value.replace(/[^\d]/g,'');if(this.value[0]==='0')this.value='0'"><br>
                <span id="jpjedx" style="font-weight: bold"></span>
              </td>
              <td align="center" style="color: darkred">旧斗抵扣：</td>
              <td align="center">
                <input class="jsje" style="text-align: right;width: 80px;color: darkred" maxlength="6" type="text" id="jddk" name="jddk" placeholder="金额  " value="0"  onkeyup="$('#jddkdx').html(daxie(this.value));this.value=this.value.replace(/[^\d]/g,'');if(this.value[0]==='0')this.value='0'"><br>
                <span id="jddkdx" style="color: darkred;font-weight: bold"></span>
              </td>
            </tr>
            <tr>
              <td align="center" style="color: darkred">其他优惠：</td>
              <td align="center">
                <input class="jsje" style="text-align: right;width: 80px;color: darkred" maxlength="6" type="text" id="qtyh" name="qtyh" placeholder="金额  " value="0" onkeyup="$('#qtyhdx').html(daxie(this.value));this.value=this.value.replace(/[^\d]/g,'');if(this.value[0]==='0')this.value='0'"><br>
                <span id="qtyhdx" style="color: darkred;font-weight: bold"></span>
              </td>
              <td align="center">实际应收：</td>
              <td align="center">
                <input style="text-align: right;width: 80px" maxlength="6" type="text" id="sjys" name="sjys" placeholder="金额  " value='<fmt:formatNumber value="${jsInfo.ys}" pattern="##.00"/>' readonly onkeyup="$('#sjysdx').html(daxie(this.value));this.value=this.value.replace(/[^\d]/g,'');if(this.value[0]==='0')this.value='0'"><br>
                <span id="sjysdx" style="font-weight: bold"></span>
              </td>
            </tr>
            <tr>
              <td align="center">开票金额：</td>
              <td align="center">
                <%--<input style="text-align: right;width: 80px" maxlength="6" type="text" id="kpje" name="kpje" placeholder="金额  " onkeyup="$('#kpjedx').html(daxie(this.value))"><br>
                <span id="kpjedx" style="color: red;font-weight: bold"></span>--%>
                <c:choose>
                  <c:when test="${empty jsInfo.jsType or jsInfo.jsType eq 2}"><span class="rdd">无需开票</span></c:when>
                  <c:otherwise>
                    <c:choose>
                      <c:when test="${jsInfo.status eq 1}">
                        <div style="text-align: left">
                          <div>状态：<span class="grn">已开</span></div>
                          <div>金额：<fmt:formatNumber value="${jsInfo.taxAmount}" type="currency"/></div>
                          <div>台头：${jsInfo.title}</div>
                        </div>
                      </c:when>
                      <c:when test="${jsInfo.status eq 0}">
                        <div>
                          <div>状态：<span class="blue">审批中</span></div>
                          <div>金额：<fmt:formatNumber value="${jsInfo.taxAmount}" type="currency"/></div>
                          <div>台头：${jsInfo.title}</div>
                        </div>
                      </c:when>
                      <c:otherwise><span class="rdd">未开票</span></c:otherwise>
                    </c:choose>
                  </c:otherwise>
                </c:choose>
              </td>
              <td align="center">实收金额：</td>
              <td align="center">
                <input style="text-align: right;width: 80px" maxlength="6" type="text" id="ssje" name="ssje" placeholder="金额  " value="0" readonly onkeyup="$('#ssjedx').html(daxie(this.value))"><br>
                <%--<input type="text" id="ssje" name="ssje">--%>
                <span id="ssjedx" style="font-weight: bold"></span>
              </td>
            </tr>
            <tr>
              <td align="center"><input type="text" name="dfr" style="text-align: center" placeholder="输入垫付人名"></td>
              <td><textarea id="jsBz" name="jsBz" cols="4" style="margin:auto;width: 100%;min-height: 40px;border-radius: 5px;resize: none" placeholder="输入备注信息"></textarea></td>
              <td align="center">多收金额：</td>
              <td align="center"><span id="cha" style="color:#1a73e8;font-weight: bold"><fmt:formatNumber value="${cha}" type="currency"/></span></td>
            </tr>
          </tbody>
        </table>

          <div style="margin:auto;margin-top:10px;width: 85%;height: 30px">
            <input style="float: right;margin-right: 50px" type="button" id="commit" value="确认">
          </div>
        <c:if test="${not empty requestScope.kyList}">
          <div class="detail" style="margin-top: 10px">
            <table id="dataGrid" style="width: 85%;margin:auto;">
              <thead>
                <tr>
                  <td class="vert" width="3%">序号</td>
                  <td class="vert" width="14%">预收主题</td>
                  <td class="vert" width="8%">预收账号</td>
                  <td class="vert" width="5%">到账日期</td>
                  <td class="vert" width="10%">转账人</td>
                  <td class="vert" width="4%">类型</td>
                  <td class="vert" width="6%">可用金额</td>
                  <td class="vert" width="10%">选择金额</td>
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
                        <input style="text-align: center" type="text" name="userMoney" autocomplete="off" data-idstr="${ky.idStr}" data-money="${ky.kymoney}" onkeyup="this.value=this.value.replace(/[^\d]/g,'');if(this.value[0]==='0')this.value=''">
                    </td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </c:if>

        <c:if test="${empty requestScope.kyList}">
          <div style="margin-top:10px;text-align: center;color: #bd2130; font-weight: bold">请先添加尾款再结算！</div>
        </c:if>
			</div>
    </div>
    <input type="hidden" name="contractIdStr" value="${jsInfo.contractIdStr}">
    <input type="hidden" id="contractNo" name="contractNo" value="${jsInfo.contractNo}">
    <input type="hidden" id="ys" name="ysje" value="${jsInfo.ys}">
    <input type="hidden" id="useMoney" name="useMoney" value="${jsInfo.ys}">
    </div>
  </form>
</body>
</html>