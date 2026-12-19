// 验证文本为空(反了)含样式
textEmpty = function(myId) {

  if ($("#" + myId).val().trim() == "") {
    $("#" + myId).css("background-color", "#ff0000");
    $("#" + myId).focus();
    return false;
  } else {

    $("#" + myId).css("background-color", "#ffffff");
    return true;
  }
};

// 判断内容为空
function textIsEmpty(myId) {
  return ($("#" + myId).val().trim() == "") ? true : false;
}

// 提交
commit = function(loginForm, action) {
  $("body").mLoading();
  $("#" + loginForm).attr("method", "post");
  $("#" + loginForm).attr("action", action);
  $("#" + loginForm).submit();
};

//显示加载器
function showLoader() {
  //显示加载器.for jQuery Mobile 1.2.0
  $.mobile.loading('show', {
    text: '加载中...', //加载器中显示的文字
    textVisible: true, //是否显示文字
    theme: 'a',        //加载器主题样式a-e
    textonly: false,   //是否只显示文字
    html: ""           //要显示的html内容，如图片等
  });
}

commit2 = function(loginForm, action) {
  showLoader();
  $("#" + loginForm).attr("method", "post");
  $("#" + loginForm).attr("action", action);
  $("#" + loginForm).submit();
};

// 获取窗口高度
var myHeight = window.innerHeight || document.documentElement.clientHeight
    || document.body.clientHeight;

// 添加背景色
addCss = function(obj) {

  $("#" + obj).css("background", "red");
};

// 获取焦点
onFocus = function(obj) {
  var str = $("#" + obj).val();
  $("#" + obj).val("").focus().val(str);
};

// 比较日期区间
compareDate = function(beginDate, endDate) {
  var beginStr = $("#" + beginDate).val();
  var endStr = $("#" + endDate).val();
  if ((endStr != "") && (beginStr > endStr)) {
    alert("【起始日期】不得大于【截止日期】！");
    return false;
  }
  return true;
};

// 全选
checkAll = function(allId, objName) {
  if ($("#" + allId).attr("checked")) {

    $("[name='" + objName + "']").attr("checked", "checked");
  } else {

    $("[name='" + objName + "']").removeAttr("checked");
  }
};

// 取消全选
cancelAll = function(allId, objName) {
  var objName = "[name='" + objName + "']";
  if ($(objName + ":checked").length < $(objName).length) {

    $("#" + allId).removeAttr("checked");
  } else {
    $("#" + allId).attr("checked", "checked");
  }
};

// 背景色半透明
// 把16进制颜色转换成rgb格式
colorToRGB = function(color) {
  var reg = /^#([0-9a-fA-f]{3}|[0-9a-fA-f]{6})$/g;
  var sColor = color.toLowerCase();
  if (sColor && reg.test(sColor)) {
    if (sColor.length === 4) {
      var sColorNew = "#";
      for (var i = 1; i < 4; i += 1) {
        sColorNew += sColor.slice(i, i + 1).concat(
            sColor.slice(i, i + 1));
      }
      sColor = sColorNew;
    }
    // 处理六位的颜色值
    var sColorChange = [];
    for (var i = 1; i < 7; i += 2) {
      sColorChange.push(parseInt("0x" + sColor.slice(i, i + 2)));
    }
    return sColorChange.join(",");
  } else {
    return color;
  }
};

// 暂时没有用
//setBakckgoundAndOpacity = function(obj, color, opacity) {
//	alert("test....");
//	var rgbaObj = colorToRGB(color);
//	alert("rgbaObj>>" + rgbaObj);
//	if (jQuery.browser.msie && parseInt(jQuery.browser.version) < 9) {
//		alert("ie");
//		// 针对ie 6，7，8 通过设置内部元素position:relative；可以避免被父节点的opacity影响
//		jQuery(obj).children().each(function() {
//			if (jQuery(this).css('position') == 'static') {
//				jQuery(this).css('position', 'relative');
//			}
//		});
//		jQuery(obj).css({
//			'background' : color,
//			'opacity' : opacity
//		});
//	} else {
//		alert("非ie");
//		// 支持rgba颜色格式的浏览器用rgba设置透明背景色
//		jQuery(obj).css({
//			'background' : 'rgba(' + colorToRGB(color) + ',' + opacity + ')'
//		});
//	}
//}

