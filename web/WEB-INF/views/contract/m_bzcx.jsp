<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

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
<script type="text/javascript" src="<c:url value='/js/datebox.js?v=240522'/>"></script>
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

		// 若为外贸区，则显示币种和汇率
		if ($('#aid').val().split('-')[0] == 1280) {
			$('.bzhl').css('display', 'block');
		}
		else {
			$('[name="cjbz"]').remove();
			$('#rate').remove();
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

			// 运费为空则清空运费类型
			if ($('#yf').val() == '') {
				$('[name="yflx"]').remove();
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


			// 销售区域
      if ($.trim($("#aid").val()) == "") {
        serId++;
        info += serId + "、【销售区域】不能为空！<br>\n"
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
			// 挂车样式
			if ($("#gcys").val().trim() == "") {
				serId++;
				info += serId + "、【挂车样式】不能为空！<br>\n"
			}
			// 套餐类型
			if ($("#pack").val() == "") {
				serId++;
				info += serId + "、【套餐类型】不能为空！<br>\n"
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
      // 装货类型
      if ($("#zhlx").val().trim() == "") {
        serId++;
        info += serId + "、【装货类型】不能为空！<br>\n"
      }
      // 装货吨位
      if ($("#zhdw").val().trim() == "") {
        serId++;
        info += serId + "、【装货吨位】不能为空！<br>\n"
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


      // 客户返利
      if ($("#khfl").val().trim() == '') {
        serId++;
        info += serId + "、【客户返利】不能为空！<br>\n"
      }

      // if ($("#khfl").val().trim() > $("#hcMoney").val().trim()) {
      if (parseInt($("#khfl").val().trim()) > parseInt($("#hcMoney").val().trim())) {
        serId++;
        info += spliceInfo(serId, '客户返利', '返利不能大于备案')
			}

      if (parseInt($("#grfl").val().trim()) > parseInt($("#hpMoney").val().trim())) {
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
				commit2("contract", "createNewStand");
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
				var sumPrice = 0;
				$("input[name='cpriceList']").each(function() {
					sumPrice += Number($(this).val());
				});
				
			$("#jpj").val(sumPrice);
			$("#jpj").keyup();
		});
		
		// 挂车样式变化，鹅颈车 穿梁24根，直梁车 穿梁20根，骨架车无
		/*$("#gcys").change(function() {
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
			else {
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
    $("#gcys").change(function () {
      $("#price").val('');
      $("#cjj").val('');
			$("#pack option").remove();
			// alert($("#gcys").find("option:selected").text());
			var gtext = $("#gcys").find("option:selected").text();

			if (gtext.includes("新国标")) {
				// 添加初始返利2000元
				$('#xgbHigh').val('3000');
				$("#pack").append("<option max='4000' value='通用版'>通用版</option>"
				    // "<option max='5000' value='钜惠版'>钜惠版</option>"
								+"<option max='6000' value='凤火轮超级盘刹版'>凤火轮超级盘刹版</option>"
								+"<option max='7000' value='凤火轮超级盘刹升级版'>凤火轮超级盘刹升级版</option>"
								+"<option max='10000' value='超级轻量化版'>超级轻量化版</option>"
								+"<option max='4000' value='富华畅销版'>富华畅销版</option>"
								// +"<option max='10000' value='超轻版'>超轻版</option>"
						// 		+"<option max='5000' value='加大盘刹版'>加大盘刹版</option>"
				).selectmenu('refresh');
				// 返利标识
				$('#flag').val(0);
			}
			else {
				$('#xgbHigh').val('0');
				$("#pack").append("<option max='0' value='定制版'>定制版</option>").selectmenu('refresh');
				$('#flag').val(1);
			}

			// 判断出口不开票
      if (gtext.search("出口") > 0) {
				// 选中002否
        $("#jsType1").prop("checked",true).checkboxradio("refresh");
        $("#jsType0").prop("checked",false).checkboxradio("refresh");
			}
			else {
        $("#jsType1").prop("checked",false).checkboxradio("refresh");
        $("#jsType0").prop("checked",true).checkboxradio("refresh");
			}

      // $("#person").selectmenu('refresh');
    });

		$("#pack").change(function() {
			// 添加返利金额
			$('#xgbHigh').val($(this).find('option:selected').attr('max'));
			$("#price").change();
		});
		// 联系人变化，清空成交价和标准价
    $("#person").change(function () {
      $("#price").val('');
      $("#cjj").val('');
    });

		// 规格型号
		$('.guige').change(function() {
			$('#ggxxText').html($('#lang').val()+"*"+$('#wide').val()+"*"+$('#high').val());
			$('#ggxx').val($('#ggxxText').html());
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
          "flag": $('#flag').val()}; // 新国标0， 板簧1

        $.ajax({
          type: 'POST',
          url: '/oa/rrecord/getBAMoney',
          contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          traditional: true, //传统的方式来序列化数据
          data: JSON.stringify(list),
          success: function (result) {
            // alert(result.cMoney);
            var cMoney = Number(result.cMoney);
            var pMoney = Number(result.pMoney);
						var xgbHigh = Number($('#xgbHigh').val());

						// alert(cMoney + '--'+ pMoney + '--'+ xgbHigh);

            if(cMoney != undefined) {
              // 套餐返利不能大于备案返利
							if (xgbHigh > 0) {
								cMoney = (xgbHigh > cMoney) ? cMoney : xgbHigh;
              }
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

	// 控制运费类型是佛显示
	function tesYflx(obj) {
		if (obj.value > 0) {
			$('#zflx').show();
			$('#zflxf').show();
		}
		else {
			$('#zflx').hide();
			$('#zflxf').hide();
		}
	}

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
		<form id="contract"  data-ajax="false">
		<div data-role="header" data-position="fixed">
			<a href="#myConfirm" data-position-to="window"  data-rel="popup" data-inline="true" class="ui-btn ui-btn-left ui-corner-all ui-shadow ui-icon-home ui-btn-icon-left">主页</a>
			<h1>首达汽车定车合同</h1>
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
	      <label style="width:100%;">销售区域：</label>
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

<%--				<a style="margin-top: .5em; float: right;margin-right: .2em" href="#djPanel" data-role="button">查看客户定金</a>--%>
				<a style="margin-top: .5em; " href="#djPanel" data-role="button">查看客户定金</a>
	      <label style="margin-top:.8em;width:100%;">个人客户：</label>
	      <div class="ui-grid-a">
	        <div class="ui-block-a" style="width: 25%">
	          <input type="text" name="khmc" id="khmc" placeholder="客户名">
	        </div>
	        <div class="ui-block-b" style="margin-left: 5px;width: 70%">
	          <input type="text" name="khdh" id="khdh" maxlength="11" placeholder="电话">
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
				<div class="ui-grid-a datebox">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>合同日期：</label>
					<input type="text" id="htrqStr" name="htrqStr" value="${currentDate}" readonly>
				</div>
        <a href="#popupView" data-rel="popup" data-transition="flip" class="ui-btn ui-corner-all" style="color: blue">计算预提日期</a>

				<div class="ui-grid-a datebox">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>预提日期：</label>
					<input type="text" id="ccrqStr" name="ccrqStr" readonly>
				</div>
	      <div data-role="content" style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:16px;width:100%;">车辆配置信息</div>

       <label style="margin-top:.8em;width:100%;">新旧车：</label>
       <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
         <label><input type="radio" name="trans" id="trans1" value="0" checked>新车</label> 
         <%--<label><input type="radio" name="trans" id="trans2" value="1">置换</label>--%>
       </fieldset>
        
        
        <div data-role="content" id="xshDiv" style="display:none;padding-left: 0">
	        <label style="margin-top:.8em;width:100%;color:red;float: left">是否新上户：</label>
	        <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
	          <label><input type="radio" name="xsh" id="xsh1" value="0" checked>新车公告</label> 
	          <label><input type="radio" name="xsh" id="xsh2" value="1">原车手续</label>
	        </fieldset>
        </div>

        <label style="margin-top:.8em;width:100%;">销售方式：</label>
        <fieldset style="margin-left: 10px" data-role="controlgroup" data-type="horizontal">
          <label><input type="radio" name="salesType" id="salesType0" value="0" checked="checked">零售</label> 
          <label><input type="radio" name="salesType" id="salesType1" value="1">团购</label>
          <label><input type="radio" name="salesType" id="salesType2" value="2">转介绍</label>
        </fieldset>

        <label style="margin-top:.8em;width:100%;">动力类型：</label>
        <fieldset data-role="controlgroup" data-type="horizontal" style="width: 100%;margin-left:10px;">
          <label><input type="radio"  name="qydl" id="qydl1" value="1" checked>油</label>
          <label><input type="radio" name="qydl" id="qydl2" value="2">LNG</label>
          <label><input type="radio" name="qydl" id="qydl3" value="3">CNG</label>
          <label><input type="radio" name="qydl" id="qydl4" value="4">电</label>
          <label><input type="radio" name="qydl" id="qydl5" value="5">甲醇</label>
          <label><input type="radio" name="qydl" id="qydl6" value="6">氢</label>
        </fieldset>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>牵引车：</label>
        <input type="text" name="qyc" id="qyc" placeholder="牵引车型号">
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>挂车样式：</label>
	      <select id="gcys" name="gcys">
					<option value="">请选择</option>
	        <c:if test="${not empty options.f1}">
	          <c:forEach items="${options.f1}" var="gcys">
							<c:if test="${gcys.ftype eq 1 or gcys.ftype eq 2}">
	            	<option value="${gcys.id}">${gcys.pname}</option>
							</c:if>
	          </c:forEach>
	        </c:if>
	      </select>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>套餐类型：</label>
				<select id="pack" name="pack">
					<option value="">请选择</option>
				</select>

				<label style="margin-top:.8em;width:100%;color: #bd2130">结算方式：</label>
				<fieldset style="margin-left: 10px" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="jsType" id="jsType0" value="1" checked="checked">001开</label>
					<label><input type="radio" name="jsType" id="jsType1" value="2">002否</label>
				</fieldset>

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>数量：</label>
				<input type="number" style="text-align:center;" id="count" name="count" value="1" placeholder="台数">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>规格型号：<span class="red" id="ggxxText"><c:out value="${detail.ggxx}" default="（只需填数字）"/></span></label>
				<input type="hidden" style="text-align: center;" id="ggxx" name="ggxx" placeholder="长*宽*高">
				<div class="ui-grid-a">
					<div class="ui-block-a" style="width: 25%">
						<input type="number" class="guige" id="lang" placeholder="长(mm)" value="${detail.khmc}">
					</div>
					<div class="ui-block-b" style="margin-left: 5px;width: 25%">
						<input type="number" class="guige" id="wide" maxlength="11" placeholder="宽(mm)" value="${detail.khdh}">
					</div>
					<div class="ui-block-c" style="margin-left: 5px;width: 25%">
						<input type="number" class="guige" id="high" maxlength="11" placeholder="高(mm)" value="${detail.khdh}">
					</div>
				</div>
				
				<label style="margin-top:.8em;width:100%;">车厢颜色：</label>
				<select id="cxys" name="cxys">
	        <c:if test="${not empty options.f2}">
	          <c:forEach items="${options.f2}" var="cxys">
	            <option value="${cxys.id}">${cxys.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">大梁颜色：</label>
	      <select id="dlys" name="dlys">
          <c:if test="${not empty options.f29}">
            <c:forEach items="${options.f29}" var="f29">
              <option value="${f29.id}">${f29.pname}</option>
            </c:forEach>
          </c:if>
        </select>

				<label style="margin-top:.8em;width:100%;">漆面：</label>
				<select id="qm" name="qm">
					<c:if test="${not empty options.f48}">
						<c:forEach items="${options.f48}" var="f48">
							<option value="${f48.id}">${f48.pname}</option>
						</c:forEach>
					</c:if>
				</select>

	      <label style="margin-top:.8em;width:100%;">是否活运：</label>
	      <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
	        <label><input type="radio" name="sfhy" id="sfhy1" value="0">是</label>
	        <label><input type="radio" name="sfhy" id="sfhy2" value="1" checked="checked">否</label>
	      </fieldset>

	      <label style="margin-top:.8em;width:100%;">销售状态：</label>
	      <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
	        <label><input type="radio" name="salesStatus" id="salesStatus1" value="1">样车</label>
	        <label><input type="radio" name="salesStatus" id="salesStatus0" value="0" checked="checked">已定</label>
	      </fieldset>

	      <%--<label style="margin-top:.8em;width:100%;">牵引座：</label>--%>
	      <%--<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">--%>
	        <%--<label><input type="radio" name="qyz" id="qyz1" value="0" checked="checked">自备</label> --%>
	        <%--<label><input type="radio" name="qyz" id="qyz2" value="1">厂配</label>--%>
	      <%--</fieldset>--%>
	      
	      <label style="margin-top:.8em;width:100%;">牵引销：</label>
        <select id="qyx" name="qyx">
          <c:if test="${not empty options.f3}">
            <c:forEach items="${options.f3}" var="qyx">
              <option value="${qyx.id}">${qyx.pname}</option>
            </c:forEach>
          </c:if>
        </select>
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>离地高：</label>
	      <input type="number" style="text-align:center;" id="ldgd" name="ldgd"  placeholder="必填（mm）" onmousewheel="stopScrollFun" onDOMMouseScroll="stopScrollFun">
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>前置距：</label>
	      <input type="number" style="text-align:center;" id="qzj" name="qzj" placeholder="必填（mm）" onmousewheel="stopScrollFun"  onDOMMouseScroll="stopScrollFun">
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>后置距：</label>
	      <input type="number" style="text-align:center;" id="hzj" name="hzj" placeholder="必填（mm）" onmousewheel="stopScrollFun"  onDOMMouseScroll="stopScrollFun">
	      
	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>中心距：</label>
	      <input type="number" style="text-align:center;" id="zxj" name="zxj" placeholder="必填（mm）">
	      
	      <!-- 置换车配置信息 -->
	      <div data-role="content" id="jcpz1" style="display:none;width: 100%;padding-left:0">
					<label style="margin-top:.8em;width:100%;"><span class="red">*</span>空载黄油嘴离地高：</label>
					<input type="number" style="text-align:center;" id="hyz" name="hyz" placeholder="数字（mm）">
				</div>
				<div data-role="content" id="jcpz2" style="display:none;width: 100%;padding-left:0">
					<label style="width:100%;"><span id="s_qx" class="red">*</span>前悬：</label>
          <input type="number" style="text-align:center;" id="qx" name="qx" placeholder="数字（mm）">
          
          <label style="margin-top:.8em;width:100%;"><span id="s_zj" class="red">*</span>轴距：</label>
          <input type="number" style="text-align:center;" id="zj" name="zj" placeholder="数字（mm）">
          
          <label style="margin-top:.8em;width:100%;"><span id="s_xcz" class="red">*</span>行车证外形尺寸：</label>
          <input type="text" style="text-align:center;" id="xcz" name="xcz" placeholder="外形尺寸（mm）">
	      </div>
	      
				<label style="margin-top:.8em;width:100%;width: 100%">车架：</label>
				<%-- 上翼板 --%>
				<div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <select id="syb" name="syb" style="">
		          <c:if test="${not empty options.f4}">
		            <c:forEach items="${options.f4}" var="syb">
		              <option value="${syb.id}">${syb.pname}</option>
		            </c:forEach>
		          </c:if>
		        </select>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <select id="sybbz" name="sybbz" style="">
              <option value="115">上宽115</option>
              <option value="140">上宽140</option>
              <option value="146">上宽146</option>
            </select>
          </div>
        </div>
        
				<%-- 下翼板 --%>
				<div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <select id="xyb" name="xyb">
		          <c:if test="${not empty options.f5}">
		            <c:forEach items="${options.f5}" var="xyb">
		             <option value="${xyb.id}">${xyb.pname}</option>
		            </c:forEach>
		          </c:if>
		        </select>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <select id="xybbz" name="xybbz" style="">
              <option value="140">下宽140</option>
              <option value="160">下宽160</option>
              <option value="146">下宽146</option>
            </select>
          </div>
        </div>
        
        <%-- 立板 --%>
        <div class="ui-grid-a">
          <div class="ui-block-a" style="width:45%">
            <select id="lb" name="lb">
		          <c:if test="${not empty options.f6}">
		            <c:forEach items="${options.f6}" var="lb">
		             <option value="${lb.id}">${lb.pname}</option>
		            </c:forEach>
		          </c:if>
		        </select>
          </div>
          <div class="ui-block-b" style="margin-left:5px;width:45%">
            <select id="lbbz" name="lbbz" style="">
              <option value="开孔">开孔</option>
              <option value="不开孔">不开孔</option>
            </select>
          </div>
        </div>
					      
	      <label style="margin-top:.8em;width:100%;">横梁：</label>
	      <select id="gcl" name="gcl">
	        <c:if test="${not empty options.f8}">
	          <c:forEach items="${options.f8}" var="gcl">
	            <option value="${gcl.id}">${gcl.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">横梁备注：</label>
	      <input type="text" style="text-align:center;" id="gclbz" name="gclbz" value="" placeholder="选填">
	
	      <label style="margin-top:.8em;width:100%;">边梁：</label>
	      <select id="bl" name="bl">
	        <c:if test="${not empty options.f9}">
	          <c:forEach items="${options.f9}" var="bl">
	            <option value="${bl.id}">${bl.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">防水槽：</label>
	      <select id="fsc" name="fsc">
          <c:if test="${not empty options.f26}">
            <c:forEach items="${options.f26}" var="fsc">
              <option value="${fsc.id}">${fsc.pname}</option>
            </c:forEach>
          </c:if>
        </select>
	      
	      <label style="margin-top:.8em;width:100%;">车厢尺寸：</label>
	      <select id="cxcc" name="cxcc">
	        <c:if test="${not empty options.f25}">
	          <c:forEach items="${options.f25}" var="cxcc">
	            <option value="${cxcc.id}">${cxcc.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
				<%--原方管--%>
	      <label style="margin-top:.8em;width:100%;">厢板边框：</label>
	      <select id="fg" name="fg">
	        <c:if test="${not empty options.f10}">
	          <c:forEach items="${options.f10}" var="fg">
	            <option value="${fg.id}">${fg.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">车厢底板：</label>
	      <select id="cxdb" name="cxdb">
	        <c:if test="${not empty options.f11}">
	          <c:forEach items="${options.f11}" var="fg">
	            <option value="${fg.id}">${fg.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">车厢底板备注：</label>
	      <input type="text" style="text-align: center;" name="cxdbbz" id="cxdbbz" maxlength="10" placeholder="备注(不超10个字)">
	      
	      <label style="margin-top:.8em;width:100%;">侧栏板样式：</label>
	      <select id="clbys" name="clbys">
	        <c:if test="${not empty options.f12}">
	          <c:forEach items="${options.f12}" var="clbys">
	            <option value="${clbys.id}">${clbys.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <%--<label style="margin-top:.8em;width:100%;">侧栏板备注：</label>--%>
	      <%--<input type="text" style="text-align: center;" name="clbbz" id="clbbz" placeholder="备注">--%>
	      
	      <label style="margin-top:.8em;width:100%;">后门样式：</label>
	      <select id="hmys" name="hmys">
	        <c:if test="${not empty options.f13}">
	          <c:forEach items="${options.f13}" var="hmys">
	            <option value="${hmys.id}">${hmys.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;;"><span style="color: #FF0000">每侧开篷杆孔：</span></label>
        <input type="text" style="text-align: center;" name="pgksl" id="pgksl" placeholder="可备注">
	      
	      <label style="margin-top:.8em;width:100%;">篷杆数量：</label>
	      <input type="number" style="text-align: center;" name="pgsl" id="pgsl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量">
	      
	      <label style="margin-top:.8em;width:100%;">爬梯：</label>
	      <select id="pt" name="pt">
          <c:if test="${not empty options.f27}">
            <c:forEach items="${options.f27}" var="pt">
              <option value="${pt.id}">${pt.pname}</option>
            </c:forEach>
          </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">小框：</label>
	      <select id="xk" name="xk">
	        <c:if test="${not empty options.f24}">
	          <c:forEach items="${options.f24}" var="xk">
	            <option value="${xk.id}">${xk.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
        
	      <label style="margin-top:.8em;width:100%;">紧绳器：</label>
	      <input type="text" style="text-align: center;" name="jsq" id="jsq" placeholder="可备注">
	      
	      <label style="margin-top:.8em;width:100%;">工具箱左：</label>
	      <select id="gjxz" name="gjxz">
	        <c:if test="${not empty options.f14}">
	          <c:forEach items="${options.f14}" var="gjxz">
	            <option value="${gjxz.id}">${gjxz.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">工具箱右：</label>
	      <select id="gjxy" name="gjxy">
	        <c:if test="${not empty options.f15}">
	          <c:forEach items="${options.f15}" var="gjxy">
	            <option value="${gjxy.id}">${gjxy.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">备胎支架：</label>
	      <select id="btzj" name="btzj">
	        <c:if test="${not empty options.f16}">
	          <c:forEach items="${options.f16}" var="btzj">
	            <option value="${btzj.id}">${btzj.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">升降器：</label>
        <select id="sjq" name="sjq">
          <c:if test="${not empty options.f28}">
            <c:forEach items="${options.f28}" var="sjq">
              <option value="${sjq.id}">${sjq.pname}</option>
            </c:forEach>
          </c:if>
        </select>
	      
	      <label style="margin-top:.8em;width:100%;">ABS：</label>
	      <select id="abs" name="abs">
	        <c:if test="${not empty options.f17}">
	          <c:forEach items="${options.f17}" var="abs">
	            <option value="${abs.id}">${abs.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">继动阀：</label>
	      <select id="jdf" name="jdf">
	        <c:if test="${not empty options.f18}">
	          <c:forEach items="${options.f18}" var="jdf">
	            <option value="${jdf.id}">${jdf.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">前支腿：</label>
	      <select id="qzt" name="qzt">
	        <c:if test="${not empty options.f19}">
	          <c:forEach items="${options.f19}" var="qzt">
	            <option value="${qzt.id}">${qzt.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      
	      <label style="margin-top:.8em;width:100%;">水包空：</label>
	      <select id="sbk" name="sbk">
	        <c:if test="${not empty options.f20}">
	          <c:forEach items="${options.f20}" var="sbk">
	            <option value="${sbk.id}">${sbk.pname}</option>
	          </c:forEach>
	        </c:if>
	      </select>
	      	      
	      <label style="margin-top:.8em;width:100%;">板簧：</label>
	      <label data-role="content" id="bhxzDiv" style="display:none;padding-left: 0">
		      <select id="bhxz" name="bhxz">
		       <option value="0">自备</option>
		       <option value="1">厂配</option>
		      </select>
	      </label>
        <select id="bh" name="bh">
          <c:if test="${not empty options.f7}">
            <c:forEach items="${options.f7}" var="bh">
              <option value="${bh.id}">${bh.pname}</option>
            </c:forEach>
          </c:if>
        </select>  
        
        <label style="margin-top:.8em;width:100%;">车轴：</label>
        <select id="cz" name="cz">
          <c:if test="${not empty options.f23}">
            <c:forEach items="${options.f23}" var="cz">
              <option value="${cz.id}">${cz.pname}</option>
            </c:forEach>
          </c:if>
        </select>
	      
	      <label style="margin-top:.8em;width:100%;">轮圈：</label>
         <div class="ui-grid-a">
           <div class="ui-block-a" style="width:70%">
             <select id="gq" name="gq">
                <c:if test="${not empty options.f21}">
                  <c:forEach items="${options.f21}" var="lut">
                    <option value="${lut.id}">${lut.pname}</option>
                  </c:forEach>
                </c:if>
              </select>
           </div>        
           <div class="ui-block-b" style="width:25%">
            <input type="number" id="gqsl" name="gqsl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量">
           </div>
        </div>
	      
	      <label style="margin-top:.8em;width:100%;">轮胎：</label>
	      <div class="ui-grid-a">
          <div class="ui-block-a" style="width: 60%">
            <select id="ltxh" name="ltxh">
		          <c:if test="${not empty options.f22}">
		            <c:forEach items="${options.f22}" var="lut">
		              <option value="${lut.id}">${lut.pname}</option>
		            </c:forEach>
		          </c:if>
		        </select>
          </div>
          <div class="ui-block-b" style="margin-left: 5px;width: 35%">
            <input type="number" name="ltsl" id="ltsl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="数量">
          </div>
        </div>
        	  <%--20250414关闭    --%>
	      <%--<label style="margin-top:.8em;width:100%;">后边梁4.0：</label>--%>
	      <%--<fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">--%>
	        <%--<label><input type="radio" name="scc" id="scc1" value="0">是</label>--%>
	        <%--<label><input type="radio" name="scc" id="scc2" value="1" checked="checked">否</label>--%>
	      <%--</fieldset>--%>
	      
	      <label style="margin-top:.8em;width:100%;">青藏线：</label>
	      <fieldset style="margin-left: 16px" data-role="controlgroup" data-type="horizontal">
	        <label><input type="radio" name="qzx" id="qzx1" value="0" style="padding: 1px">是</label>
	        <label><input type="radio" name="qzx" id="qzx2" value="1" checked="checked">否</label>
	      </fieldset>


				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>装货类型：</label>
				<input type="text" id="zhlx" name="zhlx">

				<label style="margin-top:.8em;width:100%;"><span class="red">*</span>装货吨位：</label>
				<input type="text" id="zhdw" name="zhdw">

	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>区域标准：</label>
	      <input type="text" id="qybz" name="qybz" placeholder="必须带区域/厂标除外">

	      <div data-role="content" style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:18px;padding:8px">价格及选配</div>

	      <label style="margin-top:.8em;width:100%;"><span class="red">*</span>标准单价(元)：</label>
        <input type="number" style="text-align:center;" id="price" name="price" placeholder="请输入单价" onkeyup="zzs(this)" onafterpaste="zzs(this)">
     
        <label style="margin-top:.8em;width:100%;">加配价(元)：</label>
        <input style="text-align:center;" type="number" id="jpj" name="jpj" placeholder="填写下面[其它选装项]的加配价后自动计算" readonly>
        
        <!-- 有价格查看权 -->
        <c:if test="${hasYhjRole}">
	        <label style="margin-top:.8em;width:100%;">优惠价(元)：</label>
	        <input style="text-align:center;" type="number" id="yhj" name="yhj" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写">
	        <%--<label style="margin-top:.8em;width:100%;">实际优惠价：</label>--%>
	        <%--<input style="text-align:center;" type="number" id="sjyh" name="sjyh" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="优惠（元）">--%>
        </c:if>
        
        <label style="margin-top:.8em;width:100%;">运杂费(元)：</label>
        <input style="text-align:center;" type="number" id="yf" name="yf" onkeydown="tesYflx(this)" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写">
				<label id="zflx" style="margin-top:.8em;margin-left: .3em;width:100%;display: none">杂费类型：</label>
				<fieldset id="zflxf" style="margin-left: .5em;display: none" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="yflx" id="yflx1" value="国内" checked>国内</label>
					<label><input type="radio" name="yflx" id="yflx2" value="离岸">离岸</label>
					<label><input type="radio" name="yflx" id="yflx3" value="到岸">到岸</label>
				</fieldset>

				<label class="bzhl" style="margin-top:.8em;width:100%;display: none">成交币种：</label>
				<fieldset class="bzhl" style="margin-left: .5em;display: none" data-role="controlgroup" data-type="horizontal">
					<label><input type="radio" name="cjbz" id="cjbz1" value="美元" checked>美元</label>
					<label><input type="radio" name="cjbz" id="cjbz2" value="人民币">人民币</label>
				</fieldset>
				<label class="bzhl" style="margin-top:.8em;width:100%;display: none">约定汇率：</label>
				<input class="bzhl" style="display: none" type="number" id="rate" name="rate" onkeydown="if(value.length>7) value=value.slice(0,7)" onkeyup="testRate(this)">

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>成交价(元)：</label>
        <input style="text-align:center;" type="number" id="cjj" name="cjj" placeholder="标准单价+加配价-优惠价+运费(自动计算)" readonly>
        
        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>定金(元)：</label>
        <%--<input style="text-align:center;" type="number" id="dj" name="dj" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="定金(元)">
        onclick="$('#djPanel').panel('open')"--%>
				<input style="text-align:center;" type="number" id="dj" name="dj" readonly placeholder="样车不用填" onclick="$('#djPanel').panel('open')">

        <label style="margin-top:.8em;width:100%;"><span class="red">*</span>客户返利(元)：<span class="red" id="cMoney"></span></label>
        <input style="text-align:center;" type="number" id="khfl" name="khfl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写">
        <input style="text-align:center;" type="hidden" id="hcMoney">

        <label style="margin-top:.8em;width:100%;">个人返利(元)：<span class="red" id="pMoney"></span></label>
        <input style="text-align:center;" type="number" id="grfl" name="grfl" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写">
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
	    	   
	    	   var ser = 2;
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
		      <div class="ui-grid-a">
	          <div class="ui-block-a" style="width: 80%">
	            <textarea rows="1" cols="50" id="bz1" name="bzList" placeholder="不用写序号，系统自动生成"></textarea>
	          </div>
	          <div class="ui-block-b" style="width:18%;float:right">
	            <input type="number" id="cprice1" name="cpriceList" style="height:50px" class ="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">
	          </div>
	        </div>
	      </div>
        <a href="#" id="addBz" style="color: red" class="ui-btn">添加选装</a>

				<%--上传图片组件--%>
				<c:import url="../common/uploadImg.jsp"/>
				<%--上传图片组件结束--%>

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
		<%--返利分类--%>
		<input type="hidden" id="flag" name="flag" value="1">
			<%--新国标内部上限--%>
		<input type="hidden" id="xgbHigh">
	</form>
 </div>
</body>
</html>