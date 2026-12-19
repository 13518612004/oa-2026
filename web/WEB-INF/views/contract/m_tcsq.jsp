<%@ page language="java" contentType="text/html; charset=utf-8"
				 pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<%--调车申请--%>

<html>
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>首达汽车企业管理</title>

	<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>"type="text/css">
	<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">
	<link rel="stylesheet" href="<c:url value='/css/dateTimePicker.css'/>"type="text/css">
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
		.tc {text-align:center;}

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

      onFocus("contractNo");

      // 回车关闭事件
      $(document).keydown(function (event) {
        if (event.keyCode == 13) {
          $('#close').click();
        }
      });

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

      $("#home").click(function () {
        $("body").mLoading();
        window.location = "/oa/contract/init";
      });

      // 合同号长度到11时，触发查询
      $("#contractNo").keyup(function () {
        var val = $(this).val();

        var len = 11;
				if (val.startsWith('D') || val.startsWith('d')) {
				  len = 12;
				}

        var lastNum = len-$(this).val().length;
        console.log("lastNum:"+lastNum);
        $("#lastNum").html((lastNum > 0) ? "请再输入"+ (len-$(this).val().length) +"位" : '');

        var thisVal = $(this).val();
        if (thisVal.length == len) {

          showLoader();
          $("#contInfo").hide(200);
          $("#contInfo").children().children().html('');
          $("#noData").hide();

          // var list = {"customerId" : customerId};
          $.ajax({
            type: 'POST',
            url: 'getContForTc',
            contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            traditional:true, //传统的方式来序列化数据
            data: JSON.stringify({"contractNo" : $(this).val()}),
            success: function(result) {
              console.log(result.length);
              console.log(result);
							$('#commit').parent().show();
              if (result.length == 0) {

                $("#noData").html("该合同号不存在，或者已经出库！").show(200);
								$('#commit').parent().hide();
              }
              else {
                // 判断生成派工单
                if (null == result.area) { // 投降待审中
                  hideLoader();
                  $("#noData").html("批量单子合同未生成派工单，请稍后申请！").show(200);
                  $('#commit').parent().hide();
                  return;
                }

                if (result.tcStatus == 2) { // 调车待审
                  hideLoader();
                  $("#noData").html("该合同【调车】正在审核中，请勿重复提交！").show(200);
									$('#commit').parent().hide();
                  return;
                }

                if (result.lstatus == 0) { // 变更待审中
                  hideLoader();
                  $("#noData").html("该合同【变更】正在审核中，请稍后申请！").show(200);
									$('#commit').parent().hide();
                  return;
                }

								// 判断投降审核中
								if (result.giveup == 2) { // 投降待审中
									hideLoader();
									$("#noData").html("该合同【投降】正在审核中，请稍后申请！").show(200);
									$('#commit').parent().hide();
									return;
								}

                (result.salesStatus == 0) ? $("#clyd").html("已定") : $("#clyc").html("样车");

                // 同一个区域显示汽贸名称
                if (result.area == $("#newArea").val()) {
                  $("#dqkh").css('display', 'inline');
                  $("#dqkh span").html(result.companyName);
                }

                $("#contNo").html(result.contractNo);
                $("#gcys").html(result.n1);
                $("#ggxx").html(result.ggxx);
                $("#clys").html(result.n2+'/'+result.n3);
                $("#clbys").html(result.n4);
                $("#hmys").html(result.n5);
                $("#xsry").html(result.areaName+'-'+result.salesUser);
                $("#contractId").val(result.contractId);
                $("#contInfo").show(200);
              }
              // 查询客户名下的预收（定金、尾款）
              // getCompanyYs(customerId);车定金
              hideLoader();

            },
            error : function () {
              $("#noData").html('系统繁忙...');
            }
          });
        }
        else {
          $("#contInfo").hide(200);
          // 清空合同id
          $("#contractId").val("");
        }
      });

      // 提交
      $("#commit").click(function () {
        $('#commit').hide();

        // 已选定金统计的数据
        var yxdj = $("#yxdj");
        // 清空数据
        yxdj.val('');

        // 统计填写金额不为空的数据
        $(".ysInput").each(function () {
          // 填写金额
          var txje = $(this).val();
          // 可用金额
          var kyje = $(this).attr("val");

          // 统计填写金额不为空的数据
          if (txje != '') {
            // 填写金额大于可用金提示
            if (Number(txje) > Number(kyje)) {
              alert("所选金额["+txje+"]不得大于可用金额["+kyje+"]");
              return false;
            }
            else {
              var djObj = $(this).attr("id") +'-'+txje;
              if (yxdj.val() == '') {
                yxdj.val(djObj);
              }
              else {
                yxdj.val(yxdj.val() + ',' + djObj);
              }
            }
          }
        });

        // 验证必输项不得为空
        var serId = 0;
        var info = "";

        // 合同号
        if (textIsEmpty("contractId")) {
          serId++;
          info += spliceInfo(serId, '调车合同号', '不正确');
        }

        if (textIsEmpty("newArea")) {
          serId++;
          info += spliceInfo(serId, '调入区域');
        }

        if (textIsEmpty("newCompany")) {
          serId++;
          info += spliceInfo(serId, '客户名称');
        }

        if (textIsEmpty("newPerson")) {
          serId++;
          info += spliceInfo(serId, '联系人');
        }

        // 调入首达或德广区不需要定金
        /*if ($('#newArea').val() == '1166' || $('#newArea').val() == '1204') {
          $("#newDj").val(0);
				}
        else
         TODO://220720 暂时封闭，根据需要打开
        */

          if (textIsEmpty("newDj")) {
          serId++;
          info += spliceInfo(serId, '调车定金');
        }

        if (textIsEmpty("newFl")) {
          serId++;
          info += spliceInfo(serId, '客户返利');
        }

        // 判断客户返利不能超限
				// if ($('#hcMoney').val() != '' && $('#newFl').val() !='' && ($('#hcMoney').val() < $('#newFl').val())) {
				if ($('#hcMoney').val() != '' && $('#newFl').val() !='' && (parseFloat($('#hcMoney').val()) < parseFloat($('#newFl').val()))) {
            serId++;
            info += spliceInfo(serId, '客户返利', "不能大于备案返利");
				}

        if ($('#hpMoney').val() != '' && $('#hpMoney').val() > 0 && (parseFloat($('#hpMoney').val()) < parseFloat($('#newGrfl').val()))) {
            serId++;
            info += spliceInfo(serId, '个人返利超限', '不能大于备案返利');
        }

        // 显示提示信息
        if (info.length > 0) {
          $("#data").html(info);
          $("#infoP").click();
          $('#commit').show();
        }
        else {
          $('#commit').hide();
          showLoader();
          commit2("contract", "createSqSwitch");
        }
      });

      // 查询客户信息
      $("#queryKh").click(function () {

      });

      // 给联系人隐藏域赋值
      $("#newPerson").change(function () {
      });

      $("#toTop").click(function () {
        backTop();
      });
    });

    // 查询联系人
    getPersons = function(customerId) {

      var list = {"customerId" : customerId};
      $.ajax({
        type: 'POST',
        url: 'getPerson',
        contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        traditional:true, //传统的方式来序列化数据
        data: JSON.stringify(list),
        success: function(result) {
          // 清空联系人
          //添除选中项
//        $('#lxr option:selected').remove();
          $("#newPerson option").remove();
          $("#newPerson").append("<option value=''>请选择</option>");

          // 循环添加联系人
          var index;
          for(index in result) {
            $("#newPerson").append("<option value='"+result[index].ord+"'>" + result[index].name + "-" +result[index].mobile + "</option>");
          }

          $("#newPerson").change();

          // 查询客户名下的预收（定金、尾款）
          getCompanyYs(customerId);
        }
      });

      // 定金选择逻辑处理
      $("#companyYs").on("keyup", "li input", function () {
        console.log($(this).val());
        // var yxdj = Number($("#yxdj").html());

        // 只能输入整整数
        $(this).val(numberCheck(this.value,0));
        // 如果所选定金数量超过可用金额，则提示
        if (Number($(this).val()) > Number($(this).attr("val"))) {
          $(this).val($(this).attr("val"));
          $(this).css('color', 'red');
        }
        else if ($(this).val() < 0) {
          $(this).val(Math.abs($(this).val()));
        }
        else {
          $(this).css('color', 'black');
        }

        var yxdj = 0;
        $("#companyYs li input").each(function () {
          yxdj += ($(this).val() == '') ? 0 : Number($(this).val());
        });

        // 显示已选定金
        $("#yxje").html(yxdj);
        // 大写
        $("#dxdj").html(daxie(yxdj));
        // 定金字段
        $("#newDj").val(yxdj);
      });
    };// getPersons end

    // 查询客户名下的预收（定金、尾款）
    function getCompanyYs(companyId) {
      $("#companyYs li").remove();
      console.log("开始comId："+companyId);
      $.ajax({
        type : 'post',
        url : '/oa/income/getCompanyYs',
        data : JSON.stringify({"companyId":companyId}),
        contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        //traditional:true, //传统的方式来序列化数据
        success : function (data) {
          console.log(data);
          console.log(data.length);
          if (data.length == 0) {
            $("#data").html("该客户无可用定金！");
            $("#infoP").click();
            $("#companyYs").append('<li><div>查无资料！<p style="color:red;font-weight:bold;">请添加客户定金！</p></div></li>');
            return;
          }

          var index;
          for (index in data) {
            var type;
            if (data[index].type == 1) {
              type = "定金";
            }
            if (data[index].type == 2) {
              type = "尾款";
            }

            var kyStyle = (data[index].status == 2 ? "style='color:blue'" : "style='color:orange'");
            $("#companyYs").append(
              "<li>" +
              "<span>" + data[index].zzr + "</span><br><span " + kyStyle + ">可用："+ data[index].kymoney + "元</span>" +
              "<input type='number' class='ysInput' id='"+ data[index].id +"' val='"+ data[index].kymoney +"'><br>" +
              "<span style='border-right: .15em #FFA500 solid'>"+ type + "&nbsp;</span><span>&nbsp;" + formatDate(data[index].indate) + "</span>" +
              "</li>"
            );
          }
          $("#companyYs").listview("refresh");
        },
        error : function (data) {
          alert('获取定金异常！将影响到提交合同！！');
        }
      });
    }

    // 回到页面最顶端
    backTop = function() {
      // $(window).scrollTop(500);
      $('body,html').animate({scrollTop: $('#page1').offset().top}, 200);
    };

    // 客户名称点击事件
    comClick = function(obj) {
      // 页面显示客户名称
      $("#companyName").val($("#"+obj.id).text());
      // 客户id
      $("#newCompany").val(obj.id);
      // 关闭panel
      $("#overlayPanel").panel("close");

      //backTop();
      getPersons(obj.id);
    };

    commit2 = function(loginForm, action) {
      $("#" + loginForm).attr("method", "post");
      $("#" + loginForm).attr("action", action);
      $("#" + loginForm).submit();
    };

    // 强制正整数
    zzs = function(obj) {
      if(obj.value.length==1){this.value=obj.value.replace(/[^1-9]/g,'')}else{obj.value=obj.value.replace(/\D/g,'')}
    };

    // 禁用鼠标滚轮事件
    function stopScrollFun(evt) {
      evt = evt || window.event;
      if(evt.preventDefault) {
        // Firefox
        evt.preventDefault();
        evt.stopPropagation();
      } else {
        // IE
        evt.cancelBubble=true;
        evt.returnValue = false;
      }
      return false;
    }

    // 查询返利
    function getFL() {

      $('#newFl').attr("readonly", false);
      $('#newGrfl').attr("readonly", false);

      // 验证必输项不得为空
      var serId = 0;
      var info = "";

      // 客户名称
      if (checkEmpty('newCompany')) {
        serId++;
        info += spliceInfo(serId, '客户名称');
      }
      // 联系人
      if (checkEmpty('newPerson')) {
        serId++;
        info += spliceInfo(serId, '联系人');
      }

      // 显示提示信息
      if (info.length > 0) {
        $("#data").html(info);
        $("#infoP").click();
        $(this).val('');
      }
      else {
        var list = {"company" : $('#newCompany').val(),
          "person":($('#newPerson').find('option:selected').text()).split('-')[0],
          "trans":$('#trans').val(),
          "flag":0}; //  TODO：flag暂时用0标识，后续加入单车会加1

        $.ajax({
          type: 'POST',
          url: '/oa/rrecord/getBAMoney',
          contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          traditional: true, //传统的方式来序列化数据
          data: JSON.stringify(list),
          success: function (result) {
            // alert(result.cMoney);
            var cMoney = result.cMoney;
            var pMoney = result.pMoney;
            if(cMoney != undefined) {
              $('#cMoney').html(cMoney > 0 ? '最高('+formatMoney(cMoney)+')' : '无备案信息！');
              $('#hcMoney').val(cMoney);
              if (cMoney == 0) {
                $('#newFl').val(cMoney);
                $('#newFl').attr("readonly", true);
              }
            }

            if(pMoney != undefined) {
              $('#pMoney').html(pMoney > 0 ? '最高('+formatMoney(pMoney)+')' : '无备案信息！');
              $('#hpMoney').val(pMoney);
              if (pMoney == 0) {
                $('#newGrfl').val(pMoney);
                $('#newGrfl').attr("readonly", true);
              }
            }
          }
        });
      }
    }
	</script>