// 数字转大写
daxie = function(n) {
  if (!/^(0|[1-9]\d*)(\.\d+)?$/.test(n))
    return "数据非法";
  if (parseInt(n) == 0) {
    return "零元";
  }
  var unit = "千百拾亿千百拾万千百拾元角分", str = "";
  n += "00";
  var p = n.indexOf('.');
  if (p >= 0)
    n = n.substring(0, p) + n.substr(p + 1, 2);
  unit = unit.substr(unit.length - n.length);
  for (var i = 0; i < n.length; i++)
    str += '零壹贰叁肆伍陆柒捌玖'.charAt(n.charAt(i)) + unit.charAt(i);
  return str.replace(/零(千|百|拾|角)/g, "零").replace(/(零)+/g, "零").replace(
      /零(万|亿|元)/g, "$1").replace(/(亿)万|壹(拾)/g, "$1$2").replace(
      /^元零?|零分/g, "").replace(/元$/g, "元整");
};
var msgId;
// 提示信息主体
showMsgMain = function() {
  $("#message").css("display", "block");
  $("#message").animate({left:'30%'},'slow');
//	msgId = setTimeout("$('#message').animate({left:'200px'},'slow');$('#message').hide(100);$('#message').animate({left:'100%'},'slow')", 10000);
  msgId = setTimeout("$('#message').animate({left:'200px'},'slow');$('#message').hide(100);$('#message').animate({left:'100%'},'slow')", 10000);
};
// 提示信息
showMsg = function(msg) {
  // 清楚延时
  clearTimeout(msgId);
  // 清除message
  $("#message").html('');
  //$('#message').animate({left:'200px'});$('#message').hide();$('#message').animate({left:'100%'});
  $("#message").html(msg);
  //$("#commit").attr("disabled","disabled");
  //setTimeout('$("#commit").attr("disabled",false)', 2000);
  showMsgMain();
};

//验证合同号格式为1905-31-1
function checkContracNo(conNo) {
  var conNoArray = conNo.split("-");
  var flag = false;
  // 三段
  if (conNoArray.length == 3) {
    // 第一段长度4
    if (conNoArray[0].length == 4) {
      // 第一段前两位大于等于19，后两位1-12
      if (conNoArray[0].substr(0,2) >= 18 && conNoArray[0].substr(2,4) >= 1 && conNoArray[0].substr(2,4) <= 12) {
        // 第二段1-31
        if (conNoArray[1].substr(0,1) != 0 && conNoArray[1] >= 1 && conNoArray[1] <= 31) {
          // 第三段大于1
          if (conNoArray[2].substr(0,1) != 0 && conNoArray[2] >= 1) {
            flag = true;
          }
        }
      }
    }
  }
  // 两段
  else if (conNoArray.length == 2) {
    var oneStr = conNoArray[0];
    if (oneStr.length == 5 && oneStr.substr(0,1) == 'D' && Number(oneStr.substr(1,5)) >= 1806) {
      flag = true;
    }
  }

  return flag;
}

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
      '<div class="ui-grid-a">' +
      '<div class="ui-block-a" style="width: 80%">' +
      '<textarea rows="1" cols="50" id="bz'+ser+'" name="bzList">'+ser+'、</textarea>' +
      '</div>' +
      '<div class="ui-block-b" style="width:18%;float:right">' +
      '<input type="number" id="cprice'+ser+'" name="cpriceList" class="cprice_input" onkeyup="this.value=numberCheck(this.value,0)" placeholder="差价">' +
      '</div>' +
      '</div>'
  ).trigger("create");
  // 文字后焦点
  $("#bz"+ser).selectRange(3,5);
  ser++;


});

// 只能为正负整数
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
  }

  // if (num == 0 || num == -0) {
  // 	num = '';
  // }
  // else {
  // 	num = Number(num);
  // }

  return num;
}

//计算成交价
calcCjj = function() {

  var price = $("#price").val();
  var jpj = $("#jpj").val();
  var yhj = $("#yhj").val();
  var cjj = $("#cjj").val();
  var yf = $("#yf").val();

  cjj = 0;
  // +标准价
  if (price != '' && price > 0) {
    cjj += Number(price);
  }
  // +加配价
  if (jpj != '') {
    cjj += Number(jpj);
  }
  // -优惠价
  if (yhj != '' && yhj > 0) {
    cjj += -Number(yhj);
  }
  // +运费价
  if (yf != '' && yf > 0) {
    cjj += Number(yf);
  }

  $("#cjj").val(cjj);
};

