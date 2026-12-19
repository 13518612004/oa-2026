<%@ page language="java" contentType="text/html; charset=utf-8"
				 pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<%--侧翻车模板--%>

<html>
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>首达汽车企业管理</title>

	<link rel="stylesheet" href="<c:url value='/css/jquery.mloading.css'/>" type="text/css">
	<link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>" type="text/css">
	<link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
	<link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">
	<link rel="stylesheet" href="<c:url value="/css/datebox.css"/>" type="text/css">

	<script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/datebox.js'/>"></script>
	<script type="text/javascript" src="<c:url value='/js/oa/contract/contractBg.js?v=240522'/>"></script>
	<style type="text/css">

		/*在谷歌下移除input[number]的上下箭头*/
		.inputNumber input[type='number']::-webkit-outer-spin-button,
		.inputNumber input[type='number']::-webkit-inner-spin-button {
			-webkit-appearance: none !important;
			margin: 0;
		}
		/*在firefox下移除input[number]的上下箭头*/
		.inputNumber input[type="number"] {
			-moz-appearance: textfield;
		}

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

      // 修改加载项目
      if ($('#id').val() != '') {
        // 合同日期
        $('#htrqStr').val(formatDate('${detail.htrq}'));
        // 预提日期
        <%--$('#ccrqStr').val(formatDate('${detail.ccrq}'));--%>
        $('#ccrqStr').mdater();

        $('#dj').prop("onclick", null);
        $('#khfl').attr('readonly', true);
        $('#grfl').attr('readonly', true);
        $('#yhj').attr('readonly', true);
        $('#yf').attr('readonly', true);

        // 修改标识
        // $('#flag').val(2);
      }
      else {
        // 初始化日历盒
        $('.datebox').mdater();
      }

      // 回传长宽高
      if ("${detail.ggxx}".length > 0) {
        var ggxx = "${detail.ggxx}".split("*");
        $("#lang").val(ggxx[0]);
        $("#wide").val(ggxx[1]);
        $("#high").val(ggxx[2]);
      }

      $("#home").click(function() {
        $("body").mLoading();
        window.location = "/oa/contract/init";
      });

      // 新旧选项事件
      $("[name=trans]").change(function() {
        if ($(this).val() == 1) { // 旧车
          $("#jcpz1").show();
          $("#xshDiv").show();
          $("#bhxzDiv").show(); // 板簧：自备 厂配

        }
        else if ($(this).val() == 0) { // 新车
          $("#jcpz1").hide();
          $("#jcpz2").hide();
          $("#xshDiv").hide();
          $("#bhxzDiv").hide(); // 板簧：自备 厂配
          $("input[name='xsh']").removeAttr('checked').checkboxradio('refresh'); // 取消选中项
          $("input[name='xsh']:first").prop("checked",true).checkboxradio('refresh'); // 选中第一个
        }
      });

      // 重新上户、原车手续
      $("[name=xsh]").change(function() {
        if ($(this).val() == 0) { // 重新上户
          $("#jcpz1").show();
          $("#jcpz2").hide();
        }
        else if ($(this).val() == 1) {
          $("#jcpz1").show();
          $("#jcpz2").show();
        }
      });

      // 提交
      $("#commit").click(function() {

				if ($('#flag').val() == 1) {
					// 生成变更数据
					geBgzc();
				}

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

        if ($('#id').val() == '') {
          // 销售区域
          if ($.trim($("#aid").val()) == "") {
            serId++;
            info += serId + "、【销售区域】不能为空！<br>\n"
          }
          // 客户名称
          if ($("#company").val().trim() == "") {
            serId++;
            info += serId + "、【客户名称】不能为空！<br>\n"
          }
          // 联系人
          if ($("#person").val().trim() == "") {
            serId++;
            info += serId + "、【联系人】不能为空！<br>\n"
          }
				}

        // 合同日期
        if ($.trim($("#htrqStr").val()) == "") {
          serId++;
          info += serId + "、【合同日期】不能为空！<br>\n"
        }
        // 预提日期
        if ($("#ccrqStr").val().trim() == "") {
          serId++;
          info += serId + "、【预提日期】不能为空！<br>\n"
        }

        // 牵引车
        if ($("#qyc").val().trim() == "") {
          serId++;
          info += serId + "、【牵引车】不能为空！<br>\n"
        }
        // 规格型号
        if ($("#ggxx").val().trim() == "") {
          serId++;
          info += serId + "、【规格型号】不能为空！<br>\n"
        }
        // 离地高
        if ($("#ldgd").val().trim() == "" || Number($("#ldgd").val().trim()) <= 0) {
          serId++;
          info += serId + "、【离地高】数据错误！<br>\n"
        }
        // 前置距
        if ($("#qzj").val().trim() == "" || Number($("#qzj").val().trim()) <= 0) {
          serId++;
          info += serId + "、【前置距】数据错误！<br>\n"
        }
        // 后置距
        if ($("#hzj").val().trim() == "" || Number($("#hzj").val().trim()) <= 0) {
          serId++;
          info += serId + "、【后置距】数据错误！<br>\n"
        }
        // 中心距
        if ($("#zxj").val().trim() == "" || Number($("#zxj").val().trim()) <= 0) {
          serId++;
          info += serId + "、【中心距】数据错误！<br>\n"
        }

        // 如果选择置换车，则以下项目不得为空
        if ($("input[name='trans']:checked").val() == 1) {

          // 空载黄油嘴离地高
          if ($("#hyz").val().trim() == "" || Number($("#hyz").val().trim()) <= 0) {
            serId++;
            info += serId + "、【黄油嘴离地高】数据错误！<br>\n"
          }

          // 原车手续 都需要验证
          if ($("input[name='xsh']:checked").val() == 1) {

            // 前悬
            if ($("#qx").val().trim() == "" || Number($("#qx").val().trim()) <= 0) {
              serId++;
              info += serId + "、【前悬】数据错误！<br>\n"
            }
            // 轴距
            if ($("#zj").val().trim() == "" || Number($("#zj").val().trim()) <= 0) {
              serId++;
              info += serId + "、【轴距】数据错误！<br>\n"
            }
            // 外形尺寸
            if ($("#xcz").val().trim() == "") {
              serId++;
              info += serId + "、【行车证外形尺寸】不能为空！<br>\n"
            }
          }
        }

        // 标准单价
        if ($("#price").val().trim() == "") {
          serId++;
          info += serId + "、【标准单价】不能为空！<br>\n"
        }
        // 成交单价
        if ($("#cjj").val().trim() == "") {
          serId++;
          info += serId + "、【成交价】不能为空！<br>\n"
        }
        //  区域标准
        if ($("#qybz").val().trim() == "") {
          serId++;
          info += serId + "、【区域标准】不能为空！<br>\n"
        }

        // 成交单价不小于零
        if (Number($("#cjj").val().trim()) <= 0) {
          serId++;
          info += serId + "、【成交价】必须大于零！<br>\n"
        }

        // 如果销售状态为已定（0）, 则定金必须大于零
        if ($("[name='salesStatus']:checked").val() == '0' && Number($("#dj").val()) == 0) {
          info += spliceInfo(++serId, "定金");
        }

        var salesStatus = $('input[name="salesStatus"]:checked').val();
        if (salesStatus === '0' && $('#count').val() > 1) {
          serId++;
          info += serId + "、【非样车不能下批量单】！<br>\n"
        }

        if ($('#id').val() == '') {
          // 客户返利
          if ($("#khfl").val().trim() == '') {
            serId++;
            info += serId + "、【客户返利】不能为空！<br>\n"
          }

          if (Number($("#khfl").val().trim()) > Number($("#hcMoney").val().trim())) {
            serId++;
            info += spliceInfo(serId, '客户返利', '返利不能大于备案')
          }

          if (Number($("#grfl").val().trim()) > Number($("#hpMoney").val().trim())) {
            serId++;
            info += spliceInfo(serId, '个人返利', '返利不能大于备案')
          }
        }

				$('[name="bzList"]').each(function(i) {
					$(this).val($.trim($(this).val()));
					console.log("价格："+$('[name="cpriceList"]').eq(i).val());
					if ($(this).val() == '' && $('[name="cpriceList"]').eq(i).val() != 0) {
						serId++;
						info += spliceInfo(serId, '差价'+$('[name="cpriceList"]').eq(i).val()+'元', '备注为空不允许填差价')
					}
				});

        // 显示提示信息
        if (info.length > 0) {
          $("#data").html(info);
          $("#infoP").click();
        }
        else {

          commit2("contract", ($('#id').val() == '') ? "createNewStand" : "updateHt");
          $(this).hide(100);
        }
      });

      // 查询客户信息
      $("#queryKh").click(function() {

      });

      // 给联系人隐藏域赋值
      $("#person").change(function() {});

      $("#toTop").click(function() {
        backTop();
      });

      // 选轮圈型号后必须填写数量
      $("#gq").change(function() {if ($("#gq").val() != "") $("#gqsl").focus();});
      // 选轮胎型号后必须填写数量
      $("#ltxh").change(function() {if ($("#ltxh").val() != "") $("#ltsl").focus();});

      // 动态计算成交价
      $("#price").keyup(function() {calcCjj();checkCjj();});
      $("#jpj").keyup(function() {calcCjj();checkCjj();});
      $("#yhj").keyup(function() {calcCjj();checkCjj();});
      $("#yf").keyup(function() {calcCjj();checkCjj();});

      // 动态计算加配价
      //$("input[name='cpriceList']").on("keyup", "link",function() {
      $("body").delegate(".cprice_input", "keyup", function() {
        if($("#price").val() == "") {
          alert("请输入【标准单价】！");
          $("#price").focus();
          $(this).val("0");
        }
        // var sumPrice = 0;
				// 新增原加配件价格计算 231125
				var sumPrice = ($('#flag').val() == 1) ? Number($('#jpj_last').val()) : 0;
        $("input[name='cpriceList']").each(function() {
          sumPrice += Number($(this).val());
        });

        $("#jpj").val(sumPrice);
        $("#jpj").keyup();
      });

      // 挂车样式变化，鹅颈车 穿梁24根，直梁车 穿梁20根，骨架车无
    /*  $("#gcys").change(function() {
        var gcys = $(this).val();
        if (gcys == 1 || gcys == 2 || gcys == 3) {
          $("#gclbz").val("24根");
        }
        else if (gcys == 5 || gcys == 6 || gcys == 7 || gcys == 8 || gcys == 10) {
          $("#gclbz").val("20根");
        }
        // 骨架车
        else if (gcys == 4 || gcys == 9 ) {
          $("#gclbz").val("");
        }
      });*/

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
        $("#dj").val(yxdj);
      });

      // 关闭定金选项
      $("#close").click(function () {
        $('#djPanel').panel('close');
        // 如果所选定金大于0，则返回优惠价锚点
        // (Number($('#dj').val()) > 0) ? back("yhj") : backTop();
      });

      // 挂车样式变化，清空成交价和标准价
      if ($('#id').val() == '') {
        $("#gcys").change(function () {
          $("#price").val('');
          $("#cjj").val('');
        });
      }

      // 联系人变化，清空成交价和标准价
      $("#person").change(function () {
        $("#price").val('');
        $("#cjj").val('');
      });

      // 标准单价
      $("#price").change(function () {

        $('#grfl').attr("readonly", false);
        $('#khfl').attr("readonly", false);

        // 验证必输项不得为空
        var serId = 0;
        var info = "";

        // 客户名称
        if (checkEmpty('company')) {
          serId++;
          info += spliceInfo(serId, '客户名称');
        }
        // 联系人
        if (checkEmpty('person')) {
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
          var list = {"company" : $('#company').val(),
            "person":($('#person').find('option:selected').text()).split('-')[0],
            "trans":$('#trans').val(),
						"flag": $('#baFlag').val()};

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
                  $('#khfl').val(cMoney);
                  $('#khfl').attr("readonly", true);
                }
              }

              if(pMoney != undefined) {
                $('#pMoney').html(pMoney > 0 ? '最高('+formatMoney(pMoney)+')' : '无备案信息！');
                $('#hpMoney').val(pMoney);
                if (pMoney == 0) {
                  $('#grfl').val(pMoney);
                  $('#grfl').attr("readonly", true);
                }
              }
            }
          });
        }
      });

      // 规格型号
      $('.guige').change(function() {
        $('#ggxxText').html($('#lang').val()+"*"+$('#wide').val()+"*"+$('#high').val());
        $('#ggxx').val($('#ggxxText').html());
      });
    });
    // $ end

    // 成交价不得小于零
    checkCjj = function() {
      var cjj = $("#cjj");
      if (cjj.val() <= 0) {
        alert("成交价必须大于零！");
      }
    };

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
          $("#person option").remove();
          $("#person").append("<option value=''>请选择</option>");

          // 循环添加联系人
          var index;
          for(index in result) {
            $("#person").append("<option value='"+result[index].ord+"'>" + result[index].name + "-" +result[index].mobile + "</option>");
          }
          // 刷新selectmenu
          $("#person").selectmenu('refresh');
          // 锚点到牵引车
          //$('body,html').animate({scrollTop: $('#qyc').offset().top}, 500);

          // 延时提示选择联系人
          // setTimeout('$("#showm").click()',500);

          // 查询客户名下的预收（定金、尾款）
          getCompanyYs(customerId);
        }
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

            $("#companyYs").append(
              "<li>" +
              // "<span>客户：" + data[index].zzr + "</span><br><span>可用："+ data[index].kymoney + "元</span>" +
              "<span>"+data[index].zzr + "(转账)</span><br><span>可用："+ data[index].kymoney + "元</span>" +
              "<input type='number' class='ysInput' id='"+ data[index].id +"' val='"+ data[index].kymoney +"'><br>" +
              "<span style='border-right: .15em #FFA500 solid'>"+ type + "&nbsp;</span><span>&nbsp;" + formatDate(data[index].indate) + "</span>" +
              // "<span style='float: right'>" + type + "</span>" +
              "</li>"
            );
            console.log ("-----");
            console.log (data);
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
      $("#company").val(obj.id);
      $("#customerType").val($("#"+obj.id).attr('sort'));
      $("#customerType").selectmenu('refresh');
      $("#customerTypeHid").val($("#"+obj.id).attr('sort'));
      // 关闭panel
      $("#overlayPanel").panel("close");

      backTop();
      getPersons(obj.id);
    };

    // 提示客户类型变化
    function customerTypeChange() {
      var companyId = $("#company").val();
      if (companyId != '') {
        if ($("#customerTypeHid").val() != $("#customerType").val()) {
          alert('客户性质已变更！');
        } else {
          alert('客户性质已恢复！');
        }
      }
    }

    commit2 = function(loginForm, action) {
// 		  $("body").mLoading();
      $("#" + loginForm).attr("method", "post");
      $("#" + loginForm).attr("action", action);
      $("#" + loginForm).submit();
    };

    // 强制正整数
    zzs = function(obj) {
      if(obj.value.length==1){this.value=obj.value.replace(/[^1-9]/g,'')}else{obj.value=obj.value.replace(/\D/g,'')}
    };

    function numberCheck(num,len) {
      // 如果为负号则正常显示
      if (num == '-') { return num;}

      //得到第一个字符是否为负号
      var t = num.charAt(0);
      //alert("t"+t)
      //先把非数字的都替换掉，除了数字和.
      num = num.replace(/[^\d\.]/g,'');
      //必须保证第一个为数字而不是.
      num = num.replace(/^\./g,'');
      //保证只有出现一个.而没有多个.
      num = num.replace(/\.{2,}/g,'.');
      //保证.只出现一次，而不能出现两次以上
      num = num.replace('.','$#$').replace(/\./g,'').replace('$#$','.');
      //保留小数
      if(len < 0) len = 0;
      num = Number(num).toFixed(len);
      //如果第一位是负号，则允许添加
      if(t == '-'){
        num = '-'+num;

        // 只能为正数
        //num = num;
      }

      if (num == 0 || num == -0) {
        num = '';
      }
      else {
        num = Number(num);
      }
      return num;
    }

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

    // 计算预提日期
    function calCcDate() {
      var dateArr = ($('#htrqStr').val()).split('-');

      var currentDate = new Date();
      currentDate.setFullYear(dateArr[0], dateArr[1], dateArr[2]);
      var newDate = new Date();

      var limitDay = $('#limitDay').val();
      var reg = /^\+?[1-9][0-9]*$/;

      if ($('#htrqStr').val() == '') {
        $('#popupView').append('<p class="red">请选择【合同日期】！</p>');
        return;
      }

      if (!reg.test(limitDay)) {
        $('#popupView').append('<p class="red">输入工期格式错误！</p>');
      }
      else {
        var  date =  $('#htrqStr').val() + ' 00:00:00';
        date = Date.parse(new Date(date))/1000;//转换为时间戳
        date += (86400) * Number(limitDay);//修改后的时间戳
        var newDate = new Date(parseInt(date) * 1000);//转换为时间

        $('#ccrqStr').val(formatDate(newDate));
        $('#popupView').popup('close');
        $('#popupView').children('.red').remove();
      }
    }
	</script>
