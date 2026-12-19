<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>首达汽车企业管理</title>

<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>"type="text/css">
<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">
<%--<link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>"type="text/css">--%>
<link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
<link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">
<link rel="stylesheet" href="<c:url value="/css/datebox.css"/>" type="text/css">

<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
<%--<script type="text/javascript" src="<c:url value='/js/dateTimePicker.js'/>"></script>--%>
<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/datebox.js'/>"></script>

<style type="text/css">
body {
	font-size: 16px
}

input::-webkit-outer-spin-button,
input::-webkit-inner-spin-button { // chrome
     -webkit-appearance: none;
     appearance: none;
     margin: 0;
}
input::-webkit-inner-spin-button{
      -webkit-appearance:textfield;
}
input[type="number"]{
      -moz-appearance:textfield;
}

</style>
<script type="text/javascript">
	$(function() {

		$('form').on('focus', 'input[type=number]', function (e) {
			  $(this).on('mousewheel.disableScroll', function (e) {
			    e.preventDefault();
			  });
			});
			
		$('form').on('blur', 'input[type=number]', function (e) {
			  $(this).off('mousewheel.disableScroll');
			});
		
		$("input[type='number']").each(function(i) {
			 $(this)[0].addEventListener('DOMMouseScroll', MouseWheel, false);
	      function MouseWheel(event) {
	          event = event || window.event;
	          event.preventDefault();
	      }
		});

    // 初始化日历盒
    $('.datebox').mdater();
		
		$("#home").click(function() {
			$("body").mLoading();
			window.location = "/oa/contract/init";
		});

		$('#queryCompany').click(function () {

		  let company = $.trim($('#companyName').val());
		  if (company.length === 0) {
		    alert("客户名称不能为空！");
		    return;
      }

      $.ajax({
        type: 'POST',
        url: 'getCompany',
        contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        // traditional:true, //传统的方式来序列化数据
        data: JSON.stringify({"company": company}),
        success: function (br) {
          if (br) {
            let opt = "<option value=''>请选择</option>";
            $('#company option').remove();

            for (const item of br) {
              (opt += "<option value = "+item.ord+">"+item.name+"</option>");
						}
            $('#company').append(opt);
            $('#company').selectmenu("refresh");
          }
        },
        error: function(jqXHR, textStatus, errorThrown){
          // 三个参数：jqXHR对象，错误类型文本，异常详情
          console.log("状态码：", jqXHR.status);
          console.log("textStatus：", textStatus); // timeout / error / parsererror / abort
          console.log("异常：", errorThrown);
          // 拿到后端返回的报错内容（后端返回html/错误报文）
          console.log("后端返回文本：", jqXHR.responseText);
          // 弹窗提示
          alert("请求失败：" + jqXHR.status);
        }

      });
    });

    $('#company').change(function () {
      var indateStr = $("#indateStr").val();

      if (indateStr === '') {
        $("#data").html('1、请选择【到账日期】！');
        $("#infoP").click();
      }
      else {
        // 页面显示客户名称
        $("#companyName").val($(this).find("option:selected").text());

        $("#titleStr").html($("#companyName").val()+indateStr.replace(/-/g, ''));
      }
    });

		// 提交
		$("#commit").click(function() {

			// 验证必输项不得为空
			var serId = 0;
			var info = "";
			// 预收主题
			if ($.trim($("#titleStr").html()) == "") {
				serId++;
				info += spliceInfo(serId, "预收主题");

			}

			// 客户名称
      if ($("#company").val().trim() == "") {
        serId++;
        info += spliceInfo(serId, "客户名称"); //serId + "、【客户名称】不能为空！<br>\n"
      }
      // 到账日期
      if ($("#indateStr").val().trim() == "") {
        serId++;
        info += spliceInfo(serId, "到账日期"); // serId + "、【到账日期】不能为空！<br>\n"
      }
      // 金额
      if ($("#money").val().trim() == "") {
        serId++;
        info += spliceInfo(serId, "金额");//serId + "、【金额】不能为空！<br>\n"
      }
      // 转账人
      if ($("#zzr").val().trim() == "") {
        serId++;
        info += spliceInfo(serId, "转账人"); // serId + "、【转账人】不能为空！<br>\n"
      }

      // 显示提示信息
      if (info.length > 0) {
    	  $("#data").html(info);
    	  $("#infoP").click();
      }
      else {

        let type = $("#type").find("option:selected").text();
        if (confirm("您确定要提交【"+type+"】吗")) {

          showLoader();
          $("#title").val($("#titleStr").html());

          if ($("#id").val() == "") {
            commit2("ysmaintain", "createYs");
          }
          else {
            commit2("ysmaintain", "updateYs");
          }
        }
      }
		});

		// 大写显示
		$("#money").keyup(function () {
			$("#jedx").html(daxie($("#money").val()));
    });

    // 若money不为空，显示大写
    if ($("#money").val() != "") {
      $("#money").keyup();
    }

		// 如果回传日期不为空，则显示回传日期
		if($("#mydate").val() != "") {
		  $("#indateStr").val($("#mydate").val());
		}

    // 加载图片
    // getImageIds();

		$('#cjbz').change(function () {
			if ($(this).val() != '人民币') {
				$('#rate').attr('readonly', false);
				$('#rate').val('');
				$('#rate').focus();
			}
			else {
				$('#rate').attr('readonly', true);
				$('#rate').val(1);
			}
		});

		// 若成交币种不是人民币，则汇率可编辑
		if ($('#cjbz').val() != '人民币') {
			$('#rate').attr('readonly', false);
		}
	});
	// $ end

  // 客户名称点击事件
  comClick = function(obj) {
    var indateStr = $("#indateStr").val();

    if (indateStr === '') {
      $("#data").html('1、请选择【到账日期】！');
      $("#infoP").click();
    }
    else {
      // 页面显示客户名称
      $("#companyName").val($("#"+obj.id).text());
      // 客户id
      $("#company").val(obj.id);

      //backTop();
      // alert(indateStr.replace(/-/g, ''));
      $("#titleStr").html($("#companyName").val()+indateStr.replace(/-/g, ''));
    }

    // 关闭panel
    $("#overlayPanel").panel("close");
  };

  document.addEventListener('keydown', (e) => {
    if (e.key === 'Enter') {
      console.log('全局回车');
      $('#queryCompany').click();
    }
  });

	// 验证汇率小数
	function testRate(obj) {
		const reg = new RegExp(/^([1-9]+[\d]*(.[0-9]{1,2})?)$/);
		if (!reg.test(obj.value)) {
			obj.value = "";
			alert("请输入不超过2位小数的正数！");
		}
	}