//强制正整数
zzs = function(obj) {
  if(obj.value.length==1){this.value=obj.value.replace(/[^1-9]/g,'')}else{obj.value=obj.value.replace(/\D/g,'')}
};

// 不带蒙版提交
commit2 = function(myForm, action) {
//  $("body").mLoading();
  $("#" + myForm).attr("method", "post");
  $("#" + myForm).attr("action", action);
  $("#" + myForm).submit();
};

// 打开合同模板
showModel = function(listId) {
  if (listId == 0) {
    alert("系统中没有合同明细数据！");
    return;
  }
  var top = (document.documentElement.clientHeight-780)/2;
  var left = (document.documentElement.clientWidth-1200)/2;
  // 弹窗选择明细
  window.open("/oa/contract/htModel?conListId="+listId, "合同明细",
      "height=850,width=850,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=yes,resizable=yes,location=no, status=no");
};

// 查询派工明细
showDispatch = function (conId) {
  var top = (document.documentElement.clientHeight-780)/2;
  var left = (document.documentElement.clientWidth-1200)/2;
  // 弹窗选择明细
  window.open("/oa/contract/queryDispatchDetails?contractId="+conId, "派工单明细",
      "height=780,width=1200,top="+top+",left="+left+",toolbar=no,menubar=no,scrollbars=yes,resizable=yes,location=no, status=no");
};
// 返回顶部
backTop = function() {
  $('body,html').animate({scrollTop: $('#page1').offset().top}, 200);
};

// 返回锚点
function backTo(id) {
  $('#'+id).css("background", "#E3F2BB");
  $('body,html').animate({scrollTop: $('#'+id).prev().offset().top}, 200);
}
// 返回锚点
function back(id) {
  $('body,html').animate({scrollTop: $('#'+id).offset().top}, 100);
}
// 隐藏加载蒙版
function hideLoader() {$.mobile.loading('hide');}

// 验证值是否为空
function checkEmpty(obj) {
  return ($.trim($("#"+obj).val()) == '') ? true : false;
}

// 返回主页
function backHome() {
  $("body").mLoading();
  window.location = "/oa/contract/init";
}
// 拼接提示信息
function spliceInfo(serId, field, end) {
  return serId + "、【" + field + "】" + ((end === undefined) ? '不能为空' : end) + "！<br>"
}

// 拼接提示信息pc
function spliceInfoPc(serId, field, end) {
  return serId + "、【" + field + "】" + ((end === undefined) ? '不能为空' : end) + "！\n"
}

// 去除字段中的空格
function myTrim(obj) {
  $("#"+obj).val($.trim($("#"+obj).val()));
}

// 格式化日期yyyy-MM-dd
function formatDate(date) {
  var date = new Date(date);
  return date.getFullYear() + "-" + getL2(date.getMonth() + 1)  + "-" + getL2(date.getDate());
}
// 20221103
function formatDateUnPatten(date) {
  var date = new Date(date);
  return date.getFullYear() +''+ getL2(date.getMonth() + 1) +''+ getL2(date.getDate());
}

// 格式化日期yyyy-MM-dd HH:mm:ss
function formatTime(date) {
  var date = new Date(date);
  return formatDate(date) + ' ' + getL2(date.getHours()) +':'+ getL2(date.getMinutes()) +':'+ getL2(date.getSeconds());
}

// 新增、修改ajax
function cuAjax(url, list) {
  var cuResult = false;
  // var list = {"customerId" : customerId};
  $.ajax({
    type: 'POST',
    url: url,
    contentType:'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
    traditional:true, //传统的方式来序列化数据
    data: JSON.stringify(list),
    success: function(br) {
      if (br.status) {
        cuResult = true;
        // console.log("成功判断："+cuResult);
        return cuResult;
      }
      else {
        cuResult = false;
        // console.log("判断结果false：" + cuResult);
        return cuResult;
      }
    }
  });

  // console.log('你看这是啥：'+cuResult);
}

// 保留两位小数
function formatNum2(num) {
  return parseFloat(Number(num).toFixed(2));
}

// null 为零
function formatFloat(num) {
  return (num == null) ? 0 : num;
}