</head>
<body>
<div data-role="page" id="page1">
	<form id="contract"  data-ajax="false">
		<div data-role="header" data-position="fixed">
			<a href="#myConfirm" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
			<h1>侧翻车合同</h1>
			<a href="#" onclick="backTop()" data-position-to="window"  data-rel="popup" data-icon="arrow-u" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
		</div>

		<!-- 提示信息开始 -->
		<div data-role="popup" id="myConfirm" data-dismissible="false" data-transition="slideup" data-overlay-theme="b">
			<div data-role="header"><h1>温馨提示</h1></div>
			<div data-role="main" class="ui-content">
				<h3>您确定要返回主页吗？</h3>
				<p style="color:red;float:right;margin-right:20px">若返回，未保存数据会丢失！</p>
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
				<c:choose>
					<c:when test="${empty detail.id}">
						<label style="width:100%;">销售区域：</label>
						<select id="aid" name="aid">
							<c:if test="${not empty ywqy}">
								<c:forEach items="${ywqy}" var="yw">
									<option value="${yw.aid}" <c:if test="${detail.area eq yw.aid}">selected</c:if>>${yw.qy}</option>
								</c:forEach>
							</c:if>
						</select>

						<label style="margin-top:.8em;width:100%;">销售人员：</label>
						<select id="salesUid" name="salesUid">
							<option value="${user.ord}">${user.name}</option>
						</select>

						<!-- 客户列表开始 -->
						<div data-role="panel" id="overlayPanel" data-display="push" data-position="right" data-position-fixed="true">
							<h2>我的客户</h2>
							<div class="ui-filterable">
								<input id="myFilter" data-type="search" placeholder="根据名称搜索..">
							</div>

							<ul data-role="listview" data-filter="true" data-input="#myFilter" data-autodividers="true" data-inset="true">
								<c:forEach items="${requestScope.customers}" var="customer">
									<li>
										<a href="#" onclick="comClick(this);" id="${customer.ord}" sort="${customer.sort2}">${customer.name}</a>
									</li>
								</c:forEach>
							</ul>
							<c:if test="${empty requestScope.customers}">
								<div>查无资料！<p style="color:red;font-weight:bold;">请到ERP中添加客户信息！</p></div>
							</c:if>
						</div>
						<!-- 客户列表结束-->

						<div class="ui-grid-a">
							<label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户名称：</label>
							<div class="ui-block-a" style="width:85%">
								<input type="text" name="companyName" id="companyName" readonly placeholder="点击右侧查询按钮选择客户" value="${detail.companyName}">
								<input type='hidden' id="company" name="company">
							</div>
							<div class="ui-block-b" style="width:15%">
								<a href="#overlayPanel" data-role="button" data-icon="search" data-iconpos="notext"></a>
							</div>
						</div>

						<a href="#mypop" id="showm" style="display:none;" data-rel="popup" data-position-to="#person"></a>
						<div data-role="popup" id="mypop" class="ui-content" data-arrow="t">
							<p style="color:red">请选择联系人！</p>
						</div>

						<label style="margin-top:.8em;width:100%;"><span class="red">*</span>联系人： </label>
						<select id="person" name="person"><option value=''>请选择</option></select>

						<label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户类型：<span class="red">(自动带出，根据实际情况变更)</span></label>
						<select id="customerType" name="customerType" class="createDc red" onchange="customerTypeChange()">
							<option value='1'>公司</option>
							<option value='2'>个人</option>
						</select>
						<input type="hidden" id="customerTypeHid">

						<a style="margin-top: .5em; float: right;margin-right: .2em" href="#djPanel" data-role="button">查看客户定金</a>
					</c:when>
					<c:otherwise>
						<label style="width:100%;">销售区域：${detail.areaName}</label>
						<label style="margin-top:.8em;width:100%;">销售人员：${detail.salesUser}</label>
						<label style="margin-top:.8em;width:100%;">客户名称：${detail.companyName}</label>
						<label style="margin-top:.8em;width:100%;">联 系 人 ：${detail.lxrxx}</label>
					</c:otherwise>
				</c:choose>
				<label style="margin-top:.8em;width:100%;">个人客户：</label>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width: 25%">
						<input type="text" name="khmc" id="khmc" placeholder="客户名" lname="客户名称：" value="${detail.khmc}" autocomplete="off">
					</div>
					<div class="ui-block-b" style="margin-left: 5px;width: 70%">
						<input type="text" name="khdh" id="khdh" maxlength="11" lname="客户电话：" placeholder="电话" value="${detail.khdh}" autocomplete="off">
					</div>
				</div>

				<div data-role="popup" id="popupView" class="ui-content" data-overlay-theme="b" data-position-to="window" data-dismissible="true">
					<%--　　<a href='#' data-rel="back" class="ui-btn ui-corner-all ui-shadow ui-btn-a ui-icon-delete ui-btn-icon-notext ui-btn-right">Close</a>--%>
					<p>请输入工期天数：</p>
					<input id="limitDay" type="text" placeholder="正整数">
					<div class="ui-grid-a">
						<div class="ui-block-a" style="width: 48%">
							<a href='#' data-rel="back" class="ui-btn ui-btn-a">取消</a>
						</div>
						<div class="ui-block-b" style="margin-left: 5px;width: 48%">
							<a href='#' onclick="calCcDate()" class="ui-btn ui-btn-a">确定</a>
						</div>
					</div>
				</div>
				<div class="ui-grid-a <c:if test='${empty detail.htrq}'>datebox</c:if>">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>合同日期：</label>
					<input type="text" id="htrqStr" name="htrqStr" lname="合同日期：" value='${currentDate}' readonly>
				</div>
				<a href="#popupView" data-rel="popup" data-transition="flip" class="ui-btn ui-corner-all" style="color: blue">计算预提日期</a>

				<div class="ui-grid-a datebox">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>预提日期：<span class="red" id="ccrqbz"></span></label>
