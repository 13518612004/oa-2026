<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
  <link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/eui/easyui.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/eui/icon.css'/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-3.3.1.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.easyui.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/easyui-lang-zh_CN.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/validatsion.js'/>"></script>
  <style type="text/css">

    .even{background:#D5EBF9;}

    table {
      margin: 20px; /* 外边距50px */
      border-collapse: collapse; /* 合并为单一的边框线 */
    }

    table tr {
      height: 35px;
    }

    table tr td {
      vertical-align: middle;
      padding: 2px;
      border: 1px solid #95D2FF;
    }

    #myTitle tr td {
      border: 0px;
    }

    .myTd {
      padding: 2px;
      /*border-left: 0;*/
      /*border-right: 0;*/
      /*border-bottom: 0;*/
    }

    .tdInput:-webkit-autofill,select:-webkit-autofill {
      -webkit-box-shadow: 0 0 0px 1000px white  inset !important;
    }

    .tdInput{
      outline-color: invert ;
      outline-style: none ;
      outline-width: 0px ;
      border: none ;
      border-style: none ;
      text-shadow: none ;
      -webkit-appearance: none ;
      -webkit-user-select: text ;
      outline-color: transparent ;
      box-shadow: none;
      /*border-bottom: black 1px solid;*/
      height: 30px;
    }

    .my-textarea {
      width: 100%;
      height: 200px;
      max-width: 1500px;
      outline: none;
      resize: none;
      border: none;
    }
    /*#detailTb tbody tr:hover {*/
      /*background:#FFFFEE;*/
    /*}*/
  </style>
  <script type="text/javascript">


    $(function () {

      $('#commit').click(function () {

        alert($('#saleUser').eq(0).val())
        // var isValid1=$('#passwd').textbox("isValid");//true为验证通过
        var isValid = $('form').form('validate');//所有字段有效返回true
        alert(isValid);


      });
      $('#detailTb tr td').on('change', '.tdInput', function () {

        alert($(this).val());
      });

      var trIndex = 0;
      $("#addTr").click(function () {

        var myTr = '<tr>'
        + '<td class="myTd" align="center"><span>' + (trIndex + 1) + '</span><img src="/oa/css/eui/images/clear.png" onclick="removeMyTr($(this))"></td>'
        + '<td class="myTd"><input name="pjName" class="tdInput" style="width: 100%;"></td>'
        + '<td class="myTd"><input name="pjType" class="tdInput" style="width: 100%;"></td>'
        + '<td class="myTd"><input name="pjCount" class="tdInput" onchange="pjCountChange($(this))" style="width: 100%;text-align: right"></td>'
        + '<td class="myTd"><input name="pjPrice" class="tdInput" onchange="pjPriceChange($(this))" style="width: 100%;text-align: right"></td>'
        + '<td class="myTd"><input name="pjTotal" class="tdInput" style="width: 100%;text-align: right" readonly></td>'
        + '<td class="myTd" align="center"><select name="cjxz" class="easyui-combobox" style="width:80px" data-options="editable:false"><option value="2">否</option><option value="1">是</option></select></td>'
        + '</tr>';

        $('#detailTb tbody').append(myTr);
        $("#detailTb tr:odd").addClass("even");
        $.parser.parse($('#detailTb'));
        trIndex++;
      });



      // 新增备注
      $("#addBz").click(function () {
        $(this).hide(200);

        var myTr = '<tr>'
          + '<td class="myTd" colspan="8"><textarea name="remark" class="my-textarea" placeholder="合同备注信息"></textarea></td>'
          + '</tr>';

        $('#detailTb tfoot').append(myTr);
      });
    }) // end $

    function checkMoney(val) {
      var reg =/^((0{1}\.\d+)|([1-9]\d*\.{1}\d+)|([1-9]+\d*))$/g;
      return  reg.test(val);
    }

    // 根据单价计算
    function pjPriceChange(obj) {
      var pjPrice = obj.val();
      obj.val((checkMoney(pjPrice) ? pjPrice : 0));
      var pjCount = obj.parent().prev().children().val();
      if (pjCount > 0) {
        obj.parent().next().children().val((pjPrice*pjCount).toFixed(2));
      }
      else {
        console.log('数量格式不对！');
      }
      calcTmoney();
    }

    // 根据数量计算
    function pjCountChange(obj) {
      var pjCount = obj.val();
      obj.val((checkMoney(pjCount) ? pjCount : 0));
      var pjPrice = obj.parent().next().children().val();
      if (pjPrice > 0) {formatMoney()
        obj.parent().next().next().children().val((pjPrice*pjCount).toFixed(2));
      }
      else {
        console.log('价格格式不对！');
      }

      calcTmoney();
    }

    // 计算总价格
    function calcTmoney() {
      var tmoney = 0;
      $('#detailTb tbody tr').each(function () {
        // alert($(this).children('td').eq(5).children().val());
        var dj = Number($(this).children('td').eq(5).children().val());
        tmoney+= (Number(dj) > 0) ? dj : 0;
      });
      $('#tmoney').html(formatMoney(tmoney));
      $('#tMoney').val(tmoney);
    }

    function removeMyTr(obj) {
      obj.parent().parent().remove();
      $("#detailTb tr:odd").addClass("even");
      $.parser.parse($('#detailTb'));
    }
  </script>