</script>
</head>
<body>
	<div data-role="page" id="page1">	
		<form id="ysmaintain"  data-ajax="false">
		<div data-role="header" data-position="fixed">
			<a href="#myConfirm" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
			<h1>预收提报</h1>
			<a href="#" onclick="backTop()" data-position-to="window"  data-rel="popup" data-icon="arrow-u" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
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
			<div class="ui-field-contain">
	      <label style="width:100%;">预收主题：<span id="titleStr" name="title">
					<c:if test="${empty ys.title}">自动生成</c:if>${ys.title}
				</span></label>
				<input type="hidden" id="title" name="title" value="${ys.title}">
        <%--<div id="title" name="title"></div>--%>

        <div class="ui-grid-a">
          <label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户名称：</label>
          <div class="ui-block-a" style="width:85%">
            <input type="text" name="companyName" id="companyName" value="${ys.companyName}" placeholder="点击右侧查询按钮选择客户">
            <%--<input type='hidden' id="company" name="company" value="${ys.company}">--%>
            <select id="company" name="company">
              <option value="${ys.company}">${ys.companyName}</option>
            </select>
          </div>
          <div class="ui-block-b" style="width:15%">
            <a href="#" data-role="button" data-icon="search" id="queryCompany" data-iconpos="notext"></a>
          </div>
        </div>

		    <!-- 客户列表开始 -->
			  <div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
		      <h2>我的客户</h2>
		      <div class="ui-filterable">
	          <input id="myFilter" data-type="search" placeholder="根据名称搜索..">
		      </div>
					<ul id="customerList" data-role="listview" data-filter="true" data-input="#myFilter" data-autodividers="true" data-inset="true">
					  <c:forEach items="${requestScope.customers}" var="customer">
							<li>
							  <a href="#" onclick="comClick(this);" id="${customer.ord}">${customer.name}</a>
							</li>
					  </c:forEach>
					</ul>
					<c:if test="${empty requestScope.customers}">
					 <div>查无资料！<p style="color:red;font-weight:bold;">请到ERP中添加客户信息！</p></div>
					</c:if>
	      </div>
	      <!-- 客户列表结束-->

				<div class="ui-grid-a datebox">
	        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>到账日期：</label>
        	<input type="text" id="indateStr" name="indateStr" readonly value="${currentDate}">
				</div>
				<input type="hidden" id="mydate" value="<fmt:formatDate value="${ys.indate}" pattern="yyyy-MM-dd"/>">

        <%--日期变更事件--%>
        <script type="text/javascript">
          document.getElementById("indateStr").onchange = function() {
            var indateStr = $("#indateStr").val();
            if (indateStr == '') {
              $("#data").html('1、请选择【到账日期】！');
              $("#infoP").click();
            }
            else {
              $("#titleStr").html($("#companyName").val()+indateStr.replace(/-/g, ''));
            }
          }
        </script>

	      <label style="margin-top:.8em;width:100%;">收款类型：</label>
	      <select id="type" name="type">
					<option value="1" <c:if test="${ys.type eq 1}">selected</c:if>>合同定金</option>
          <option value="2" <c:if test="${ys.type eq 2}">selected</c:if>>合同尾款</option>
					<%--<option value="3" <c:if test="${ys.type eq 3}">selected</c:if>>合作保证金</option>--%>
        </select>

        <label style="margin-top:.8em;width:100%;">收款账号：</label>
        <select id="account" name="account">
          <c:forEach items="${banks}" var="bank">
            <option value="${bank.account}" <c:if test="${ys.account eq bank.account}">selected</c:if>>${bank.name}</option>
          </c:forEach>
        </select>

				<label style="margin-top:.8em;width:100%;">成交币种：</label>
				<select id="cjbz" name="cjbz">
					<option value="人民币">人民币</option>
					<option value="美元" <c:if test="${ys.cjbz eq '美元'}">selected</c:if>>美元</option>
				</select>

				<label style="margin:.8em 0;width:100%;"><span class="red">*</span>约定汇率：</label>
				<c:set value="1" var="rate"/>
				<c:if test="${not empty ys.rate}">
					<fmt:formatNumber value='${ys.rate}' pattern="#.#" var="rate" />
				</c:if>
				<input type="number" id="rate" name="rate" onkeydown="if(value.length>7) value=value.slice(0,7)" onkeyup="testRate(this)" value="${rate}" readonly >

	      <label style="margin:.8em 0;width:100%;"><span class="red">*</span>金额：&nbsp;&nbsp;<span id="jedx" style="color:red;font-weight:bold"></span></label>
        <input type="number" id="money" name="money" onkeydown="if(value.length>7) value=value.slice(0,7)" placeholder="人民币" onkeyup="zzs(this)"
			 		value='<fmt:formatNumber value="${ys.money}"  pattern="##"/>'>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>转账人：</label>
        <input type="text" id="zzr" name="zzr" value="${ys.zzr}">

        <label style="margin-top:.8em;width:100%;">备注：</label>
        <textarea id="remark" name="remark">${ys.remark}</textarea>

				<%--上传图片组件--%>
				<c:import url="../common/uploadImg.jsp"/>
				<%--上传图片组件结束--%>

				<a style="margin-top:.8em;" href="#" id="commit"  data-role="button" data-ajax="false">提交</a>
			  <div style="height:20px;"></div>
	    </div>
	  </div>

			<%--用于带出图片--%>
			<input type="hidden" id="funId" value="${ys.id}">
			<%--预收id--%>
			<input type="hidden" id="id" name="id" value="${ys.id}">
	</form>

 </div>
</body>
</html>