<%--					<input type="text" id="ccrqStr" name="ccrqStr" readonly lname="预提日期：">--%>
					<input type="text" id="ccrqStr" name="ccrqStr" readonly lname="预提日期：" value="<c:out value='${ccrq}' default='${currentDate}' />">
				</div>
				<div data-role="content" style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:16px;width:100%;">车辆配置信息</div>

				<label style="margin-top:.8em;width:100%;">新旧车：</label>
				<fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
					<label><input type="radio" name="trans" id="trans1" value="0" checked>新车</label>
					<%--<label><input type="radio" name="trans" id="trans2" value="1">置换</label>--%>
				</fieldset>

				<label style="margin-top:.8em;width:100%;">销售方式：</label>
				<fieldset style="margin-left: 10px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="salesType" id="salesType0" lname="销售方式：" value="0" <c:if test="${empty detail or (detail.xsh eq 0)}">checked</c:if>>零售</label>
					<label><input type="radio" name="salesType" id="salesType1" lname="销售方式：" value="1" <c:if test="${detail.xsh eq 1}">checked</c:if>>团购</label>
					<label><input type="radio" name="salesType" id="salesType2" lname="销售方式：" value="2" <c:if test="${detail.xsh eq 2}">checked</c:if>>转介绍</label>
				</fieldset>

				<label style="margin-top:.8em;width:100%;">动力类型：</label>
				<fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
					<label><input type="radio"  name="qydl" id="qydl1" value="1" lname="动力类型：" <c:if test="${empty detail or (detail.qydl eq 1)}">checked</c:if>>油</label>
					<label><input type="radio" name="qydl" id="qydl2" value="2" lname="动力类型：" <c:if test="${detail.qydl eq 2}">checked</c:if>>LNG</label>
					<label><input type="radio" name="qydl" id="qydl3" value="3" lname="动力类型：" <c:if test="${detail.qydl eq 3}">checked</c:if>>CNG</label>
					<label><input type="radio" name="qydl" id="qydl4" value="4" lname="动力类型：" <c:if test="${detail.qydl eq 4}">checked</c:if>>电</label>
					<label><input type="radio" name="qydl" id="qydl5" value="5" lname="动力类型：" <c:if test="${detail.qydl eq 5}">checked</c:if>>甲醇</label>
					<label><input type="radio" name="qydl" id="qydl6" value="6" lname="动力类型：" <c:if test="${detail.qydl eq 6}">checked</c:if>>氢</label>
				</fieldset>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>牵引车：</label>
				<input type="text" name="qyc" id="qyc" placeholder="牵引车型号" lname="牵引车：" value="${detail.qyc}" autocomplete="off">

				<label style="margin-top:.8em;width:100%;">挂车样式：</label>
				<select id="gcys" name="gcys" lname="挂车样式：">
					<c:if test="${not empty options.f1}">
						<c:forEach items="${options.f1}" var="gcys">
              <%--侧翻车型ftype:6--%>
							<c:if test="${gcys.ftype eq 6}">
							  <option value="${gcys.id}" <c:if test="${detail.gcys eq gcys.id}">selected</c:if>>${gcys.pname}</option>
              </c:if>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;color: #bd2130">结算方式：</label>
				<fieldset style="margin-left: 10px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="jsType" id="jsType0" value="1" checked="checked">001开</label>
					<label><input type="radio" name="jsType" id="jsType1" value="2">002否</label>
				</fieldset>

				<%--<c:choose>--%>