</head>
<body>
<div data-role="page" id="page1">
	<form id="contract"  data-ajax="false">
		<div data-role="header" data-position="fixed">
			<a href="#myConfirm" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
			<h1>调车申请</h1>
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

		<div data-role="main" style="padding-left:.5em;padding-right:.5em">
			<div class="ui-field-contain">
				<c:if test="${not empty message}">
					<h3 style="color: red">${message}</h3>
				</c:if>
				<label style="width:100%;">
					<span class="red">*</span>调车合同号：
					<span id="lastNum" style="color: #3388CC"></span>
				</label>
				<input type="text" id="contractNo" name="contractNo" maxlength="12" placeholder="输入完整的合同号" value="202">
				<div id="contInfo" data-role="content" style="display: none">
					<label>调车合同：<span id="contNo" style="color: #3388CC"></span></label>
					<label>销售状态：<span id="clyd" style="color: blue"></span><span id="clyc" style="color: red"></span></label>
					<label>车辆样式：<span id="gcys" style="color: #3388CC"></span></label>
					<label>规格型号：<span id="ggxx" style="color: #3388CC"></span></label>
					<label>车厢大梁：<span id="clys" style="color: #3388CC"></span></label>
					<label>栏板样式：<span id="clbys" style="color: #3388CC"></span></label>
					<label>后门样式：<span id="hmys" style="color: #3388CC"></span></label>
					<label>销售人员：<span id="xsry" style="color: #3388CC"></span></label>
					<label id="dqkh" style="display: none">当前客户：<span style="color: #3388CC"></span></label>
				</div>
				<%--查询结果提示--%>
				<div id="noData" data-role="content" style="display: none;color: red;margin-top:.8em;"></div>

				<label style="width:100%;"><span class="red">*</span>调入区域：</label>
				<select id="newArea" name="newArea" style="width:80%">
					<c:if test="${not empty ywqy}">
						<c:forEach items="${ywqy}" var="yw">
							<option value="${fn:substring(yw.aid, 0,4)}">${yw.qy}</option>
						</c:forEach>
					</c:if>
				</select>

				<div class="ui-grid-a">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户名称：</label>
					<div class="ui-block-a" style="width:85%">
						<input type="text" name="companyName" id="companyName" readonly placeholder="点击右侧查询按钮选择客户">
						<input type='hidden' id="newCompany" name="newCompany">
					</div>
					<div class="ui-block-b" style="width:15%">
						<a href="#overlayPanel" data-role="button" data-icon="search" data-iconpos="notext"></a>
					</div>
				</div>

				<a href="#mypop" id="showm" style="display:none;" data-rel="popup" data-position-to="#newPerson"></a>
				<div data-role="popup" id="mypop" class="ui-content" data-arrow="t">
					<p style="color:red">请选择联系人！</p>
				</div>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>联系人： </label>
				<select id="newPerson" name="newPerson"><option value=''>请选择</option></select>

				<label style="margin-top:.8em;width:100%;">个人客户：</label>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width: 25%">
						<input type="text" name="newKhmc" id="newKhmc" placeholder="客户名">
					</div>
					<div class="ui-block-b" style="margin-left: 5px;width: 70%">
						<input type="text" name="newTel" id="newTel" placeholder="电话" onkeyup="zzs(this)" maxlength="11">
					</div>
				</div>

				<label for="type" style="margin-top:.8em;width:100%;"><span class="red">*</span>调车类型：</label>
				<select id="type" name="type">
					<option value="1">跨区域调已定</option>
					<option value="2">跨区域调样车</option>
					<option value="3">本区域调已定</option>
					<option value="4">本区域调样车</option>
				</select>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>调车定金：</label>
				<input style="text-align:center;" type="number" id="newDj" name="newDj" readonly onclick="$('#djPanel').panel('open')"  placeholder="元">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户返利：<span class="red" id="cMoney"></span></label></label>
				<input style="text-align:center;" type="number" id="newFl" name="newFl" onkeyup="zzs(this)" placeholder="元(无返利填0)">
        <input style="text-align:center;" type="hidden" id="hcMoney" readonly placeholder="备案金额">

				<label style="margin-top:.8em;width:100%;">个人返利：<span class="red" id="pMoney"></span></label></label>
				<input style="text-align:center;" type="number" id="newGrfl" name="newGrfl" onkeyup="zzs(this)" placeholder="元(无返利填0)">
        <input style="text-align:center;" type="hidden" id="hpMoney" readonly placeholder="备案金额">

				<label style="margin-top:.8em;width:100%;">备注：</label>
				<textarea id="bz" name="bz"></textarea>

				<div data-role="content" style="padding: 0">
					<input type="button"  id="commit" value="提交">
				</div>
				<div data-role="content" style="padding-top: 1em;border-radius: .5em;border: .1em solid #DDDDDD;color: #3388CC">
					调车审核通过后再提交配置、价格等变更内容。
				</div>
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
					</li>
				</c:forEach>
			</ul>
			<c:if test="${empty requestScope.customers}">
				<div data-role="content">查无资料！<p style="color:red;font-weight:bold;">请到ERP中添加客户信息！</p></div>
			</c:if>
		</div>
		<!-- 客户列表结束-->

		<!-- 客户可用定金 -->
		<div data-role="panel" id="djPanel" data-display="push" data-position="right" data-position-fixed="true">
			<div style="border: .1em #DDDDDD solid;border-radius: .3em;padding: 0em .3em">
				<p>已选：<span style="color: #3388CC" id="yxje">0</span><span style="color: #3388CC">元</span></p>
				<p>大写：<span style="color: #3388CC" id="dxdj"></span></p>

				<p style="font-size: .8em;color: red">定金一旦提交不可修改，请慎重选择!</p>
			</div>
			<div class="ui-filterable">
				<input id="djFilter" data-type="search" placeholder="根据转账人搜索..">
			</div>
			<ul id="companyYs" data-role="listview" data-filter="true" data-input="#djFilter" data-autodividers="true" data-inset="true"></ul>
			<a href="#" id="close" onclick="$('#djPanel').panel('close');getFL();" data-role="button">关闭</a>
			<div data-role="content" style="border: .1em #DDDDDD solid;border-radius: .3em">
				<span style="color: blue">蓝色可用：未使用过的定金</span><br>
				<span style="color: orange">橙色可用：调车退回的定金</span>
			</div>
		</div>
		<!-- 客户可用定金结束-->

		<%--合同号隐藏--%>
		<input type="hidden" id="contractId" name="contractId">
		<%--已选定金--%>
		<input type="hidden" id="yxdj" name="yxdj">
	</form>
</div>
</body>
</html>