</head>
<body>

<form id="create">
  <div class="main">
    <c:import url='../main/top.jsp'/>

    <div style="width:100%;text-align: center;margin: auto;">
      <p style="text-align:left;" class="grad">售后服务 > 新增单据</p>
    </div>
    <div id="message" class="msg">${message}</div>
    <div style="margin-top: 15px;">
      <c:import url='../main/left.jsp'/>

      <div style="max-height: 800px;width: auto;overflow:auto;">
        <table id="myTitle" style="width: 80%;margin:auto;">
          <tr>
            <td>售后类型：
              <select class="easyui-combobox" style="width:150px" editable="false">
                <option>售后</option>
                <option>维修</option>
              </select>
            </td>
            <td>汽贸名称：<input type="text" name="company" class="easyui-textbox" data-options="required:true"></td>
            <td>客户姓名：<input type="text" name="customer" class="easyui-textbox" data-options="required:true"></td>
            <td>联系电话：<input type="text" name="tel" class="easyui-textbox" required
                            data-options="prompt:'输入正确的电话号码',validType:'telNum'"></td>
          </tr>
          <tr>
            <td>原合同号：
              <input type="text" id="contractNo" name="contractNo" class="easyui-searchbox"  data-options="searcher:qq,prompt:'合同号/车架/生产号'">
              <div id="mm" style="width:150px">
                <div data-options="name:'item1'">合同号</div>
                <div data-options="name:'item2',selected:true">车架号</div>
                <div data-options="name:'item3'">生产号</div>
              </div>
              <script type="text/javascript">
                function qq(value,name){
                  alert(value+":"+name)
                  alert($(this).val());

                  var d = {'contractNo':$('#contractNo').val()};

                  $('#dd').dialog({
                    title : '申请辅助',
                    width : 400,
                    height : 200,
                    closed : false,
                    cache : false,
                    modal : true,
                    onOpen : function() {
                      $.ajax({
                        type: 'post',
                        url:"getContractNo",
                        contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
                        data: JSON.stringify(d),
                        dataType:"json",
                        success:function(data){
                          $("#applyRad").empty();
                          for (var i = 0; i < data.length; i++){
                            $('#applyRad').append('<p onclick="$(\'#dd\').dialog(\'close\')">'+data[i].contractNo+'-'+data[i].vin+'-'+data[i].prodNo+'</p>');
                          }

                        }
                      });

                    }

                  });
                  // $('#dd').dialog('refresh', 'new_content.php');

                  // $('#dd').dialog('close');
                }
              </script>

              <%--<div id="dd" class="easyui-dialog" title="My Dialog" style="width:400px;height:200px;"--%>
                   <%--data-options="iconCls:'icon-save',resizable:true,modal:true">--%>
                <%--Dialog Content.--%>
              <%--</div>--%>

              <div id="dd"><div id="applyRad"></div></div>
            </td>
            <td>销售人员：
              <select id="saleUser" name="saleUse" class="easyui-combobox" editable="false" style="width:150px">
                <option>请选择</option>
                <option value="1">张三</option>
                <option value="2">李四</option>
                <option value="3">王五</option>
              </select>
            </td>
            <td>提车日期：<input type="text" name="customer" class="easyui-datebox" editable="false" required></td>
            <td>客户地址：<input type="text" name="address" class="easyui-textbox" style="width: 80%" required>
            </td>
          </tr>
        </table>

        <div style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">一、维修车型：</span></div>
        <table style="width: 80%;margin:auto;">
          <tr>
            <td align="center" width="15%" class="vert">挂车样式</td>
            <td align="center" width="20%" class="vert">规格型号</td>
            <td align="center" width="20%" class="vert">车架号</td>
            <td colspan="2" align="center" width="35%" class="vert">颜色（车厢/大梁）</td>
            <td align="center" width="15%" class="vert">数量（台）</td>
          </tr>
          <tr>
            <td align="center">
              <select name="" class="easyui-combobox" editable="false" style="width: 120px">
                <option>新鹅颈仓栏</option>
                <option>新鹅颈表箱</option>
              </select>
            </td>
            <td align="center">
              <input type="text" name="ggxx" class="easyui-textbox" prompt="格式：13000*2550*600" style="width: 300px;text-align: center">
            </td>
            <td align="center">
              <input type="text" name="ggxx" class="easyui-textbox" prompt="格式：LAXXXX" style="width: 300px;text-align: center">
            </td>
            <td align="center">
              <select name="cxys" class="easyui-combobox icon-clear" editable="false" style="width: 120px" style="text-align: center">
                <option>首达红</option>
                <option>STR绿</option>
              </select>
            </td>
            <td align="center">
              <select name="dlys" class="easyui-combobox" editable="false" style="width: 120px" style="text-align: center">
                <option>首达红</option>
                <option>STR绿</option>
              </select>
            </td>
            <td align="center">
              <input type="text" name="num2" class="easyui-textbox" style="text-align: center" value="1" readonly>
            </td>
          </tr>
        </table>
        <div style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">二、维修配置明细：</span></div>
        <div style="margin-top: 5px;">
          <table id="detailTb" style="width: 80%;margin:auto;">
            <thead>
              <tr>
                <td width="5%" align="center" class="vert">序号</td>
                <td width="20%" align="center" class="vert">名称</td>
                <td width="20%" class="vert">规格</td>
                <td width="10%" class="vert">数量</td>
                <td width="15%" class="vert">单价（元）</td>
                <td width="15%" class="vert">总价（元）</td>
                <td width="15%" class="vert">车间协助</td>
              </tr>
            </thead>
            <tbody>
            </tbody>
            <tfoot>
              <tr>
                <td colspan="4" style="padding: 2px;background-color: #D5EBF9"><a href="#" id="addTr" class="easyui-linkbutton" data-options="iconCls:'icon-add'" style="height: 20px">添加行</a>
                  <a href="#" id="addBz" class="easyui-linkbutton" data-options="iconCls:'icon-add'" style="height: 20px">添加备注</a>
                </td>
                <td align="right" style="padding: 2px;background-color: #D5EBF9">总价合计：</td>
                <td align="right" style="padding: 2px;background-color: #D5EBF9"><span id="tmoney"></span></td>
                <td style="padding: 2px;background-color: #D5EBF9"></td>
              </tr>
            </tfoot>
          </table>
        </div>
        <div style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;">本合同范围内车款总价值为：<span></span>元，大写金额：<span></span></span></div>
        <div style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">三、付款方式：</span>买受人在签订本订单后预付定金：<span></span>元，尾款：<span></span>元。在提车前全部付清。</div>
        <div style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">四、维修的车辆：</span>我公司生产的部件可能与您的原车件有所不同，恕不另行通知。另维修按客户要求制作，查车、年审一律与我公司无关。</div>
        <a href="#" id="commit" class="easyui-linkbutton" data-options="iconCls:'icon-save'" style="margin-top: 10px;font-weight: bold">提交</a>
      </div>
    </div>
  </div>

  <c:import url='../main/foot.jsp'/>

  <input type="text" id="tMoney" name="tMoney" value="0">
</form>
</body>
</html>

<%--<input class="easyui-combobox" name="customerStatus" id="customerStatusList"--%>
       <%--data-options="valueField: 'value',textField: 'label',--%>
        <%--data: [{label: '未审核',  value: '1'},{label: '审核中', value: '2'}],--%>
               <%--{label:'审核成功', value: '3'}]--%>
              <%--,{label: '审核失败', value: '4'}]"/>--%>

<%--<select id="customerStatusList" class="easyui-combobox" data-options="editable:false">--%>
  <%--<option value="1">未审核</option>--%>
  <%--<option value="2">审核中</option>--%>
  <%--<option value="3">审核成功</option>--%>
  <%--<option value="4">审核失败</option>--%>
<%--</select>--%>
<%--$("#customerStatusList").combobox("setValue",1);--%>