<%--&lt;%&ndash;					变更时&ndash;%&gt;--%>
					<%--<c:when test="${flag eq 1}">--%>
						<%--<label style="margin-top:.8em;width:100%;"><span class="red">*</span>规格型号：</label>--%>
						<%--<input type="text" style="text-align: center;" id="ggxx" name="ggxx" lname="规格型号："  placeholder="xx英尺" value="${detail.ggxx}">--%>
					<%--</c:when>--%>
					<%--<c:otherwise>--%>
						<%--<label style="margin-top:.8em;width:100%;"><span class="red">*</span>规格型号：<span class="red" id="ggxxText"><c:out value="${detail.ggxx}" default="（只需填数字）"/></span></label>--%>
						<%--<input type="hidden" style="text-align: center;" id="ggxx" name="ggxx" placeholder="xx英尺" value="${detail.ggxx}">--%>
						<%--<input type="number" style="text-align: center;" id="lang" class="guige" lname="规格型号：" placeholder="数字(英尺)" value="${detail.ggxx}">--%>
					<%--</c:otherwise>--%>
				<%--</c:choose>--%>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>规格型号：<span class="red" id="ggxxText"><c:out value="${detail.ggxx}" default="（只需填数字）"/></span></label>
				<input type="hidden" style="text-align: center;" id="ggxx" name="ggxx" lname="规格型号：" placeholder="长*宽*高" value="${detail.ggxx}">
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width: 25%">
						<input type="number" class="guige" id="lang" placeholder="长(mm)" value="">
					</div>
					<div class="ui-block-b" style="margin-left: 5px;width: 25%">
						<input type="number" class="guige" id="wide" maxlength="11" placeholder="宽(mm)" value="">
					</div>
					<div class="ui-block-c" style="margin-left: 5px;width: 25%">
						<input type="number" class="guige" id="high" maxlength="11" placeholder="高(mm)" value="">
					</div>
				</div>

				<label style="margin-top:.8em;width:100%;">车厢颜色：</label>
				<select id="cxys" name="cxys" lname="车厢颜色：">
					<c:if test="${not empty options.f2}">
						<c:forEach items="${options.f2}" var="f2">
							<option value="${f2.id}" <c:if test="${detail.cxys eq f2.id}">selected</c:if>>${f2.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">大梁颜色：</label>
				<select id="dlys" name="dlys" lname="大梁颜色：">
					<c:if test="${not empty options.f29}">
						<c:forEach items="${options.f29}" var="f29">
							<option value="${f29.id}" <c:if test="${detail.dlys eq f29.id}">selected</c:if>>${f29.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">漆面：</label>
				<select id="qm" name="qm" lname="漆面：">
					<c:if test="${not empty options.f48}">
						<c:forEach items="${options.f48}" var="f48">
							<option value="${f48.id}" <c:if test="${detail.qm eq f48.id}">selected</c:if>>${f48.pname}</option>
						</c:forEach>
					</c:if>
				</select>
				<input type="hidden" name="pack" value="定制版">
				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>数量：</label>
				<input type="number" style="text-align:center;" id="count" name="count" value="1" placeholder="台数" value="${detail.count}">

				<label style="margin-top:.8em;width:100%;">是否活运：</label>
				<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="sfhy" id="sfhy1" value="0" lname="是否活运：" <c:if test="${detail.sfhy eq 0}">selected</c:if>>是</label>
					<label><input type="radio" name="sfhy" id="sfhy2" value="1" lname="是否活运：" <c:if test="${(empty detail.sfhy) or (detail.sfhy eq 1)}">checked</c:if>>否</label>
				</fieldset>

				<label style="margin-top:.8em;width:100%;">销售状态：</label>
				<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="salesStatus" id="salesStatus1" lname="销售状态：" value="1" <c:if test="${detail.salesStatus eq 1}">checked</c:if>>样车</label>
					<label><input type="radio" name="salesStatus" id="salesStatus0" lname="销售状态：" value="0" <c:if test="${(empty detail.salesStatus) or (detail.salesStatus eq 0)}">checked</c:if>>已定</label>
				</fieldset>

				<label style="margin-top:.8em;width:100%;">牵引销：</label>
				<select id="qyx" name="qyx" lname="牵引销：">
					<c:if test="${not empty options.f3}">
						<c:forEach items="${options.f3}" var="qyx">
							<option value="${qyx.id}" <c:if test="${detail.qyx eq qyx.id}">selected</c:if>>${qyx.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>离地高：</label>
				<input type="number" style="text-align:center;" id="ldgd" name="ldgd"  placeholder="必填（mm）" autocomplete="off" lname="离地高：" onmousewheel="stopScrollFun" onDOMMouseScroll="stopScrollFun" value="${detail.ldgd}">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>前置距：</label>
				<input type="number" style="text-align:center;" id="qzj" name="qzj" placeholder="必填（mm）" autocomplete="off" lname="前置距：" onmousewheel="stopScrollFun"  onDOMMouseScroll="stopScrollFun" value="${detail.qzj}">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>后置距：</label>
				<input type="number" style="text-align:center;" id="hzj" name="hzj" placeholder="必填（mm）" autocomplete="off" lname="置距：" onmousewheel="stopScrollFun"  onDOMMouseScroll="stopScrollFun" value="${detail.hzj}">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>中心距：</label>
				<input type="number" style="text-align:center;" id="zxj" name="zxj" placeholder="必填（mm）" lname="中心距：" autocomplete="off" value="${detail.zxj}">

				<label style="margin-top:.8em;width:100%;width: 100%">车架：</label>
				<%-- 上翼板 --%>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width:45%">
						<select id="syb" name="syb" style="" lname="上翼板：">
							<c:if test="${not empty options.f4}">
								<c:forEach items="${options.f4}" var="syb">
									<option value="${syb.id}" <c:if test="${detail.syb eq syb.id}">selected</c:if>>${syb.pname}</option>
								</c:forEach>
							</c:if>
						</select>
					</div>
					<div class="ui-block-b" style="margin-left:5px;width:45%">
						<select id="sybbz" name="sybbz" style="" lname="上翼板：">
							<option value="140" <c:if test="${detail.sybbz eq 140}">selected</c:if>>上宽140</option>
							<option value="115" <c:if test="${detail.sybbz eq 115}">selected</c:if>>上宽115</option>
							<option value="146" <c:if test="${detail.sybbz eq 146}">selected</c:if>>上宽146</option>
						</select>
					</div>
				</div>

				<%-- 下翼板 --%>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width:45%">
						<select id="xyb" name="xyb" lname="下翼板：">
							<c:if test="${not empty options.f5}">
								<c:forEach items="${options.f5}" var="xyb">
									<option value="${xyb.id}" <c:if test="${detail.xyb eq xyb.id}">selected</c:if>>${xyb.pname}</option>
								</c:forEach>
							</c:if>
						</select>
					</div>
					<div class="ui-block-b" style="margin-left:5px;width:45%">
						<select id="xybbz" name="xybbz" style="" lname="下翼板：">
							<option value="140" <c:if test="${detail.xybbz eq 140}">selected</c:if>>下宽140</option>
							<option value="160" <c:if test="${detail.xybbz eq 160}">selected</c:if>>下宽160</option>
							<option value="146" <c:if test="${detail.xybbz eq 146}">selected</c:if>>下宽146</option>
						</select>
					</div>
				</div>

				<%-- 立板 --%>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width:45%">
						<select id="lb" name="lb" lname="立板：">
							<c:if test="${not empty options.f6}">
								<c:forEach items="${options.f6}" var="lb">
									<option value="${lb.id}" <c:if test="${detail.lb eq lb.id}">selected</c:if>>${lb.pname}</option>
								</c:forEach>
							</c:if>
						</select>
					</div>
					<div class="ui-block-b" style="margin-left:5px;width:45%">
						<select id="lbbz" name="lbbz" style="" lname="立板：">
							<option value="不开孔" <c:if test="${detail.lbbz eq '不开孔'}">selected</c:if>>不开孔</option>
							<option value="开孔" <c:if test="${detail.lbbz eq '开孔'}">selected</c:if>>开孔</option>
						</select>
					</div>
				</div>

				<label style="margin-top:.8em;width:100%;">横梁（<span class="red">含翻转梁</span>）：</label>
				<select id="gcl" name="gcl" lname="横梁（含翻转梁）：">
					<c:if test="${not empty options.f8}">
						<c:forEach items="${options.f8}" var="gcl">
							<option value="${gcl.id}" <c:if test="${detail.gcl eq gcl.id}">selected</c:if>>${gcl.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">横梁备注：</label>
				<input type="text" style="text-align:center;" id="gclbz" name="gclbz"  lname="横梁备注：" value="${detail.gclbz}" placeholder="选填">

				<label style="margin-top:.8em;width:100%;">翻转方向：</label>
				<select id="fzfx" name="fzfx" lname="翻转方向：">
					<c:if test="${not empty options.f55}">
						<c:forEach items="${options.f55}" var="fzfx">
							<option value="${fzfx.id}" <c:if test="${detail.fzfx eq fzfx.id}">selected</c:if>>${fzfx.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>油缸规格：</label>
				<input type="text" id="yggg" name="yggg" placeholder="" lname="油缸规格：" value="${detail.yggg}">

				<label style="margin-top:.8em;width:100%;">边梁：</label>
				<select id="bl" name="bl" lname="边梁：">
					<c:if test="${not empty options.f9}">
						<c:forEach items="${options.f9}" var="bl">
							<option value="${bl.id}" <c:if test="${detail.bl eq bl.id}">selected</c:if>>${bl.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">防水槽：</label>
				<select id="fsc" name="fsc" lname="防水槽：">
					<c:if test="${not empty options.f26}">
						<c:forEach items="${options.f26}" var="fsc">
							<option value="${fsc.id}" <c:if test="${detail.fsc eq fsc.id}">selected</c:if>>${fsc.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">车厢尺寸：</label>
				<select id="cxcc" name="cxcc" lname="车厢尺寸：">
					<c:if test="${not empty options.f25}">
						<c:forEach items="${options.f25}" var="cxcc">
							<option value="${cxcc.id}" <c:if test="${detail.cxcc eq cxcc.id}">selected</c:if>>${cxcc.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<%--原方管--%>
				<label style="margin-top:.8em;width:100%;">厢板边框：</label>
				<select id="fg" name="fg" lname="厢板边框：">
					<c:if test="${not empty options.f10}">
						<c:forEach items="${options.f10}" var="fg">
							<option value="${fg.id}" <c:if test="${detail.fg eq fg.id}">selected</c:if>>${fg.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">车厢底板：</label>
				<select id="cxdb" name="cxdb" lname="车厢底板：">
					<c:if test="${not empty options.f11}">
						<c:forEach items="${options.f11}" var="cxdb">
							<option value="${cxdb.id}" <c:if test="${detail.cxdb eq cxdb.id}">selected</c:if>>${cxdb.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">车厢底板备注：</label>
				<input type="text" style="text-align: center;" name="cxdbbz" id="cxdbbz" lname="车厢底板备注：" maxlength="10" placeholder="备注(不超10个字)" value="${detail.cxdbbz}">

				<label style="margin-top:.8em;width:100%;">侧栏板样式：</label>
				<select id="clbys" name="clbys" lname="侧栏板样式：">
					<c:if test="${not empty options.f12}">
						<c:forEach items="${options.f12}" var="clbys">
							<option value="${clbys.id}" <c:if test="${detail.clbys eq clbys.id}">selected</c:if>>${clbys.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<%--<label style="margin-top:.8em;width:100%;">侧栏板备注：</label>--%>
				<%--<input type="text" style="text-align: center;" name="clbbz" id="clbbz" placeholder="备注">--%>

				<label style="margin-top:.8em;width:100%;">后门样式：</label>
				<select id="hmys" name="hmys" lname="后门样式：">
					<c:if test="${not empty options.f13}">
						<c:forEach items="${options.f13}" var="hmys">
							<option value="${hmys.id}" <c:if test="${detail.hmys eq hmys.id}">selected</c:if>>${hmys.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">爬梯：</label>
				<select id="pt" name="pt" lname="爬梯：">
					<c:if test="${not empty options.f27}">
						<c:forEach items="${options.f27}" var="pt">
							<option value="${pt.id}" <c:if test="${detail.pt eq pt.id}">selected</c:if>>${pt.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">小筐：</label>
				<select id="xk" name="xk" lname="小筐：">
					<c:if test="${not empty options.f24}">
						<c:forEach items="${options.f24}" var="xk">
							<option value="${xk.id}" <c:if test="${detail.xk eq xk.id}">selected</c:if>>${xk.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">紧绳器：</label>
				<input type="text" style="text-align: center;" name="jsq" id="jsq" lname="紧绳器：" placeholder="可备注" value="${detail.jsq}">

				<label style="margin-top:.8em;width:100%;">ABS：</label>
				<select id="abs" name="abs" lname="ABS：">
					<c:if test="${not empty options.f17}">
						<c:forEach items="${options.f17}" var="abs">
							<option value="${abs.id}" <c:if test="${detail.abs eq abs.id}">selected</c:if>>${abs.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">继动阀：</label>
				<select id="jdf" name="jdf" lname="继动阀：">
					<c:if test="${not empty options.f18}">
						<c:forEach items="${options.f18}" var="jdf">
							<option value="${jdf.id}" <c:if test="${detail.jdf eq jdf.id}">selected</c:if>>${jdf.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">备胎支架：</label>
				<select id="btzj" name="btzj" lname="备胎支架：">
					<c:if test="${not empty options.f16}">
						<c:forEach items="${options.f16}" var="btzj">
							<option value="${btzj.id}" <c:if test="${detail.btzj eq btzj.id}">selected</c:if>>${btzj.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">升降器：</label>
				<select id="sjq" name="sjq" lname="升降器：">
					<c:if test="${not empty options.f28}">
						<c:forEach items="${options.f28}" var="sjq">
							<option value="${sjq.id}" <c:if test="${detail.sjq eq sjq.id}">selected</c:if>>${sjq.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">工具箱左：</label>
				<select id="gjxz" name="gjxz" lname="工具箱左：">
					<c:if test="${not empty options.f14}">
						<c:forEach items="${options.f14}" var="gjxz">
							<option value="${gjxz.id}" <c:if test="${detail.gjxz eq gjxz.id}">selected</c:if>>${gjxz.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">工具箱右：</label>
				<select id="gjxy" name="gjxy" lname="工具箱右：">
					<c:if test="${not empty options.f15}">
						<c:forEach items="${options.f15}" var="gjxy">
							<option value="${gjxy.id}" <c:if test="${detail.gjxy eq gjxy.id}">selected</c:if>>${gjxy.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">前支腿：</label>
				<select id="qzt" name="qzt" lname="前支腿：">
					<c:if test="${not empty options.f19}">
						<c:forEach items="${options.f19}" var="qzt">
							<option value="${qzt.id}" <c:if test="${detail.qzt eq qzt.id}">selected</c:if>>${qzt.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">水包空：</label>
				<select id="sbk" name="sbk" lname="水包空：">
					<c:if test="${not empty options.f20}">
						<c:forEach items="${options.f20}" var="sbk">
							<option value="${sbk.id}" <c:if test="${detail.sbk eq sbk.id}">selected</c:if>>${sbk.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">龙门架：</label>
				<select id="lmj" name="lmj" lname="龙门架：">
					<c:if test="${not empty options.f56}">
						<c:forEach items="${options.f56}" var="lmj">
							<option value="${lmj.id}" <c:if test="${detail.lmj eq lmj.id}">selected</c:if>>${lmj.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">板簧：</label>
				<select id="bh" name="bh" lname="板簧：">
					<c:if test="${not empty options.f7}">
						<c:forEach items="${options.f7}" var="bh">
							<option value="${bh.id}" <c:if test="${detail.bh eq bh.id}">selected</c:if>>${bh.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">车轴：</label>
				<select id="cz" name="cz" lname="车轴：">
					<c:if test="${not empty options.f23}">
						<c:forEach items="${options.f23}" var="cz">
							<option value="${cz.id}" <c:if test="${detail.cz eq cz.id}">selected</c:if>>${cz.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">轮胎：</label>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width: 60%">
						<select id="ltxh" name="ltxh" lname="轮胎：">
							<c:if test="${not empty options.f22}">
								<c:forEach items="${options.f22}" var="lut">
									<option value="${lut.id}" <c:if test="${detail.ltxh eq lut.id}">selected</c:if>>${lut.pname}</option>
								</c:forEach>
							</c:if>
						</select>
					</div>
					<div class="ui-block-b" style="margin-left: 5px;width: 35%">
						<input type="number" name="ltsl" id="ltsl" lname="轮胎数量：" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量" value="${detail.ltsl}">
					</div>
				</div>

				<label style="margin-top:.8em;width:100%;">轮圈：</label>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width:70%">
						<select id="gq" name="gq" lname="轮圈：">
							<c:if test="${not empty options.f21}">
								<c:forEach items="${options.f21}" var="lut">
									<option value="${lut.id}" <c:if test="${detail.gq eq lut.id}">selected</c:if>>${lut.pname}</option>
								</c:forEach>
							</c:if>
						</select>
					</div>
					<div class="ui-block-b" style="width:25%">
						<input type="number" id="gqsl" name="gqsl" lname="轮圈数量：" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量" value="${detail.gqsl}">
					</div>
				</div>

				<label style="margin-top:.8em;width:100%;">液压油：</label>
				<select id="yyy" name="yyy" lname="液压油：">
					<c:if test="${not empty options.f57}">
						<c:forEach items="${options.f57}" var="yyy">
							<option value="${yyy.id}" <c:if test="${detail.yyy eq yyy.id}">selected</c:if>>${yyy.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">车头件：</label>
				<select id="ctj" name="ctj" lname="车头件：">
					<c:if test="${not empty options.f58}">
						<c:forEach items="${options.f58}" var="ctj">
							<option value="${ctj.id}" <c:if test="${detail.ctj eq ctj.id}">selected</c:if>>${ctj.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">青藏线：</label>
				<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="qzx" id="qzx1" value="0" style="padding: 1px" <c:if test="${detail.qzx eq 0}">checked="checked"</c:if>>是</label>
					<label><input type="radio" name="qzx" id="qzx2" value="1" <c:if test="${empty detail.qzx or detail.qzx eq 1}">checked="checked"</c:if> >否</label>
				</fieldset>


				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>装货类型：</label>
				<input type="text" id="zhlx" name="zhlx" lname="装货类型："  value="${detail.zhlx}">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>装货吨位：</label>
				<input type="text" id="zhdw" name="zhdw" lname="装货吨位："  value="${detail.zhdw}">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>区域标准：</label>
				<input type="text" id="qybz" name="qybz" placeholder="必须带区域/厂标除外" lname="区域标准：" value="${detail.qybz}">

				<div data-role="content" style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:18px;padding:8px">价格及选配</div>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>标准单价(元)：</label>
				<input type="number" style="text-align:center;" id="price" name="price" placeholder="请输入单价" onkeyup="zzs(this)" onafterpaste="zzs(this)" value="<fmt:formatNumber value="${detail.price}" pattern="##"/>">

				<label style="margin-top:.8em;width:100%;">加配价(元)：</label>
				<input style="text-align:center;" type="number" id="jpj" name="jpj" placeholder="填写下面[其它选装项]的加配价后自动计算" readonly value="<fmt:formatNumber value="${detail.jpj}" pattern="##"/>">

				<!-- 有价格查看权 -->
				<c:if test="${hasYhjRole}">
					<label style="margin-top:.8em;width:100%;">优惠价(元)：</label>
					<input style="text-align:center;" type="number" id="yhj" name="yhj" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写" value="<fmt:formatNumber value="${detail.yhj}" pattern="##"/>">
					<%--<label style="margin-top:.8em;width:100%;">实际优惠价：</label>--%>
					<%--<input style="text-align:center;" type="number" id="sjyh" name="sjyh" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="优惠（元）">--%>
				</c:if>

				<label style="margin-top:.8em;width:100%;">运费(元)：</label>
				<input style="text-align:center;" type="number" id="yf" name="yf" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写" value="<fmt:formatNumber value="${detail.yf}" pattern="##"/>">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>成交价(元)：</label>
				<input style="text-align:center;" type="number" id="cjj" name="cjj" placeholder="标准单价+加配价-优惠价+运费(自动计算)" readonly value="<fmt:formatNumber value="${detail.cjj}" pattern="##"/>">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>定金(元)：</label>
				<%--<input style="text-align:center;" type="number" id="dj" name="dj" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="定金(元)">
        onclick="$('#djPanel').panel('open')"--%>
				<input style="text-align:center;" type="number" id="dj" name="dj" readonly placeholder="样车不用填" onclick="$('#djPanel').panel('open')" value="<fmt:formatNumber value="${detail.dj}" pattern="##"/>">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户返利(元)：<span class="red" id="cMoney"></span></label>
				<input style="text-align:center;" type="number" id="khfl" name="khfl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写" value="<fmt:formatNumber value="${detail.khfl}" pattern="##"/>">
				<input style="text-align:center;" type="hidden" id="hcMoney">

				<label style="margin-top:.8em;width:100%;">个人返利(元)：<span class="red" id="pMoney"></span></label>
				<input style="text-align:center;" type="number" id="grfl" name="grfl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写" value="<fmt:formatNumber value="${detail.grfl}" pattern="##"/>">
				<input style="text-align:center;" type="hidden" id="hpMoney">

				<label style="margin-top:.8em;width:100%;">其它选装项：</label>
				<%--				变更时，显示其它选装项和变更项目--%>
				<c:if test="${flag eq 1}">
					<div class="ui-grid-c">
						<table data-role="table" data-mode="" class="ui-responsive" id="myTable2">
							<tr>
								<td width="18%">其它<br>选装：</td>
								<td width="82%">
								<textarea id="bz" style="width: 100%;margin: 0 auto" readonly="readonly">${conBg.qtxz}</textarea>
								</td>
							</tr>
							<c:if test="${not empty conBg.bgjl}">
								<tr>
									<td>变更<br>记录：</td>
									<td>
									<textarea id="bgqtjl" style="width: 100%;margin: 0 auto" readonly="readonly">${conBg.bgjl}</textarea>
									</td>
								</tr>
							</c:if>
							<c:if test="${not empty conBg.bgxz}">
								<tr>
									<td style="color:red">变更<br>选装:</td>
									<td>
									<textarea id="bgxz" style="width: 100%;margin: 0 auto;color:red" readonly="readonly">${conBg.bgxz}</textarea>
									<p style="color:blue">请重新选择或新增变更项目，以上【红色字体】内容将被完全覆盖！</p>
									</td>
								</tr>
							</c:if>
						</table>
					</div>
				</c:if>
				<script type="text/javascript">
          $(function() {

            $.fn.selectRange = function(start, end) {
              return this.each(function() {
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
            var bgxzListLength = ${fn:length(conBg.bgxzList)};
            var ser = (bgxzListLength != '') ? (Number(bgxzListLength) + 1) : 2;
            // var ser = 2;
            // 动态添加备注信息
            $("#addBz").click(function() {
              $("#qtxz").append(
                '<div data-role="content" class="ui-grid-a">' +
                '<div data-role="content" class="ui-block-a" style="width: 80%;padding-left:0">' +
                '<textarea rows="1" cols="50" id="bz'+ser+'" name="bzList" placeholder="不用写序号，系统自动生成"></textarea>' +
                '</div>' +
                '<div data-role="content" class="ui-block-b" style="width:18%;float:right">' +
                '<input type="number" id="cprice'+ser+'" name="cpriceList" class="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">' +
                '</div>' +
                '</div>'
              ).trigger("create");
              // 文字后焦点
              // $("#bz"+ser).selectRange(3,5);
              $("#bz"+ser).focus();
              ser++;
            });
          });
				</script>
				<div data-role="content" id="qtxz" style="width:100%;">
					<c:set var="serNumb" value="1" />
					<c:if test="${not empty conBg.bgxzList}">
						<c:forEach items="${conBg.bgxzList}" var="bgxz" varStatus="status">
							<div class="ui-grid-a">
								<div class="ui-block-a" style="width: 80%">
									<c:if test="${status.index lt 9}">
										<c:set var="remark" value="${fn:substring(bgxz.remark, 2, 1000)}"/>
									</c:if>
									<c:if test="${status.index ge 9}">
										<c:set var="remark" value="${fn:substring(bgxz.remark, 3, 1000)}"/>
									</c:if>
									<textarea rows="1" cols="50" id="bz1" name="bzList" placeholder="不用写序号，系统自动生成">${remark}</textarea>
								</div>
								<div class="ui-block-b" style="width:18%;float:right">
									<input type="text" id="cprice1" name="cpriceList" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价"
												 value="${bgxz.cprice}">
								</div>
							</div>
<%--							<c:set var="serNumb" value="${serNumb+1}" />--%>
						</c:forEach>
					</c:if>
					<c:if test="${empty conBg.bgxzList}">
						<div class="ui-grid-a">
							<div class="ui-block-a" style="width: 80%">
								<textarea rows="1" cols="50" id="bz1" name="bzList"></textarea>
							</div>
							<div class="ui-block-b" style="width:18%;float:right">
								<input type="number" id="cprice1" name="cpriceList" style="height:50px" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">
							</div>
						</div>
					</c:if>
				</div>
				<a href="#" id="addBz" style="color: red" class="ui-btn">添加选装</a>
				<!-- 提示信息 -->
				<%--<a href="#mypop" id="showMsg" style="display:none;" data-rel="popup" data-position-to="#addBz"></a>
				<div data-role="popup" id="mypop" class="ui-content" data-arrow="t">
					<p style="color:red">请重新编辑上面【红色字体】变更内容！</p>
				</div>--%>

        <%--上传图片组件--%>
        <c:import url="../common/uploadImg.jsp"/>
        <input type="hidden" id="funId" name="funId" value="${detail.contractId}">

				<div data-role="content">
					<a href="#" id="commit" style="margin-top: 20px" data-role="button" data-ajax="false">提交合同</a>
				</div>
				<div style="height:20px;"></div>
			</div>
		</div>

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
			<a href="#" id="close" data-role="button">关闭</a>
		</div>
		<!-- 客户列表结束-->

		<%--已选定金--%>
		<input type="hidden" id="yxdj" name="yxdj" value="">
		<input type="hidden" id="id" name="id" value="${detail.id}">
		<input type="hidden" id="flag" name="flag" value='<c:out value="${flag}" default="0"/>'>
		<input type="hidden" id="bgzc" name="bgzc" value="${param.bgzc}">
<%--		返利上限标识--%>
		<input type="hidden" id="baFlag" value="1">
		<input type="hidden" id="jpj_last" name="jpj_last" readonly  value='<fmt:formatNumber value="${detail.jpj}" pattern="##"/>'>
	</form>
</div>
</body>
</html>