// 格式化金额
function formatMoney(num) {

  // var x = Number(num).toFixed(2);
  // var xArray = x.split(".");
  // num = xArray[0];
  // var result = [ ], counter = 0;
  // num = (num || 0).toString().split('');
  // for (var i = num.length - 1; i >= 0; i--) {
  //   counter++;
  //   result.unshift(num[i]);
  //   if (!(counter % 3) && i != 0) { result.unshift(','); }
  // }
  // var a = result.join('');

  return '￥'+formatNumber(num);
}

// 格式化金额
function formatNumber(num) {

  var x = Number(num).toFixed(2);
  var xArray = x.split(".");
  num = xArray[0];
  var result = [ ], counter = 0;
  num = (num || 0).toString().split('');
  for (var i = num.length - 1; i >= 0; i--) {
    counter++;
    result.unshift(num[i]);
    if (!(counter % 3) && i != 0) { result.unshift(','); }
  }
  var a = result.join('');

  return a + '.' + xArray[1];
}

// 格式化日期
function formatDateTime(date) {
  var time = new Date(date);
  var y = time.getFullYear(); //getFullYear方法以四位数字返回年份
  var M = Number(time.getMonth()) + 1; // getMonth方法从 Date 对象返回月份 (0 ~ 11)，返回结果需要手动加一
  var d = time.getDate(); // getDate方法从 Date 对象返回一个月中的某一天 (1 ~ 31)
  var h = time.getHours(); // getHours方法返回 Date 对象的小时 (0 ~ 23)
  var m = time.getMinutes(); // getMinutes方法返回 Date 对象的分钟 (0 ~ 59)
  var s = time.getSeconds(); // getSeconds方法返回 Date 对象的秒数 (0 ~ 59)
  return  y + '-' + getL2(M) + '-' + getL2(d) + ' ' + getL2(h) + ':' + getL2(m) + ':' + getL2(s);
}

// 返回两位数
function getL2(str) {//console.log(str + '-' + (str+'').length);
  return ((str+'').length == 1) ? '0'+ str : str;
}
/* jQuery 读写cookie
		$.cookie("name"); //根据cookie名字取到cookie值
		$.cookie("name", "value");//设置cookie 名字，值

		$.cookie("name", value, { expires: 7 }); //设置cookie 名字，值，生命周期等属性
		$.cookie("name", null); //根据cookie名移除cookie
 */
jQuery.cookie = function(name, value, options) {
  if (typeof value != 'undefined') {
    options = options || {};
    if (value === null) {
      value = '';
      options = $.extend({}, options);
      options.expires = -1;
    }
    var expires = '';
    if (options.expires && (typeof options.expires == 'number' || options.expires.toUTCString)) {
      var date;
      if (typeof options.expires == 'number') {
        date = new Date();
        date.setTime(date.getTime() + (options.expires * 24 * 60 * 60 * 1000));
      } else {
        date = options.expires;
      }
      expires = '; expires=' + date.toUTCString();
    }
    var path = options.path ? '; path=' + (options.path) : '';
    var domain = options.domain ? '; domain=' + (options.domain) : '';
    var secure = options.secure ? '; secure' : '';
    document.cookie = [name, '=', encodeURIComponent(value), expires, path, domain, secure].join('');
  } else {
    var cookieValue = null;
    if (document.cookie && document.cookie != '') {
      var cookies = document.cookie.split(';');
      for (var i = 0; i < cookies.length; i++) {
        var cookie = jQuery.trim(cookies[i]);
        if (cookie.substring(0, name.length + 1) == (name + '=')) {
          cookieValue = decodeURIComponent(cookie.substring(name.length + 1));
          break;
        }
      }
    }
    return cookieValue;
  }
};

// 序列化表单对象
$.fn.serializeObject = function() {
  var o = {};
  var a = this.serializeArray();
  $.each(a, function () {
    if (o[this.name]) {
      if (!o[this.name].push) {
        o[this.name] = [o[this.name]];
      }
      o[this.name].push(this.value || '');
    }
    else {
      o[this.name] = this.value || '';
    }
  });
  return o;
};

// 跳转到电脑端主页
function goPcHome() {
  window.location = '/oa/backHome';
}

// 若为null或空，返回空;否则返回原值
function getValue(a) {
  return (a == null || a == '' || a == ' ') ? '' : a;
}

// 判断是否为空
function oaTrim(val) {
  if (val == null) {
    return '';
  }
  if ($.trim(val) == '') {
    return ''
  }
  else {
    return $.trim(val);
  }
}
// 显示提示信息
function showMsg(msg) {
  $('#message').show();
  $('#message').html(msg);
}

