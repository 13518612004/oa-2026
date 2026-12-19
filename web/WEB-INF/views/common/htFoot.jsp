<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<html>
<body>
  <div data-role="content" style="margin-top:10px;text-align:center;background-color: #B8E7BB;text-shadow:none;font-size:18px;padding:8px">价格及选配</div>

  <label style="margin-top:.8em;width:100%;"><span class="red">*</span>标准单价(元)：</label>
  <input type="number" style="text-align:center;" id="price" name="price" placeholder="请输入单价" onkeyup="zzs(this)" onafterpaste="zzs(this)">

  <label style="margin-top:.8em;width:100%;">加配价(元)：</label>
  <input style="text-align:center;" type="number" id="jpj" name="jpj" placeholder="填写下面[其它选装项]的加配价后自动计算" readonly>

  <%--<label style="margin-top:.8em;width:100%;border: green solid 1px">活式运输：</label>--%>
  <%--<select name="switch" id="switch3" data-role="slider">--%>
			<%--<option value="on">Off</option>--%>
			<%--<option value="off">On</option>--%>
		<%--</select>--%>

  <!-- 有价格查看权 -->
    <%--<div data-role="content" >--%>
  <%--<c:if test="${hasYhjRole}">--%>
      <label style="margin-top:.8em;width:100%;">优惠价(元)：</label>
      <%--<div class="ui-input-text ui-body-inherit ui-corner-all ui-shadow-inset">--%>
      <input style="text-align:center;" type="number" id="yhj" name="yhj" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写">
  <%--</c:if>--%>
    <%--</div>--%>

  <label style="margin-top:.8em;width:100%;">运费(元)：</label>
  <input style="text-align:center;" type="number" id="yf" name="yf" onkeyup="zzs(this)" onafterpaste="zzs(this)" placeholder="仅限第一次提交合同填写">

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
          '<div class="ui-block-a" style="width: 80%;padding-left:0">' +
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
    });
  </script>
  <div data-role="content" id="qtxz" style="width:100%;">
    <div class="ui-grid-a">
      <div class="ui-block-a" style="width: 80%">
        <textarea rows="1" cols="50" id="bz1" name="bzList">1、</textarea>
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

  <a href="#" id="commit" style="margin-top: 20px" data-role="button" data-ajax="false">提交合同</a>
  <div style="height:20px;"></div>
</body>
</html>
