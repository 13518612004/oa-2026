<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%-- 出库审批 --%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
<link rel="stylesheet" href="<c:url value="/css/datebox.css"/>" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/datebox.js'/>"></script>
<style type="text/css">
body {
	font-size: 16px
}

.even{background:#E9E9E9;} /*D5EBF9*/
 
.odd{background:#FFFFEE;}

.htlb {
  cursor:pointer;
  display:inline-block;
  width:100%;
}
.htlb:hover{background:#E3F2BB;}

/*文本居中*/
.tc {text-align:center;}
.redColor {color: red}

</style>
<script type="text/javascript">
	$(function() {

	  $('#dateSp').mdater();
		// 隔行变色
		$("tbody tr:even").addClass("even");

		$("#home").click(function () {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});

		$("#checkInfo").click(function () {
      // 验证必输项不得为空
      var serId = 0;
      var info = "";

      $("[name=spCount]").each(function () {
          var sumKu = ($(this).attr("sumKu") != '') ? Number($(this).attr("sumKu")) : 0;
          // alert($(this).val());
          // alert(sumKu);
          if ($(this).val() > sumKu) {
              serId++;
              info += spliceInfo(serId, $(this).attr("pId"), "库存不足！");
          }
      });

      if ($('[name="spjg"]:checked').val() == 2 && $.trim($('#intro2').val()) == '') {
          serId++;
          info += spliceInfo(serId, "审批意见");
      }

      var spTotal = 0;
      // 审批结果同意时，判断审批数不能大于库存数。
      if ($('[name="spjg"]:checked').val() === 3) {
        // 判断审批数是否超库存数
        $('input[name="spCounts"]').each(function () {
            var sp = Number($(this).val());
            var kc = Number($(this).attr("sumKu"));
            var bh = $(this).attr("pId");

            if (sp > kc) {
                serId++;
                info += spliceInfo(serId, bh, "超过库存数");
            }

            spTotal += sp;
            console.log('spTotal:'+spTotal)
        });
      }

      // 总审批数不能为零
      if (spTotal === 0 && $('[name="spjg"]:checked').val() === 3) {
          serId++;
          info += spliceInfo(serId, "审批数", "审批总数不能为零");
      }

      // 显示提示信息
      if (info.length > 0) {
          $("#data").html(info);
          $("#infoP").click();
      }
      else {
          $('#showConfirm').click();
      }
    });
		// 确认提交
		$('#queding').click(function () {
      $('#queding').hide();
      commit2("myform", "createSpKuout");
    });

    // 查询品库存信息
    $('a[name="zhiding"').click(function () {
      var id = $(this).attr('id');
      var pid = $(this).attr('pid');
      if (pid == $('#pid').val()) {
        return;
      }
      else {
        $('#pid').val(pid);
      }
      $('#phead p').remove();
      $('#phead').append(
          "<p>名称："+$(this).attr('pname')+"</p>"+
          "<p>规格："+$(this).attr('ptype')+"</p>"
      );

      var spCountId = $(this).attr('spc');

      $.ajax({
        type: 'post',
        url: 'queryKuInfoForSp',
        contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        data: JSON.stringify({"ord":$(this).attr('pid')}),
        dataType:"json",
        cache: false, // 不缓存
        processData: false, // jquery 不处理发送的数据
        success: function (result) {
          // console.log(result);
          if (result != null) {
            $('#kuInfo div').remove();
            $('#kuInfo a').remove();

            var i = 0;
            for (i in result) {
              var div = "<div style='border: .1em #DDDDDD solid;border-radius: .3em;margin-top:.2em'>"
                  +"<p>仓库：" + result[i].ckName + "</p>"
                  +"<p>供应商：" + result[i].gysName + "</p>"
                  +"<p>批号：" + result[i].ph + "</p>"
                  +"<p>库存：" + result[i].num2 + "</p>"
                  +"<span style='color:blue'>审批数：<span><input type='number' kid="+result[i].id+" num2="+result[i].num2+" name='kucunMx'>"
                  +"</div>";
              $('#kuInfo').append(div);
            }
            $('#kuInfo').append('<a href="#" data-role="button" id="close" onclick="_sumCount(\'kucunMx\', \''+spCountId+'\', \''+id+'\')" data-role="button">确定</a>').trigger("create");
          }
          else {
            alert('查无资料！');
          }
        },
        error: function (data) {
          console.log("失败啦：" + data);
          console.log(data);
        }
      });
    });
  });

  function _sumCount(kucun, spCount, id) {
    var sumSp = 0;
    var flag = true;
    var tex = '';
    $('input[name="' + kucun + '"]').each(function () {
      var kc = ($(this).val() !== '') ? parseFloat($(this).val()) : 0;
      if (kc > parseFloat($(this).attr('num2'))) {
        alert ('库存不足！');
        flag = false;
        return false;
      }
      else {
        sumSp += kc;
        tex += $(this).attr('kid') + '&' + kc +';';
      }
    });

    if (flag) {
      $(spCount).val(sumSp);
      $(spCount).attr('readonly', true);
      $('#'+id).text('已指定：'+sumSp);
      $('#y'+id).val(tex);
      $('#kcPanel').panel('close');
    }
  }
</script>
</head>
<body>
	<div data-role="page" id="page1">
		<form id="myform" data-ajax="false">
			<div data-role="header" data-position="fixed">
				<a href="#myConfirm" id="home" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
				<h1>出库审批</h1>
				<%--<a href="#searchPanel" data-icon="search" data-position-to="window" data-rel="popup" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-search ui-btn-icon-left">检索</a>--%>
			</div>
			<c:if test="${not empty message}">
				<div data-role="content" style="color:red">${message}</div>
			</c:if>

      <%-- 提示信息 --%>
      <a href="#info" id="infoP" data-rel="popup" data-position-to="window" data-role="none"></a>
      <div id="info" data-role="popup">
        <h3>请完善以下数据：</h3>
        <p id="data" style="color:red"></p>
      </div>
      <%-- 提示信息 --%>

			<div data-role="content">
      <c:if test="${not empty requestScope.mapData}">
					<table data-role="table" data-mode="" class="ui-responsive" id="myTable">
					  <tbody>
            <tr>
              <td>出库主题：</td>
              <td>${mapData.kuout.title}</td>
            </tr>
            <tr>
              <td>出库编号：</td>
              <td>${mapData.kuout.ckbh}</td>
            </tr>
            <tr>
              <td>领料单位：</td>
              <td>${mapData.kuout.lldw}</td>
            </tr>
            <tr>
              <td>申请人员：</td>
              <td>${mapData.kuout.sqName}</td>
            </tr>
            <tr>
              <td>申请日期：</td>
              <td><fmt:formatDate value="${mapData.kuout.date7}" pattern="yyy-MM-dd HH:mm"/></td>
            </tr>
            <tr>
              <td>出库概要：</td>
              <td>${mapData.kuout.intro}</td>
            </tr>
            <tr>
              <td colspan="2" style="background-color:#EAF5FF;font-weight: bold;height: 2em">出库明细</td>
            </tr>
            <c:forEach items="${requestScope.mapData.kuoutSqList}" var="sq" varStatus="status">
              <tr>
                <td>名称：</td>
                <td>${sq.pName}&nbsp;（${sq.pNo}）</td>
              </tr>
              <tr>
                <td>规格：</td>
                <td>${sq.pType}<c:if test="${empty sq.pType}">无</c:if></td>
              </tr>
              <tr>
                <td style="display: table-cell;vertical-align: middle">库存数：</td>
                <td>
                  <c:set var="kcSum" value="0"/>
                  <c:forEach items="${sq.myList}" var="kc">
                    <span>${kc.ck}：<fmt:formatNumber value="${kc.sumKu}" pattern="#.#"/>${kc.pUnit}</span><br>
                    <c:set var="kcSum" value="${kcSum + kc.sumKu}"/>
                  </c:forEach>
                  <span style="color: blue">总库存：<fmt:formatNumber value="${kcSum}" pattern="#.#"/>${sq.pUnit}</span>
                </td>
              </tr>
              <tr>
                <td>申请数：</td>
                <td <c:if test="${sq.sqNum > kcSum}">style="color: red;font-weight: bold"</c:if>><fmt:formatNumber value="${sq.sqNum}" pattern="#.#"/>${sq.pUnit}</td>
              </tr>
              <tr style="border-bottom: 2px solid #468FA9">
                <td style="color: blue;display: table-cell;vertical-align: middle">审批数：</td>
                <td>
                  <div class="ui-grid-a">
                    <div class="ui-block-a" style="width: 25%;">
                      <input type="number" id="spCount${status.index}" name="spCounts" style="color: blue" pId="${sq.pNo}" sumKu="${kcSum}" value='<fmt:formatNumber value="${sq.sqNum}" pattern="#.#"/>'>
                      <input type="hidden" name="pids" value="${sq.pId}">
                    </div>
                    <div class="ui-block-b" style="width: 25%;margin-top: 1em;padding-left: .3em"><span>${sq.pUnit}</span>
                    </div>
                    <div class="ui-block-c" style="width: 40%;margin-top: 1em;padding-left: .3em">
                      <input type="hidden" id="yzd${status.index}" name="yzd" value="0">
                      <a id="zd${status.index}" name="zhiding" href="#kcPanel" pid="${sq.pId}" spc="#spCount${status.index}" pname="${sq.pName}" ptype="${sq.pType}<c:if test='${empty sq.pType}'>无</c:if>">指定</a>
                    </div>
                  </div>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>

        <label>审批结果：</label>
        <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
          <label><input type="radio" name="spjg" id="spjg1" value="3" checked mytxt="同意"><span>同意</span></label>
          <label><input type="radio" name="spjg" id="spjg2" value="2" mytxt="否决"><span>否决</span></label>
        </fieldset>
        <label>审批意见：</label>
        <input type="text" id="intro2" name="intro2" maxlength="100">
        <label>审批日期：</label>
        <input type="text" id="dateSp" name="dateSp" value="${dateSp}" readonly>
        <input type="button" id="checkInfo" value="提交">
        <a href="#myConfirm" id="showConfirm" class="ui-btn ui-btn-icon-notext" style="display: none" onclick="$('#spyj').html($('[name=\'spjg\']:checked').attr('mytxt'))" data-rel="popup"></a>
      </c:if>

      <!-- 提示信息开始 -->
      <div data-role="popup" id="myConfirm" data-dismissible="false" data-position-to="window" data-transition="slideup" data-overlay-theme="b">
        <div data-role="header"><h1>温馨提示</h1></div>
        <div data-role="main" class="ui-content">
          <p style=";float:right;margin-right:20px">审批意见为【<span style="color:red" id="spyj"></span>】</p>
          <h3>您确定要提交吗？</h3>
        </div>
        <div class="ui-grid-a" style="width: 100%">
          <div class="ui-block-a" style="width:50%;text-align:center;">
            <a data-rel="back" class="ui-btn ui-btn-inline ui-corner-all">取消</a>
          </div>
          <div class="ui-block-b" style="width:50%;text-align:center;">
            <a id="queding" class="ui-btn ui-btn-inline">确定</a>
          </div>
        </div>
      </div>
      <!-- 提示信息结束 -->

      <c:if test="${empty requestScope.mapData}">
      <div>查无资料！</div>
      </c:if>
			</div>

      <%--库存详情--%>
      <div data-role="panel" id="kcPanel" data-display="push" data-position="right" data-position-fixed="true">
        <div id="phead" style="border: .1em #DDDDDD solid;border-radius: .3em;padding: 0em .3em">
          <%--<p>名称：<span style="color: #3388CC" id="yxje">0</span><span style="color: #3388CC">元</span></p>--%>
          <%--<p>规格：<span style="color: #3388CC" id="dxdj"></span></p>--%>
        </div>
        <%--<div class="ui-filterable">--%>
          <%--<input id="djFilter" data-type="search" placeholder="根据转账人搜索..">--%>
        <%--</div>--%>
        <%--<ul id="companyYs" data-role="listview" data-filter="true" data-input="#djFilter" data-autodividers="true" data-inset="true"></ul>--%>
        <%--<div id="kuInfo" data-role="content" style="border: .1em #DDDDDD solid;border-radius: .3em"></div>--%>
        <div id="kuInfo" style="margin-top: 0.2em"></div>
        <%--<a href="#" id="close" onclick="$('#kcPanel').panel('close');" data-role="button">关闭</a>--%>
      </div>
      <%--库存详情 end --%>
	    <%--footer --%>
	    <%--<div id="footer" data-role="footer" data-position="fixed">--%>
		    <%--<div data-role="navbar">--%>
		      <%--<ul>--%>
	          <%--<li>--%>
              <%--&lt;%&ndash;顶端&ndash;%&gt;--%>
	            <%--<a href="#" onclick="backTop()" data-icon="arrow-u"></a>--%>
	          <%--</li>--%>
	          <%--<li>--%>
              <%--&lt;%&ndash;主页&ndash;%&gt;--%>
              <%--<a href="#" onclick="window.location='/oa/contract/init'" data-icon="home"></a>--%>
            <%--</li>--%>
		      <%--</ul>--%>
		    <%--</div>--%>
	    <%--</div>--%>

      <input type="hidden" name="ord" value="${mapData.kuout.ord}">
      <input type="hidden" name="complete1" value="1">
      <input type="hidden" name="status" value="4">
      <input type="hidden" id="pid">
    </form>
  </div>
</body>
</html>