function hideMsg() {
  $('#message').hide();
}

// 获取日期，如20220401
function getDateU() {
  var date = new Date();
  // var seperator1 = "-";
  var year = date.getFullYear();
  var month = date.getMonth() + 1;
  var strDate = date.getDate();
  if (month >= 1 && month <= 9) {
    month = "0" + month;
  }
  if (strDate >= 0 && strDate <= 9) {
    strDate = "0" + strDate;
  }
  // var currentdate = year + month + strDate;// + seperator1 + strDate;
  // console.log(year +''+ month +''+ strDate)
  // return year + month + strDate;
  return year +''+ month +''+ strDate;
}
// jsm
function x(sdata) {
  // 解密一次
  var f = bshenniu.decode(sdata);
  // console.log('ft jm：'+f);
  var d = getDateU();
  var c =  f.substring(f.length-1, f.length);
  c = parseInt(c);
  // console.log('次数：'+c);
  var ed = d;
  // console.log('dd：'+d+'----'+getDateU());
  for (var x = 0; x < c; x++) {
    ed = bshenniu.encode(ed);
    console.log(ed);
  }
  var len = ed.length + 2;
  // console.log("yz len"+len);
  f = f.substring(0, f.length - len);
  // console.log('dj len'+f.length);
  for (var j = 0; j < 3; j++) {
    f = bshenniu.decode(f);
  }
  // console.log('tx：'+f);
  return f;
}

// 去掉字符串前后所有空格
function oaTrim(str) {
  return (str !== undefined)? str.replace(/(^\s*)|(\s*$)/g, "") : '';
}

// 判断为空
function isEmpty(str) {
  return (oaTrim(str) == '' || str === undefined);
}

// 显示出门证的公共方法
function showCmzUtil(data) {
  var dInfo = '';
  $('#cmzPrt').show();
  // 获取出门明细
  if (data.remark != null) {
    $('#passOrd').val(data.ord);
    // 显示出门证
    $('#cmzDiv').show();
    $('#contractNoDiv').hide();
    var dw = data.remark.split(';');
    var ii;
    for (var i = 0; i < dw.length; i++) {
      var j = dw[i].split(',');
      dInfo +=
          '<tr>' +
          '<td>'+ (i+1) +'</td>' +
          '<td style="text-align: left;padding-left: 10px">'+j[0]+'</td>' +
          '<td>'+j[1]+'</td>' +
          '<td>'+j[2]+'</td>' +
          '</tr>'
    }
  }

  // 出纳签字，任何时候都需要出纳签字
  // var cnqz = '';
  // if (data.status !== '无需结算') {
  var cnqz = '<tr>' +
      '<td style="height: 50px;font-weight: bold">出纳签字</td>' +
      '<td colspan="3"></td>' +
      '</tr>';
  // }

  var newPassNo = data.passNo;
  newPassNo += (data.version >= 2) ? '（V'+data.version+'）': '';

  // 显示数据
  $('#showT').append(
      '<tr>' +
      '<td style="width: 15%;font-weight: bold">编号</td>' +
      '<td style="width: 35%;text-align: left;padding-left: 10px">'+ newPassNo +'</td>' +
      '<td style="width: 15%;font-weight: bold">开具时间</td>' +
      '<td style="width: 35%;text-align: left;padding-left: 10px">'+ formatDateTime(data.createDate)+'</td>' +
      '</tr>' +
      '<tr>' +
      '<td style="font-weight: bold">姓名</td>' +
      '<td style="text-align: left;padding-left: 10px">'+data.createUser+'</td>' +
      '<td style="font-weight: bold">部门</td>' +
      '<td style="text-align: left;padding-left: 10px">'+ data.dept+'</td>' +
      '</tr>'+
      '<tr>' +
      '<td style="font-weight: bold">车头牌号</td>' +
      '<td style="text-align: left;padding-left: 10px">'+data.headNo+'</td>' +
      '<td style="font-weight: bold">车尾牌号</td>' +
      '<td style="text-align: left;padding-left: 10px">'+ data.backNo+'</td>' +
      '</tr>'+
      '<tr>' +
      '<td style="font-weight: bold">购货单位</td>' +
      '<td style="text-align: left;padding-left: 10px">'+data.customer+'</td>' +
      '<td style="font-weight: bold">结算状态</td>' +
      '<td style="text-align: left;padding-left: 10px">'+ data.status+'<span style="float: right;margin-right: 5px">'+ ((null != data.jffs) ? data.jffs : '') + '</span>&nbsp;&nbsp;</td>' +
      '</tr>' +
      '<tr>' +
      '<td style="font-weight: bold">事由描述</td>' +
      '<td colspan="3" style="text-align: left;padding-left: 10px">'+data.reason+'</td>' +
      '</tr>' +
      '<tr>' +
      '<td style="font-weight: bold">合同号</td>' +
      '<td colspan="3" style="text-align: left;padding-left: 10px">'+data.conNo+'</td>' +
      '</tr>' +
      '<tr>' +
      '<td colspan="4" style="height: 40px;font-weight: bold">外带物品明细</td>' +
      '</tr>' +
      '<tr>' +
      '<td style="font-weight: bold">序号</td>' +
      '<td style="font-weight: bold">名称</td>' +
      '<td style="font-weight: bold">单位</td>' +
      '<td style="font-weight: bold">数量</td>' +
      '</tr>' +
      dInfo +
      '<tr>' +
      cnqz +
      '<tr>' +
      '<td style="height: 50px;font-weight: bold">客户签字</td>' +
      '<td colspan="3"></td>' +
      '</tr>'+
      '<tr>' +
      '<td style="height: 50px;font-weight: bold">门卫签字</td>' +
      '<td colspan="3"></td>' +
      '</tr>' +
      '<tr>' +
      '<td colspan="2" style="text-align: left;padding-left: 10px">打印人员：'+$('#curName').val()+'</td>' +
      '<td colspan="2" style="text-align: left;padding-left: 10px">打印时间：'+ formatDateTime(new Date())+'</td>' +
      '</tr>'
  );
}

