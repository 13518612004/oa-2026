<%@ page language="java" contentType="text/html; charset=utf-8"
				 pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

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

		.select-read {
			/*color: #007bff;*/
			color: #4168B8FF;
			pointer-events: none;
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

      /*var xx = {"qzx":"0"};
      xx['dd']="你好";
      // console.log("length"+xx.length());
      var kl = Object.keys(xx);
      console.log("keys:"+ kl);

      var dd = {};
      console.log("ddddd:"+ (JSON.stringify(dd) === '{}'));*/

      // 若刷新则重新加载页面。
			if ($('#pack').val() != '定制版' && $('#id').val() == '') {
				window.location = 'initWxMaintain';
			}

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
        <%--// 出车日期--%>
        <%--$('#ccrqStr').val(formatDate('${detail.ccrq}'));--%>
        $('#ccrqStr').mdater();
        $('#ccrqbz').html('（出车日期可修改！）')

        $('#dj').prop("onclick", null);
        $('#khfl').attr('readonly', true);
        $('#grfl').attr('readonly', true);
        $('#yhj').attr('readonly', true);
        $('#yf').attr('readonly', true);

        // 修改标识
        // $('#flag').val(2);
				// TODO:修改标识 ？？？？

				// 若为变更1，则套餐不能选
				if ('${flag}' == '1') {
					$('#pack').attr('disabled', true);
				}
      }
      else {
        // 初始化日历盒
        $('.datebox').mdater();
      }

      $("#home").click(function() {
        $("body").mLoading();
        window.location = "/oa/contract/init";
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
				// return;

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

        // 销售区域
        if (($('#id').val() == '') && $.trim($("#aid").val()) == "") {
          serId++;
          info += serId + "、【销售区域】不能为空！<br>\n"
        }

        // 合同日期
        if ($.trim($("#htrqStr").val()) == "") {
          serId++;
          info += serId + "、【合同日期】不能为空！<br>\n"
        }
        // 出车日期
        if ($("#ccrqStr").val().trim() == "") {
          serId++;
          info += serId + "、【出车日期】不能为空！<br>\n"
        }
        // 牵引车
        if ($("#qyc").val().trim() == "") {
          serId++;
          info += serId + "、【牵引车】不能为空！<br>\n"
        }

        // 新增合同时验证
        if ($('#id').val() == '') {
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

				// 装货吨位
				if ($("#zhdw").val().trim() == "") {
					serId++;
					info += serId + "、【装货吨位】不能为空！<br>\n"
				}
				// 装货类型
				if ($("#zhlx").val().trim() == "") {
					serId++;
					info += serId + "、【装货类型】不能为空！<br>\n"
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

        // 客户返利
        if (($('#id').val() == '') && $("#khfl").val().trim() == '') {
          serId++;
          info += serId + "、【客户返利】不能为空！<br>\n"
        }

        if (($('#id').val() == '') && Number($("#khfl").val().trim()) > Number($("#hcMoney").val().trim())) {
          serId++;
          info += spliceInfo(serId, '客户返利', '返利不能大于备案')
        }

        if (($('#id').val() == '') && Number($("#grfl").val().trim()) > Number($("#hpMoney").val().trim())) {
          serId++;
          info += spliceInfo(serId, '个人返利', '返利不能大于备案')
        }

				$('[name="bzList"]').each(function(i) {
					$(this).val($.trim($(this).val()));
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

          // commit2("contract", "createNewStand");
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

      // 定金选择逻辑处理
      $("#companyYs").on("keyup", "li input", function () {
        console.log($(this).val());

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
      $("#gcys").change(function () {
        $("#price").val('');
        $("#cjj").val('');
      });

      // 联系人变化，清空成交价和标准价
      $("#person").change(function () {
        $("#price").val('');
        $("#cjj").val('');
      });

      // 标准单价
      $("#price").change(function () {
        if ($('#id').val() != '') {return}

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
            "flag":$('#baFlag').val()};

          $.ajax({
            type: 'POST',
            url: '/oa/rrecord/getBAMoney',
            contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            traditional: true, //传统的方式来序列化数据
            data: JSON.stringify(list),
            success: function (result) {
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

			$('.guige').change(function() {
				$('#ggxxText').html($('#lang').val()+"*"+$('#wide').val()+"*"+$('#high').val());
				$('#ggxx').val($('#ggxxText').html());
			});

			// 变更套餐
			$('#pack').change(function() {
				if ($(this).val() == "定制版" && $('#id').val().length == 0) {
					window.location = 'initWxMaintain';
				}
				else {
					var data = {"pid": $(this).find("option:selected").attr('pid')};
					$.ajax({
						type: 'POST',
						url: 'queryStModel',
						contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
						traditional: true, //传统的方式来序列化数据
						data: JSON.stringify(data),
						success: function (result) {
							if (result.length > 0) {
								var index;
								for (index in result) {
									addDefault(result[index].pname, result[index].dval, result[index].type);
								}
								$('#stModel').popup('open');
							}
							else {
								alert('查无“标准版”数据！');
							}
						}
					});
				}
			});

      // 若为标准版则带出默认选项
      if ($('#id').val() != '') {
				// 不是定制版即为标准版时，触发change
				if ('定制版' != $('#pack').val()) {
					$('#pack').change();
				}
        addDefault("pack", $('#pack').val(), 1);
        // 分解规格型号
        if ($('#ggxx').val().length > 0) {
          var data = ($('#ggxx').val()).split("*");
          $('#lang').val(data[0]);
          $('#wide').val(data[1]);
          $('#high').val(data[2]);
        }
      }
    });
    // $ end

		function addDefault(id, val, typ) {
			var obj = $("#"+id);
			if (typ == 1) {
				obj.val(val)
						.addClass("select-read")
						.selectmenu('refresh');
			}
			else if (typ == 2) {
				obj.val(val)
						.css('color', '#4168B8FF')
						.addClass("select-read");
			}
			else if (typ == 3) {
				$('input[name="' + id + '"]').each(function () {
					if ($(this).val() ==  val) {
						$(this).attr('checked', true);
						$(this).checkboxradio('refresh');
					}
					else {
						$(this).parent().remove();
					}
				});
			}
		}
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

          // 查询客户名下的预收（定金、尾款）
          getCompanyYs(customerId);
        }
      });
    };// getPersons end

    // 查询客户名下的预收（定金、尾款）
    function getCompanyYs(companyId) {
      $("#companyYs li").remove();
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

    // 计算出车日期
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
			<h1>维修置换合同</h1>
			<a href="#" onclick="backTop()" data-position-to="window"  data-rel="popup" data-icon="arrow-u" data-inline="true" class="ui-btn ui-btn-right ui-corner-all ui-shadow ui-icon-up">顶端</a>
		</div>

<%--		标准版提醒--%>
		<div data-role="popup" id="stModel" data-overlay-theme="a" data-theme="a" style="max-width:400px;" class="ui-corner-all" data-history="false">
			<div data-role="header" data-theme="a" class="ui-corner-top">
				<h1>标准版</h1>
			</div>
			<div id="logInfo" data-role="content" data-theme="d" class="ui-corner-bottom ui-content">
				<span style="color:#4168b8">蓝色字体</span>为默认选项。
			</div>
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
				<label for="pack" style="margin-top:.8em;width:100%;"><span class="red">*</span>套餐类型：</label>
				<select id="pack" name="pack">
					<option value="定制版">定制版</option>
					<option value="标准版" pid="401" <c:if test="${detail.pack eq '标准版'}">selected</c:if>>标准版</option>
				</select>

				<c:choose>
					<c:when test="${empty detail.id}">
						<label for="aid" style="width:100%;">销售区域：</label>
						<select id="aid" name="aid">
							<c:if test="${not empty ywqy}">
								<c:forEach items="${ywqy}" var="yw">
									<option value="${yw.aid}">${yw.qy}</option>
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
								<input type="text" name="companyName" id="companyName" readonly placeholder="点击右侧查询按钮选择客户">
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

<%--						<a style="margin-top: .5em; float: right;margin-right: .2em" href="#djPanel" data-role="button">查看客户定金</a>--%>
						<a style="margin-top: .5em;" href="#djPanel" data-role="button">查看客户定金</a>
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
						<input type="text" name="khmc" id="khmc" lname="个人名称：" placeholder="客户名" value="${detail.khmc}" AUTOCOMPLETE="off">
					</div>
					<div class="ui-block-b" style="margin-left: 5px;width: 70%">
						<input type="text" name="khdh" id="khdh" maxlength="11" lname="个人电话：" placeholder="电话" value="${detail.khdh}" AUTOCOMPLETE="off">
					</div>
				</div>

				<div data-role="popup" id="popupView" class="ui-content" data-overlay-theme="b" data-position-to="window" data-dismissible="true">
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
        <script>
          $(function () {

          })
        </script>


				<div class="ui-grid-a datebox">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>合同日期：</label>
					<input type="text" id="htrqStr" name="htrqStr" value="${currentDate}" readonly>
				</div>
				<a href="#popupView" data-rel="popup" data-transition="flip" class="ui-btn ui-corner-all" style="color: orange">计算预提日期</a>

				<div class="ui-grid-a datebox">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>预提日期：<span class="red" id="ccrqbz"></span></label>
					<input type="text" id="ccrqStr" name="ccrqStr" readonly lname="预提日期：" value="<c:out value='${ccrq}' default='${currentDate}' />">
				</div>
				<div data-role="content" style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:16px;width:100%;">车辆配置信息</div>

				<label style="margin-top:.8em;width:100%;">新旧车：</label>
				<fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
					<label><input type="radio" name="trans" id="trans2" value="1" checked>置换</label>
				</fieldset>


				<%--<div data-role="content" id="xshDiv" style="padding-left: 0">--%>
				<label style="margin-top:.8em;width:100%;color:red;float: left">是否新上户：</label>
				<fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
					<%--<label><input type="radio" name="xsh" id="xsh1" value="0" <c:if test="${detail.xsh eq 0}">checked</c:if>>新车公告</label>--%>
					<label><input type="radio" name="xsh" id="xsh2" value="1" <c:if test="${empty detail.xsh or (detail.xsh eq 1)}">checked</c:if>>原车手续</label>
				</fieldset>
				<%--</div>--%>

				<label style="margin-top:.8em;width:100%;">销售方式：</label>
				<fieldset style="margin-left: 10px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="salesType" id="salesType0" value="0" lname="销售方式：" <c:if test="${empty detail or (detail.salesType eq 0)}">checked</c:if>>零售</label>
					<label><input type="radio" name="salesType" id="salesType1" value="1" lname="销售方式：" <c:if test="${detail.salesType eq 1}">checked</c:if>>团购</label>
					<label><input type="radio" name="salesType" id="salesType2" value="2" lname="销售方式：" <c:if test="${detail.salesType eq 2}">checked</c:if>>转介绍</label>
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
				<input type="text" name="qyc" id="qyc" placeholder="牵引车型号" value="${detail.qyc}" lname="牵引车：" >

				<label style="margin-top:.8em;width:100%;">挂车样式：</label>
				<select id="gcys" name="gcys" lname="挂车样式：">
					<c:if test="${not empty options.f1}">
						<c:forEach items="${options.f1}" var="gcys">
							<option value="${gcys.id}" <c:if test="${detail.gcys eq gcys.id}">selected</c:if>>${gcys.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;color: #bd2130">结算方式：</label>
				<fieldset style="margin-left: 10px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="jsType" id="jsType0" value="1">001开</label>
					<label><input type="radio" name="jsType" id="jsType1" value="2" checked="checked">002否</label>
				</fieldset>

				<c:choose>
					<c:when test="${not empty detail}">
						<label style="margin-top:.8em;width:100%;"><span class="red">*</span>规格型号：</label>
						<input type="text" style="text-align: center;" id="ggxx" name="ggxx" placeholder="长*宽*高" value="${detail.ggxx}" lname="规格型号：">
					</c:when>
					<c:otherwise>
						<label style="margin-top:.8em;width:100%;"><span class="red">*</span>规格型号：<span class="red" id="ggxxText"><c:out value="${detail.ggxx}" default="（只需填数字）"/></span></label>
						<input type="hidden" style="text-align: center;" id="ggxx" name="ggxx" placeholder="长*宽*高" value="${detail.ggxx}">
						<div class="ui-grid-a">
							<div class="ui-block-a" style="width: 25%">
								<input type="number" class="guige" id="lang" placeholder="长(mm)" value="${ggxxList}">
							</div>
							<div class="ui-block-b" style="margin-left: 5px;width: 25%">
								<input type="number" class="guige" id="wide" maxlength="11" placeholder="宽(mm)" value="${detail.khdh}">
							</div>
							<div class="ui-block-c" style="margin-left: 5px;width: 25%">
								<input type="number" class="guige" id="high" maxlength="11" placeholder="高(mm)" value="${detail.khdh}">
							</div>
						</div>
					</c:otherwise>
				</c:choose>

				<label style="margin-top:.8em;width:100%;">车厢颜色：</label>
				<select id="cxys" name="cxys" lname="车厢颜色：">
					<c:if test="${not empty options.f2}">
						<c:forEach items="${options.f2}" var="cxys">
							<option value="${cxys.id}" <c:if test="${detail.cxys eq cxys.id}">selected</c:if>>${cxys.pname}</option>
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

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>数量：</label>
				<input type="number" style="text-align:center;" id="count" name="count" value="1" placeholder="必填" readonly value="${detail.count}">

				<label style="margin-top:.8em;width:100%;">是否活运：</label>
				<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="sfhy" id="sfhy1" value="0" <c:if test="${detail.sfhy eq 0}">checked</c:if> lname="是否活运：">是</label>
					<label><input type="radio" name="sfhy" id="sfhy2" value="1" <c:if test="${empty detail or (detail.sfhy eq 1)}">checked</c:if> lname="是否活运：">否</label>
				</fieldset>

				<label style="margin-top:.8em;width:100%;">销售状态：</label>
				<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="salesStatus" id="salesStatus1" value="1" lname="销售状态：" <c:if test="${detail.salesStatus eq 1}">checked</c:if>>样车</label>
					<label><input type="radio" name="salesStatus" id="salesStatus0" value="0" lname="销售状态：" <c:if test="${empty detail or (detail.salesStatus eq 0)}">checked</c:if>>已定</label>
				</fieldset>

				<%--<label style="margin-top:.8em;width:100%;">牵引座：</label>--%>
				<%--<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">--%>
					<%--<label><input type="radio" name="qyz" id="qyz1" value="0" lname="牵引座：" <c:if test="${empty detail or (detail.qyz eq 0)}">checked</c:if>>自备</label>--%>
					<%--<label><input type="radio" name="qyz" id="qyz2" value="1" lname="牵引座：" <c:if test="${detail.qyz eq 1}">checked</c:if>>购买</label>--%>
				<%--</fieldset>--%>

				<label style="margin-top:.8em;width:100%;">牵引销：</label>
				<select id="qyx" name="qyx" lname="牵引销：">
					<c:if test="${not empty options.f3}">
						<c:forEach items="${options.f3}" var="qyx">
							<option value="${qyx.id}" <c:if test="${detail.qyx eq qyx.id}">selected</c:if>>${qyx.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>离地高：</label>
				<input type="number" style="text-align:center;" id="ldgd" name="ldgd"  lname="离地高：" AUTOCOMPLETE="off" placeholder="必填（mm）" onmousewheel="stopScrollFun" onDOMMouseScroll="stopScrollFun" value="${detail.ldgd}">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>前置距：</label>
				<input type="number" style="text-align:center;" id="qzj" name="qzj" lname="前置距：" AUTOCOMPLETE="off" placeholder="必填（mm）" onmousewheel="stopScrollFun"  onDOMMouseScroll="stopScrollFun" value="${detail.qzj}">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>后置距：</label>
				<input type="number" style="text-align:center;" id="hzj" name="hzj" lname="后置距：" AUTOCOMPLETE="off" placeholder="必填（mm）" onmousewheel="stopScrollFun"  onDOMMouseScroll="stopScrollFun" value="${detail.hzj}">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>中心距：</label>
				<input type="number" style="text-align:center;" id="zxj" name="zxj" lname="中心距：" AUTOCOMPLETE="off" placeholder="必填（mm）" value="${detail.zxj}">

				<!-- 置换车配置信息 -->
<%--				<div data-role="content" id="jcpz1" style="width: 100%;padding-left:0">--%>
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>空载黄油嘴离地高：</label>
					<input type="number" style="text-align:center;" id="hyz" name="hyz" lname="空载黄油嘴离地高：" AUTOCOMPLETE="off" placeholder="数字（mm）" value="${detail.hyz}">
<%--				</div>--%>
<%--				<div data-role="content" id="jcpz2" style="width: 100%;padding-left:0">--%>
					<label style="width:100%;"><span id="s_qx" class="red">*</span>前悬：</label>
					<input type="text" style="text-align:center;" id="qx" name="qx" lname="前悬：" placeholder="数字（mm）" AUTOCOMPLETE="off" value="${detail.qx}">

					<label style="margin-top:.8em;width:100%;"><span id="s_zj" class="red">*</span>大本轴距：</label>
					<input type="text" style="text-align:center;" id="zj" name="zj" lname="大本轴距：" placeholder="数字（mm）" AUTOCOMPLETE="off" value="${detail.zj}">

					<label style="margin-top:.8em;width:100%;"><span id="s_xcz" class="red">*</span>行车证外形尺寸：</label>
					<input type="text" style="text-align:center;" id="xcz" name="xcz" lname="行车证外形尺寸：" placeholder="外形尺寸（mm）" AUTOCOMPLETE="off" value="${detail.xcz}">
<%--				</div>--%>

				<label style="margin-top:.8em;width:100%;width: 100%">车架：</label>
				<%-- 上翼板 --%>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width:45%">
						<select id="syb" name="syb" lname="上翼板：">
							<c:if test="${not empty options.f4}">
								<c:forEach items="${options.f4}" var="syb">
									<option value="${syb.id}" <c:if test="${detail.syb == syb.id}">selected</c:if>>${syb.pname}</option>
								</c:forEach>
							</c:if>
						</select>
					</div>
					<div class="ui-block-b" style="margin-left:5px;width:45%">
						<select id="sybbz" name="sybbz" lname="上翼板：">
							<option value="115" <c:if test="${empty detail or (detail.sybbz eq '115')}">selected</c:if>>上宽115</option>
							<option value="140" <c:if test="${detail.sybbz eq '140'}">selected</c:if>>上宽140</option>
							<option value="无" <c:if test="${detail.sybbz eq '无'}">selected</c:if>>无</option>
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
							<option value="140" <c:if test="${empty detail or (detail.xybbz eq '140')}">selected</c:if>>下宽140</option>
							<option value="160" <c:if test="${detail.xybbz eq '160'}">selected</c:if>>下宽160</option>
							<option value="无" <c:if test="${detail.xybbz eq '无'}">selected</c:if>>无</option>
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
							<option value="开孔" <c:if test="${empty detail or (detail.lbbz eq '开孔')}">selected</c:if>>开孔</option>
							<option value="不开孔" <c:if test="${detail.lbbz eq '不开孔'}">selected</c:if>>不开孔</option>
							<option value="无" <c:if test="${detail.lbbz eq '无'}">selected</c:if>>无</option>
						</select>
					</div>
				</div>

        <label style="margin-top:.8em;width:100%;">立柱类型：</label>
        <select id="lzlx" name="lzlx" lname="立柱类型：">
          <c:if test="${not empty options.f41}">
            <c:forEach items="${options.f41}" var="f41">
              <option value="${f41.id}" <c:if test="${detail.lzlx eq f41.id}">selected</c:if>>${f41.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;">立柱厚度：</label>
        <select id="lzhd" name="lzhd" lname="立柱厚度：">
          <c:if test="${not empty options.f39}">
            <c:forEach items="${options.f39}" var="f39">
              <option value="${f39.id}" <c:if test="${detail.lzhd eq f39.id}">selected</c:if>>${f39.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;">立柱在台阶：</label>
        <select id="lzwz" name="lzwz" lname="立柱在台阶：">
          <c:if test="${not empty options.f38}">
            <c:forEach items="${options.f38}" var="f38">
              <option value="${f38.id}" <c:if test="${detail.lzwz eq f38.id}">selected</c:if>>${f38.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;">立柱插库：</label>
        <select id="lzck" name="lzck" lname="立柱插库：">
          <c:if test="${not empty options.f40}">
            <c:forEach items="${options.f40}" var="f40">
              <option value="${f40.id}" <c:if test="${detail.lzck eq f40.id}">selected</c:if>>${f40.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>台阶高度：</label>
        <input type="text" style="text-align:center;" id="tjgd" name="tjgd" lname="台阶高度：" AUTOCOMPLETE="off" placeholder="必填（mm）" value='<c:out value="${detail.tjgd}" default="0"/>'>

				<label style="margin-top:.8em;width:100%;">横梁：</label>
				<select id="gcl" name="gcl" lname="横梁：">
					<c:if test="${not empty options.f8}">
						<c:forEach items="${options.f8}" var="gcl">
							<option value="${gcl.id}" <c:if test="${detail.gcl eq gcl.id}">selected</c:if>>${gcl.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">横梁备注：</label>
				<input type="text" style="text-align:center;" id="gclbz" name="gclbz" lname="横梁备注：" AUTOCOMPLETE="off" placeholder="选填" value='<c:out value="${detail.gclbz}" default="" />'>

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

				<label style="margin-top:.8em;width:100%;">车厢底板：</label>
				<select id="cxdb" name="cxdb" lname="车厢底板：">
					<c:if test="${not empty options.f11}">
						<c:forEach items="${options.f11}" var="cxdb">
							<option value="${cxdb.id}" <c:if test="${detail.cxdb eq cxdb.id}">selected</c:if>>${cxdb.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">车厢底板备注：</label>
				<input type="text" style="text-align: center;" name="cxdbbz" id="cxdbbz" lname="车厢底板备注：" AUTOCOMPLETE="off" maxlength="10" placeholder="备注(不超10个字)" value="${detail.cxdbbz}">

        <label style="margin-top:.8em;width:100%;">紧绳器：</label>
        <input type="text" style="text-align: center;" name="jsq" id="jsq" lname="紧绳器：" placeholder="可备注" AUTOCOMPLETE="off" value="${detail.jsq}">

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

				<label style="margin-top:.8em;width:100%;">侧栏板样式：</label>
        <select id="clbys" name="clbys" lname="侧栏板样式：">
          <c:if test="${not empty options.f12}">
            <c:forEach items="${options.f12}" var="clbys">
              <option value="${clbys.id}" <c:if test="${detail.clbys eq clbys.id}">selected</c:if>>${clbys.pname}</option>
            </c:forEach>
          </c:if>
        </select>

				<label style="margin-top:.8em;width:100%;">节数：</label>
				<input type="text" style="text-align: center;" id="xbjs" name="xbjs" lname="节数：" placeholder="厢板节数/侧（数字）" AUTOCOMPLETE="off" value="${detail.xbjs}">

        <label style="margin-top:.8em;width:100%;">每层高度：</label>
        <input type="text" style="text-align: center;" id="mcgd" name="mcgd" lname="每层高度：" placeholder="单位mm" AUTOCOMPLETE="off" value="${detail.mcgd}">

        <label style="margin-top:.8em;width:100%;">花栏竖称样式：</label>
        <input type="text" style="text-align: center;" id="hlscys" name="hlscys" lname="花栏竖称样式：" placeholder="如：厂标" AUTOCOMPLETE="off" value="${detail.hlscys}">

        <label style="margin-top:.8em;width:100%;">花栏竖称数量：</label>
        <input type="text" style="text-align: center;" id="hlscsl" name="hlscsl" lname="花栏竖称数量：" placeholder="" AUTOCOMPLETE="off" value="${detail.hlscsl}">

        <label style="margin-top:.8em;width:100%;">厢板边框：</label>
        <select id="fg" name="fg" lname="厢板边框：">
          <c:if test="${not empty options.f10}">
            <c:forEach items="${options.f10}" var="fg">
              <option value="${fg.id}" <c:if test="${detail.fg eq fg.id}">selected</c:if>>${fg.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;">花栏边框：</label>
        <select id="hlbk" name="hlbk" lname="花栏边框：">
          <c:if test="${not empty options.f46}">
            <c:forEach items="${options.f46}" var="f46">
              <option value="${f46.id}" <c:if test="${detail.hlbk eq f46.id}">selected</c:if>>${f46.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;">篷布丝：</label>
        <select id="whxgj" name="whxgj" lname="篷布丝：">
          <c:if test="${not empty options.f42}">
            <c:forEach items="${options.f42}" var="f42">
              <option value="${f42.id}" <c:if test="${detail.whxgj eq f42.id}">selected</c:if>>${f42.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <label style="margin-top:.8em;width:100%;">门芯板样式：</label>
        <select id="mxbys" name="mxbys" lname="门芯板样式：">
          <c:if test="${not empty options.f43}">
            <c:forEach items="${options.f43}" var="f43">
              <option value="${f43.id}" <c:if test="${detail.mxbys eq f43.id}">selected</c:if>>${f43.pname}</option>
            </c:forEach>
          </c:if>
        </select>

        <%--新增字段230203--%>
				<label style="margin-top:.8em;width:100%;">侧栏板合页样式：</label>
				<input type="text" id="clbhy" name="clbhy" style="text-align:center;" lname="侧栏板合页样式：" placeholder="如：厂标" AUTOCOMPLETE="off" value="${detail.clbhy}">

				<label style="margin-top:.8em;width:100%;">后门样式：</label>
				<select id="hmys" name="hmys" lname="后门样式：">
					<c:if test="${not empty options.f13}">
						<c:forEach items="${options.f13}" var="hmys">
							<option value="${hmys.id}" <c:if test="${detail.hmys eq hmys.id}">selected</c:if>>${hmys.pname}</option>
						</c:forEach>
					</c:if>
				</select>

        <label style="margin-top:.8em;width:100%;">后门竖称数量：</label>
        <input type="text" style="text-align: center;" id="hmscsl" name="hmscsl" lname="后门竖称数量：" AUTOCOMPLETE="off" value="${detail.hmscsl}">

        <label style="margin-top:.8em;width:100%;">尾灯样式：</label>
        <input type="text" style="text-align: center;" id="wdys" name="wdys" lname="尾灯样式：" AUTOCOMPLETE="off" value="${detail.wdys}">

        <label style="margin-top:.8em;width:100%;">后门合页样式：</label>
        <input type="text" style="text-align: center;" id="hyys" name="hyys" lname="后门合页样式：" AUTOCOMPLETE="off" value="${detail.hyys}">

				<label style="margin-top:.8em;width:100%;">后门合页数量：</label>
				<input type="text" style="text-align: center;" id="hysl" name="hysl" lname="后门合页数量：" AUTOCOMPLETE="off" value="${detail.hysl}">

				<label style="margin-top:.8em;width:100%;">牌照板样式：</label>
        <input type="text" style="text-align: center;" id="pzbys" name="pzbys" lname="牌照板样式：" AUTOCOMPLETE="off" value="${detail.pzbys}">

        <label style="margin-top:.8em;width:100%;">推车器样式：</label>
        <input type="text" style="text-align: center;" id="tcqys" name="tcqys" lname="推车器样式：" AUTOCOMPLETE="off" value="${detail.tcqys}">

				<label style="margin-top:.8em;width:100%;">篷杆数量：</label>
				<input type="text" style="text-align: center;" name="pgsl" id="pgsl" lname="篷杆数量：" AUTOCOMPLETE="off" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="单位（根）" value="${detail.pgsl}">

        <label style="margin-top:.8em;width:100%;;">篷杆开孔：</label>
        <input type="text" style="text-align: center;" name="pgksl" id="pgksl" lname="篷杆开孔：" AUTOCOMPLETE="off" placeholder="可备注" value="${detail.pgksl}">

        <label style="margin-top:.8em;width:100%;">篷杆顺编：</label>
        <select id="pgsb" name="pgsb" lname="篷杆顺编：">
          <c:if test="${not empty options.f44}">
            <c:forEach items="${options.f44}" var="f44">
              <option value="${f44.id}" <c:if test="${detail.pgsb eq f44.id}">selected</c:if>>${f44.pname}</option>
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

				<label style="margin-top:.8em;width:100%;">篷布框：</label>
				<select id="xk" name="xk" lname="篷布框：">
					<c:if test="${not empty options.f24}">
						<c:forEach items="${options.f24}" var="xk">
							<option value="${xk.id}" <c:if test="${detail.xk eq xk.id}">selected</c:if>>${xk.pname}</option>
						</c:forEach>
					</c:if>
				</select>

        <label style="margin-top:.8em;width:100%;;">帽罩样式：</label>
        <select id="mzys" name="mzys" lname="帽罩样式：">
          <c:if test="${not empty options.f30}">
            <c:forEach items="${options.f30}" var="f30">
              <option value="${f30.id}" <c:if test="${detail.mzys eq f30.id}">selected</c:if>>${f30.pname}</option>
            </c:forEach>
          </c:if>
        </select>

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

				<label style="margin-top:.8em;width:100%;">平衡梁：</label>
				<select id="phl" name="phl" lname="平衡梁：">
					<c:if test="${not empty options.f47}">
						<c:forEach items="${options.f47}" var="phl">
							<option value="${phl.id}" <c:if test="${detail.phl eq phl.id}">selected</c:if>>${phl.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">板簧：</label>
				<select id="bhxz" name="bhxz" lname="板簧来源：">
					<option value="0" <c:if test="${empty detail or (detail.bhxz eq 0)}">selected</c:if>>自备</option>
					<option value="1" <c:if test="${detail.bhxz eq 1}">selected</c:if>>购买</option>
				</select>
				<label>&nbsp;</label>
				<select id="bh" name="bh" lname="板簧：">
					<c:if test="${not empty options.f7}">
						<c:forEach items="${options.f7}" var="bh">
							<option value="${bh.id}" <c:if test="${detail.bh eq bh.id}">selected</c:if>>${bh.pname}</option>
						</c:forEach>
					</c:if>
				</select>

				<label style="margin-top:.8em;width:100%;">轮圈：</label>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width:70%">
						<select id="gq" name="gq" lname="轮圈：">
							<c:if test="${not empty options.f21}">
								<c:forEach items="${options.f21}" var="gq">
									<option value="${gq.id}" <c:if test="${detail.gq eq gq.id}">selected</c:if>>${gq.pname}</option>
								</c:forEach>
							</c:if>
						</select>
					</div>
					<div class="ui-block-b" style="width:25%">
						<input type="number" id="gqsl" name="gqsl" lname="轮圈数量：" AUTOCOMPLETE="off" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量" value="${detail.gqsl}">
					</div>
				</div>

				<label style="margin-top:.8em;width:100%;">轮胎：</label>
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width: 60%">
						<select id="ltxh" name="ltxh" lname="轮胎：">
							<c:if test="${not empty options.f22}">
								<c:forEach items="${options.f22}" var="ltxh">
									<option value="${ltxh.id}" <c:if test="${detail.ltxh eq ltxh.id}">selected</c:if>>${ltxh.pname}</option>
								</c:forEach>
							</c:if>
						</select>
					</div>
					<div class="ui-block-b" style="margin-left: 5px;width: 35%">
						<input type="number" name="ltsl" id="ltsl" lname="轮胎数量：" AUTOCOMPLETE="off" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量" value="${detail.ltsl}">
					</div>
				</div>

        <label style="margin-top:.8em;width:100%;">车轴：</label>
        <select id="cz" name="cz" lname="车轴：">
          <c:if test="${not empty options.f23}">
            <c:forEach items="${options.f23}" var="cz">
              <option value="${cz.id}" <c:if test="${detail.cz eq cz.id}">selected</c:if>>${cz.pname}</option>
            </c:forEach>
          </c:if>
        </select>

				<label style="margin-top:.8em;width:100%;">后边梁4.0：</label>
				<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="scc" id="scc1" value="0" lname="后边梁4.0：" <c:if test="${detail.scc eq 0}">checked</c:if>>是</label>
					<label><input type="radio" name="scc" id="scc2" value="1" lname="后边梁4.0：" <c:if test="${empty detail or (detail.scc eq 1)}">checked</c:if>>否</label>
				</fieldset>

				<label style="margin-top:.8em;width:100%;">青藏线：</label>
				<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="qzx" id="qzx1" value="0" lname="青藏线：" style="padding: 1px" <c:if test="${detail.qzx eq 0}">checked</c:if>>是</label>
					<label><input type="radio" name="qzx" id="qzx2" value="1" lname="青藏线：" <c:if test="${empty detail or (detail.qzx eq 1)}">checked</c:if>>否</label>
				</fieldset>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>装货吨位：</label>
        <input type="text" id="zhdw" name="zhdw" lname="装货吨位：" AUTOCOMPLETE="off" value="${detail.zhdw}">

        <%--<label style="margin-top:.8em;width:100%;"><span class="red">*</span>主跑路线：</label>
        <input type="text" id="zplx" name="zplx" value="${detail.zplx}">--%>

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>装货类型：</label>
        <input type="text" id="zhlx" name="zhlx" lname="装货类型：" AUTOCOMPLETE="off" value="${detail.zhlx}">

        <%--<label style="margin-top:.8em;width:100%;">路况等级：</label>
        <select id="lkdj" name="lkdj">
          <c:if test="${not empty options.f45}">
            <c:forEach items="${options.f45}" var="f45">
              <option value="${f45.id}" <c:if test="${detail.lkdj eq f45.id}">selected</c:if>>${f45.pname}</option>
            </c:forEach>
          </c:if>
        </select>--%>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>区域标准：</label>
				<input type="text" id="qybz" name="qybz" placeholder="必须带区域/厂标除外" lname="区域标准：" AUTOCOMPLETE="off" value="${detail.qybz}">

				<div data-role="content" style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:18px;padding:8px">价格及选配</div>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>标准单价(元)：</label>
				<input type="number" style="text-align:center;" id="price" name="price" placeholder="请输入单价" AUTOCOMPLETE="off" onkeyup="zzs(this)" onafterpaste="zzs(this)" value='<fmt:formatNumber value="${detail.price}" pattern="##"/>'>

				<label style="margin-top:.8em;width:100%;">加配价(元)：</label>
				<input style="text-align:center;" type="number" id="jpj" name="jpj" placeholder="填写下面[其它选装项]的加配价后自动计算" AUTOCOMPLETE="off" readonly  value='<fmt:formatNumber value="${detail.jpj}" pattern="##"/>'>
				<input type="hidden" id="jpj_last" name="jpj_last" readonly  value='<fmt:formatNumber value="${detail.jpj}" pattern="##"/>'>

				<!-- 有价格查看权 -->
				<c:if test="${hasYhjRole}">
					<label style="margin-top:.8em;width:100%;">优惠价(元)：</label>
					<input style="text-align:center;" type="number" id="yhj" name="yhj" onkeyup="zzs(this)" onafterpaste="zzs(this)" AUTOCOMPLETE="off" placeholder="仅限第一次提交合同填写" value='<fmt:formatNumber value="${detail.yhj}" pattern="##"/>'>
				</c:if>

				<label style="margin-top:.8em;width:100%;">运费(元)：</label>
				<input style="text-align:center;" type="number" id="yf" name="yf" onkeyup="zzs(this)" onafterpaste="zzs(this)" AUTOCOMPLETE="off" placeholder="仅限第一次提交合同填写" value='<fmt:formatNumber value="${detail.yf}" pattern="##"/>'>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>成交价(元)：</label>
				<input style="text-align:center;" type="number" id="cjj" name="cjj" placeholder="标准单价+加配价-优惠价+运费(自动计算)" AUTOCOMPLETE="off" readonly value='<fmt:formatNumber value="${detail.cjj}" pattern="##"/>'>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>定金(元)：</label>
				<input style="text-align:center;" type="number" id="dj" name="dj" readonly placeholder="样车不用填" AUTOCOMPLETE="off" onclick="$('#djPanel').panel('open')" value='<fmt:formatNumber value="${detail.dj}" pattern="##"/>'>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户返利(元)：<span class="red" id="cMoney"></span></label>
				<input style="text-align:center;" type="number" id="khfl" name="khfl" onkeyup="zzs(this)" onafterpaste="zzs(this)" AUTOCOMPLETE="off" placeholder="仅限第一次提交合同填写" value='<fmt:formatNumber value="${detail.khfl}" pattern="##"/>'>
				<input style="text-align:center;" type="hidden" id="hcMoney">

				<label style="margin-top:.8em;width:100%;">个人返利(元)：<span class="red" id="pMoney"></span></label>
				<input style="text-align:center;" type="number" id="grfl" name="grfl" onkeyup="zzs(this)" onafterpaste="zzs(this)" AUTOCOMPLETE="off" placeholder="仅限第一次提交合同填写" value='<fmt:formatNumber value="${detail.grfl}" pattern="##"/>'>
				<input style="text-align:center;" type="hidden" id="hpMoney">

				<label style="margin-top:.8em;width:100%;">其它选装项：</label>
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
            // 动态添加备注信息
            $("#addBz").click(function() {
              $("#qtxz").append(
                '<div data-role="content" class="ui-grid-a">' +
                '<div data-role="content" class="ui-block-a" style="width: 80%;padding-left:0">' +
                '<textarea rows="1" cols="50" id="bz'+ser+'" name="bzList" placeholder="不用写序号，系统自动生成"></textarea>' +
                // '<textarea rows="1" cols="50" id="bz'+ser+'" name="bzList">'+ser+'、</textarea>' +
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

				<c:if test="${not empty detail}">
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
							<td style="color: red">审批<br>不过：</td>
							<td>
									<textarea id="bgxz" style="width: 100%;margin: 0 auto;color: red" readonly="readonly">${conBg.bgxz}</textarea>
								<span style="color:blue">请重新编辑【审批不过】内容，本次提交时会删除以上变更！以新提交变更为准！</span>
							</td>
						</tr>
						</c:if>
					</table>
				</c:if>


				<div data-role="content" id="qtxz" style="width:100%;">
          <c:set var="serNumb" value="1" />
          <c:if test="${not empty conBg.bgxzList}">
						<c:forEach items="${conBg.bgxzList}" var="bgxz" varStatus="status">
							<div class="ui-grid-a">
								<div class="ui-block-a" style="width: 73%">
									<c:if test="${status.index lt 9}">
										<c:set var="remark" value="${fn:substring(bgxz.remark, 2, 1000)}"/>
									</c:if>
									<c:if test="${status.index ge 9}">
										<c:set var="remark" value="${fn:substring(bgxz.remark, 3, 1000)}"/>
									</c:if>
									<textarea rows="1" cols="50" id="bz1" name="bzList">${remark}</textarea>
								</div>
								<div class="ui-block-b" style="width:25%;float:right">
									<input type="text" id="cprice1" name="cpriceList" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价" AUTOCOMPLETE="off"
												 value="${bgxz.cprice}">
								</div>
							</div>
							<c:set var="serNumb" value="${serNumb+1}" />
						</c:forEach>
          </c:if>
          <c:if test="${empty conBg.bgxzList}">
            <div class="ui-grid-a">
              <div class="ui-block-a" style="width: 80%">
                <textarea rows="1" cols="50" id="bz1" name="bzList" placeholder="不用写序号，系统自动生成"></textarea>
              </div>
              <div class="ui-block-b" style="width:18%;float:right">
                <input type="number" id="cprice1" name="cpriceList" style="height:50px" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">
              </div>
            </div>
          </c:if>
					<%--<div class="ui-grid-a">--%>
						<%--<div class="ui-block-a" style="width: 80%">--%>
							<%--<textarea rows="1" cols="50" id="bz1" name="bzList">1、</textarea>--%>
						<%--</div>--%>
						<%--<div class="ui-block-b" style="width:18%;float:right">--%>
							<%--<input type="number" id="cprice1" name="cpriceList" style="height:50px" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">--%>
						<%--</div>--%>
					<%--</div>--%>
				</div>
				<a href="#" id="addBz" style="color: red" class="ui-btn">添加选装</a>

				<%--上传图片组件--%>
				<c:import url="../common/uploadImg.jsp"/>
        <input type="hidden" id="funId" name="funId" value="${detail.contractId}">
				<%--上传图片组件结束--%>

				<div data-role="content">
					<a href="#" id="commit" style="margin-top: 20px" data-role="button" data-ajax="false">提交合同</a>
				</div>
				<div style="height:20px;"></div>
			</div>
		</div>

		<!-- 客户可用定金 -->
		<div data-role="panel" id="djPanel" class="createWx" data-display="push" data-position="right" data-position-fixed="true">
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
<%--    <input type="hidden" id="flag" name="flag" value="0">--%>
		<%--备案flag， 0：新标 1：整车， 2：单车 上装：3--%>
		<input type="hidden" id="baFlag" name="baFlag" value="3">
		<input type="hidden" id="flag" name="flag" value='<c:out value="${flag}" default="0"/>'>
		<input type="hidden" id="bgzc" name="bgzc" value="${param.bgzc}">
	</form>
</div>
</body>
</html>