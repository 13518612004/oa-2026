<%@ page language="java" pageEncoding="UTF-8" %>
<html>
<script>
  $(function () {
    // 初始化日历盒
    $('.datebox').mdater();
  });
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
<body>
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

  <a style="margin-top: .5em; float: right;margin-right: .2em" href="#djPanel" data-role="button">查看客户定金</a>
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
  <a href="#popupView" data-rel="popup" data-transition="flip" class="ui-btn ui-corner-all" style="color: blue">计算出车日期</a>

  <div class="ui-grid-a datebox">
    <label style="margin-top:.8em;width:100%;"><span class="red">*</span>出车日期：</label>
    <input type="text" id="ccrqStr" name="ccrqStr" readonly>
  </div>
</body>
</html>