// 保存出门证
function saveCmz() {
  var index = 0;
  var detail = '';
  $('#cmzt').find('tr').each(function () {
    if (index > 0) {
      $(this).find('td').each(function () {
        var text = $(this).children().val();
        if (text !== undefined) {
          detail += oaTrim(text)+',';
        }
      });
      detail = detail.substring(0,detail.length-1)+';';
    }
    index++;
  });

  detail = detail.substring(0,detail.length-1);

  // var status = $('#tprice').val() > 0 ? '结算完成' : '无需结算';
  var status = '';
  if ($('#tprice').val() == -1) {status = '调库待结算'}
  else if ($('#tprice').val() == 0) {status = '无需结算'}
  else if ($('#tprice').val() == 1) {status = '没有结算'}
  else if ($('#tprice').val() == 2) {status = '结算完成'}

  var cmData = {
    "conNo": $.trim($('#contractNo').val()),
    "headNo": $.trim($('#ctph').val()),
    "backNo": $.trim($('#cwph').val()),
    "customer": $.trim($('#lkdw').val()),
    "reason": $.trim($('#syms').val()),
    "jffs": $.trim($('[name="jffs"]:checked').val()),
    "status": status,
    "remark": detail
  };

  // alert(JSON.stringify(cmData))
  // return;
  // alert(cmData.status);
  if (isEmpty(cmData.headNo) || isEmpty(cmData.backNo) || isEmpty(cmData.customer) || isEmpty(cmData.reason) || isEmpty(cmData.remark.replaceAll(',', '').replaceAll(';', ''))) {
    alert('【出门证】所有项目不得为空！');
    return }

  // 客服走cont
  var url = ($('#iskf').val() === '1') ? '/oa/contract/createPass':'/oa/createPass';
  $.ajax({
    type : 'post',
    url : url,
    contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
    data : JSON.stringify(cmData),
    dataType : "json",
    success : function (data) {
      // alert("新增出门证数据："+JSON.stringify(data));
      $('#showPass').show();
      $('#addPass').hide();
      // 显示出门证
      // console.log("出门证数据明细："+JSON.stringify(data));
      // console.log("data.msg:"+data.msg);
      if (data.msg !== undefined) {

        // $('#message').html(data.msg);
        // $('#message').show();
        $('#contractNoDiv').hide();
        // alert(data.msg);
      } else {
        showCmzUtil(data)
      }
    },
    error : function (data) {
      console.log(data)
    }
  });
}

// 新增出门证明细
function addCmz() {
  var rIndex = parseInt($('#rowIndex').val());
  var trinf = '<tr><td align="center">'+(rIndex)+'</td>'+
      '<td><input type="text" name="cname" style="width: 100%;height:28px;border: none" required></td>' +
      '<td><input type="text" name="cdw" class="easyui-textbox" style="width: 100%;height:28px;text-align:center;border: none" required></td>' +
      '<td><input type="text" name="csl" class="easyui-textbox" style="width: 100%;height:28px;text-align:center;border: none" required></td>' +
      '</tr>';
  $('#cmzt').append(trinf);
  $('#rowIndex').val((++rIndex));
}

// 打印出门证
function printPass() {
  $.ajax({
    type : 'post',
    url : '/oa/updateCmzPrt',
    contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
    data : JSON.stringify({"passOrd": $('#passOrd').val()}),
    dataType : "json",
    success : function (data) {
      console.log(data);
    }
  });

  $('#showPass').printArea();
}

/**
 * 含等号和分号的字符串转map
 * @param dataA
 * @returns {boolean}
 */
function strToMap(dataA) {
  return Object.fromEntries(
      dataA
          .substring(1, dataA.length - 1)
          .split('; ')
          .map(pair => pair.split('='))
      .map(([key, value]) => [key, isNaN(value) ? value : +value])
)
}

/**
 * 下载文件util
 * @param url
 */
function downloadFile(url) {
  $.ajax({
    url:url,
    type:"post",
    xhrFields: {
      responseType: "arraybuffer"
    },
    data: JSON.stringify($('#costForm').parseForm()),
    contentType: "application/json;charset=utf-8",
    success:function(data, status, xhr){
      // console.log(data.length); //ArrayBuffer
      // alert(data.byteLength == 0)
      if (data.byteLength == 0) {
        alert("数据不存在！");
        return;
      }
      // console.log(data.byteLength == 0); //ArrayBuffer
      var dataA = xhr.getResponseHeader("content-disposition");
      dataA = dataA.replace(new RegExp('"','g'),'');
      // console.log(JSON.stringify(data)); //ArrayBuffer
      // console.log(new Blob([data])); // Blob
      /* 文件下载 */
      var blob = new Blob([data], {
        type: "application/vnd.ms-excel;charset=UTF-8"
      });
      // 创建下载的链接
      var downloadUrl = window.URL.createObjectURL(blob);
      var link = document.createElement('a');
      link.href = downloadUrl;
      // 下载后文件名
      var contentx = bshenniuRandom(strToMap(dataA).filename, 3).replace(new RegExp('"','g'),''); // .replace(new RegExp('_','g'),'');
      // console.log("文件名1："+contentx);
      if (contentx.length > 1 && ('x' != contentx.substr(contentx.length-1, contentx.length))) {
        contentx = contentx.substr(0, contentx.length-1);
      }
      // contentx = bshenniu._utf8_decode(contentx);
      // console.log("文件名2："+contentx);
      link.download = contentx;
      document.body.appendChild(link);
      // 点击下载
      link.click();
      // 下载完成移除元素
      document.body.removeChild(link);
      // 释放掉blob对象
      window.URL.revokeObjectURL(downloadUrl);
    }
  })
}
// 解密第一步
function beforeBs(d) {
  return bshenniu.decode(d);
}

function getSt(s) {
  // console.log(formatDateUnPatten(new Date()));
  d = formatDateUnPatten(new Date());
  n = parseInt(s.substr(s.length-1, s.length));
  // console.log("次数"+n)
  for (var i = 0; i < n; i++) {
    d = bshenniu.encode(d)
  }
  return d;
}

/**
 *循环解3
 * s - 解1字符
 * s2 - 盐值加密
 */

function getBsJson(s, s2) {
  s = s.split(s2)[0];
  for (var i = 0; i < 3; i++){
    s = bshenniu.decode(s)
  }
  return s;
}

/**
 * 加密（一位+一次加密）
 * @param str
 * @returns {*}
 */
function bsSalt(str) {
  var _keyStr =  "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz123456789RSTUVWXYZabcdefghijMNOPQRSTUVWXYZ6789xz";
  var h = _keyStr.charAt(parseInt(Math.random()*100));
  return bshenniu.encode(h+bshenniu.encode(str));
}

function isJSON(str) {
  if (typeof str == 'string') {
    try {
      var obj = JSON.parse(str);
      if (typeof obj == 'object' && obj) {
        return true;
      }else{
        return false;
      }
    } catch(e) {
      console.log('error：'+str+'!!!'+e);
      return false;
    }
  }
  console.log('It is not a string!')
}