<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
  <link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
  <%--<link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">--%>
  <link rel="stylesheet" href="<c:url value='/css/eui/easyui.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/eui/icon.css'/>" type="text/css">
<%----%>
  <%--<link rel="stylesheet" href="/oa/css/jquery.mobile-1.4.5.min.css"type="text/css">--%>
  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/eui/easyui.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/eui/icon.css'/>" type="text/css">

  <%--<script type="text/javascript" src="<c:url value='/js/jquery-3.3.1.min.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>--%>
  <%--<script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>--%>
  <%--<script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>--%>


  <%--<script type="text/javascript" src="<c:url value='/js/jquery.mobile-1.4.5.min.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/jquery.easyui.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/easyui-lang-zh_CN.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/validatsion.js'/>"></script>

  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.mloading.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/oa/imgTool.js'/>"></script>

  <script type="text/javascript" src="<c:url value='/js/oa/postSale.js?v=241231'/>"></script>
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
      height: 25px;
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
      // 清空出库日期
      $('#myType').combobox({
        onChange: function(value) {
          $('#lastKuout').textbox("setValue", '');
        }
      });

      var val = "${param.type}";
      var data;
      if (val == 1 || val == "") {
        // 定义option数据
        data = [
          {text:'首达回厂', value:'1'},
          {text:'首达未提', value:'2'},
          {text:'网点维修', value:'4'},
          {text:'商务理赔', value:'5'}
        ];
      }
      if (val == 2) {
        // 定义option数据
        data = [
          {text:'首达回厂', value:'1'},
          {text:'首达未提', value:'2'},
          {text:'外来维修', value:'3'},
          {text:'提车加配', value:'8'}

        ];
      }
      else if (val == 3) {
        // 销货显示提货方式
        $('#thfs').panel('open'); // radiobutton('resize');
        $('.noxh').remove();
        $('#isxh').html('销货明细：');
        data = [
          {text:'老客户', value:'6', 'selected':true},
          {text:'新客户', value:'7'}
        ];
      }
      // 动态添加选项
      $('#lastStatus').combobox('loadData', data);

      // 服务类型
      $('#type').combobox({
        onChange: function (val) {
          window.location = '/oa/postSale/initPostSale?type='+val;
          // var data;
          // if (val == 1) {
          //   // 定义option数据
          //   data = [
          //     {text:'首达回厂', value:'1'},
          //     {text:'首达未提', value:'2'},
          //     {text:'网点维修', value:'4'},
          //     {text:'商务理赔', value:'5'}
          //   ];
          // }
          // if (val == 2) {
          //   // 定义option数据
          //   data = [
          //     {text:'首达回厂', value:'1'},
          //     {text:'外来维修', value:'3'}
          //   ];
          // }
          // else
            if (val == 3) {
            // 销货显示提货方式
            $('#thfs').panel('open'); // radiobutton('resize');
            $('.noxh').remove();
            $('#isxh').html('销货明细：');
            // data = [
            //   {text:'首达客户', value:'6'},
            //   {text:'外部客户', value:'7'}
            // ];
          }
          // 动态添加选项
          // $('#lastStatus').combobox('loadData', data);
        }

      });

      $.ajax({
        type: 'post',
        url:"queryOptionsForWX",
        contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        // data: JSON.stringify(d),
        dataType:"json",
        success:function(json){console.log(json);

          if(json != '') {

            $('#gcys').combobox({
              data : json.o1,
              valueField:'id',
              textField:'pname'
            });
            $('#cxys').combobox({
              required : true,
              data : json.o2,
              valueField : 'id',
              textField : 'pname'
            });
            $('#dlys').combobox({
              required : true,
              editable : false,
              data : json.o3,
              valueField : 'id',
              textField : 'pname'
            });
            $('#saleUid').combobox({
              data : json.gate,
              valueField : 'ord',
              textField : 'name'
            });
          }
        }
      });


      $('#commit').click(function () {
        // 判断明细不为空
        if ($('#detailTb tbody tr').length == 0) {
          $.messager.alert('提示信息', '明细表不能为空！', 'warning');
          return;
        }

        $('.tdInput').each(function () {
          var val = $(this).val();
          $(this).val((val == '') ? ' ' : val);
        });

        if ($('form').form('validate')) {//所有字段有效返回true
          commit2("create", "createPostSale");
        }
      });

      $('#detailTb tr td').on('change', '.tdInput', function () {
        alert($(this).val());
      });

      var trIndex = 0;
      $("#addTr").click(function () {

        var myTr = '<tr>'
          + '<td class="myTd" align="center"><span>' + (trIndex + 1) + '</span><img src="/oa/css/eui/images/clear.png" onclick="removeMyTr($(this))"></td>'
          + '<td class="myTd"><input name="pjname" class="easyui-textbox" class="tdInput" data-options="required:true,validType:\'length[1,50]\'" style="width: 100%;"></td>'
          + '<td class="myTd"><input name="pjtype" class="tdInput" style="width: 100%;"></td>'
          + '<td class="myTd"><input name="count" class="tdInput" onchange="pjCountChange($(this))" style="width: 100%;text-align: right"></td>'
          + '<td class="myTd"><input name="price" class="tdInput" onchange="pjPriceChange($(this))" style="width: 100%;text-align: right"></td>'
          + '<td class="myTd"><input name="pjTotal" class="tdInput" style="width: 100%;text-align: right" readonly value="0.00"></td>'
          + '<td class="myTd" align="center"><select id="isXz'+ trIndex +'" name="isXz" class="easyui-combobox" style="width:80px" data-options="editable:false"><option value="2">否</option><option value="1">是</option></select></td>'
          + '</tr>';

        // $('#detailTb tbody').append(myTr);
        $(myTr).appendTo($('#detailTb tbody'));//.append(myTr);
        $("#detailTb tr:odd").addClass("even");
        $.parser.parse($('#detailTb tbody').find('tr')[trIndex]);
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
    }); // end $

    function fuzhi(gcys, cxys, dlys, ggxx, vin, contractNo) {
      $("#gcys").combobox("setValue", gcys);
      $("#cxys").combobox("setValue", cxys);
      $("#dlys").combobox("setValue", dlys);
      $("#ggxx").textbox("setValue", ggxx);
      $("#contractNo").textbox("setValue", contractNo);
      $("#vin").textbox("setValue", vin);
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
            <td>服务类型：
              <select id="type" name="type" class="easyui-combobox" style="width:150px" editable="false" required>
                <option value="1" <c:if test="${param.type eq 1}">selected</c:if>>质保</option>
                <option value="2" <c:if test="${param.type eq 2}">selected</c:if>>维修</option>
                <option value="3" <c:if test="${param.type eq 3}">selected</c:if>>销货</option>
              </select>
            </td>
            <td>汽贸名称：<input type="text" name="company" class="easyui-textbox" data-options="required:true,validType:'length[2,20]'"></td>
            <td>客户姓名：<input type="text" name="person" class="easyui-textbox" data-options="required:true"></td>
            <td>联系电话：<input type="text" name="tel" class="easyui-textbox" required
                            data-options="prompt:'输入正确的电话号码',validType:'telNum'"></td>
          </tr>
          <tr>
            <td>原合同号：
              <input type="text" id="vp" name="vp" class="easyui-searchbox" data-options="searcher:qq, prompt:'合同/车架/生产号'">
              <input type="text" id="contractNo" class="easyui-textbox" name="contractNo" data-options="readonly:true, prompt:'合同号'">
              <script type="text/javascript">
                function queryKuout(conNo) {
                  $('#myType').combobox("setValue", 2);
                  $('#kuoutDate').textbox("setValue", '');
                  $.ajax({
                    type: 'post',
                    url: "queryKuout",
                    contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
                    data: JSON.stringify({"contractNo": conNo}),
                    dataType: "json",
                    success: function (data) {
                      console.log(data);
                      if (data.contractNo !== undefined) {
                        $('#lastStatus').combobox("setValue", 1);
                        $('#lastKuout').textbox("setValue", data.kuoutDate);
                      }
                      else {
                        $('#lastStatus').combobox("setValue", '');
                        $('#lastKuout').textbox("setValue", '无');
                        $.messager.alert('提示信息', '查无提车信息，请进一步核实！', 'warning');
                      }
                    }
                  });
                }

                function qq(value,name){
                  value = $.trim(value);
                  if (value === '') {
                    $.messager.alert('提示信息', '查询内容不能为空！', 'warning');
                    return;
                  }
                  var d = {'contractNo':value};

                  $('#dd').dialog({
                    title : '原合同',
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
                          if (data != '') {
                            $('#applyRad').append('<div style="border-bottom: solid 1px darkseagreen;font-weight: bold"><span style="padding-left:20px">合同号</span><span style="padding-left:40px">生产号</span><span style="padding-left:20px">车架号</span></div>');
                            for (var i = 0; i < data.length; i++){
                              // $('#applyRad').append('<p onclick="$(\'#dd\').dialog(\'close\');fuzhi('+data[i]+');">'+data[i].contract_no+'-'+data[i].prod_no+'-'+data[i].vin+'</p>');
                              var vin = ((data[i].vin === undefined || data[i].vin ==='')?'无':data[i].vin);
                              var prodNo = ((data[i].prod_no === undefined || data[i].prod_no ==='')?'无':data[i].prod_no);
                              var ggxx = ((data[i].ggxx === undefined || data[i].ggxx ==='')?'无':data[i].ggxx);
                              $('#applyRad').append('<div style="border-bottom: solid 1px grey;padding-left:10px" onclick="queryKuout(\''+data[i].contract_no+'\');$(\'#dd\').dialog(\'close\');fuzhi('+data[i].gcys+','+data[i].cxys+','+data[i].dlys+',\''+ggxx+'\',\''+vin+'\',\''+data[i].contract_no+'\');">'+data[i].contract_no+'&nbsp;&nbsp;'+prodNo+'&nbsp;&nbsp;'+vin+'</div>');
                            }
                          }
                          else {
                            $('#applyRad').append('<div style="color:red">查无资料</div>');
                          }
                        }
                      });
                    }
                  });
                }
              </script>

              <div id="dd"><div id="applyRad"></div></div>
            </td>
            <td>销售人员：
              <select id="saleUid" name="saleUid" class="easyui-combobox" editable="false" style="width:150px"></select>
            </td>
            <td>交付日期：<input type="text" name="ccrq" class="easyui-datebox" editable="false" required></td>
            <td>客户地址：<input type="text" name="address" class="easyui-textbox" style="width: 80%" required>
            </td>
          </tr>
          <tr id="tfoot">
            <%--<td>车辆状态：--%>
            <td>服务项目：
              <select id="lastStatus" name="lastStatus" class="easyui-combobox" editable="false" style="width:150px">
                <%--<option value="">请选择</option>--%>
                <option value="1">首达回厂</option>
                <option value="2">首达未提</option>
                <option value="3">外来维修</option>
                <option value="4">网点维修</option>
                <option value="5">商务理赔</option>
                <option value="6">首达客户</option>
                <option value="7">外部客户</option>
                <option value="8">提车加配</option>
              </select>
            </td>
            <td>原车出库：<input id="lastKuout" name="lastKuout" type="text" class="easyui-textbox" readonly></td>
            <td>交付方式：
              <input type="radio" name="postType" class="easyui-radiobutton" value="1" checked>自提&nbsp;
              <input type="radio" name="postType" class="easyui-radiobutton" value="2">发运
            </td>
          </tr>
        </table>

        <div class="noxh" style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">一、修理车型：</span></div>
        <table class="noxh" style="width: 80%;margin:auto;">
          <tr>
            <td align="center" width="15%" class="vert">挂车样式</td>
            <td align="center" width="20%" class="vert">规格型号</td>
            <td align="center" width="20%" class="vert">车架号</td>
            <td colspan="2" align="center" width="35%" class="vert">颜色（车厢/大梁）</td>
            <td align="center" width="15%" class="vert">数量（台）</td>
          </tr>
          <tr>
            <td align="center">
              <select name="gcys" id="gcys" class="easyui-combobox" style="width: 150px" data-options="required:true,editable:false"></select>
            </td>
            <td align="center">
              <input type="text" id="ggxx" name="ggxx" class="easyui-textbox" prompt="格式：13000*2550*600" style="width: 280px;text-align: center">
            </td>
            <td align="center">
              <input type="text" id="vin" name="vin" class="easyui-textbox" prompt="格式：LAXXXX" style="width: 280px;text-align: center">
            </td>
            <td align="center">
              <select name="cxys" id="cxys" class="easyui-combobox icon-clear" data-options="required:true,editable:false" style="width: 120px" style="text-align: center"></select>
            </td>
            <td align="center">
              <select name="dlys" id="dlys" class="easyui-combobox" style="width: 120px" data-options="required:true,editable:false" style="text-align: center"></select>
            </td>
            <td align="center">
              <input type="text" name="total" class="easyui-textbox" style="text-align: center;width: 50px" value="1" readonly>
            </td>
          </tr>
        </table>
        <div style="width: 80%;margin:auto;text-align: left;"><span id="isxh" style="margin-left:5px;font-weight: bold">二、修理配置明细：</span></div>
        <div style="margin-top: 5px;">
          <table id="detailTb" style="width: 80%;margin:auto;">
            <thead>
            <tr>
              <td width="5%" class="vert">序号</td>
              <td width="20%" class="vert">名称</td>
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
              <td align="right" style="padding: 2px;background-color: #D5EBF9"><span name="xstotal">￥0.00</span></td>
              <td style="padding: 2px;background-color: #D5EBF9"></td>
            </tr>
            </tfoot>
          </table>
        </div>
        <div class="noxh" style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;">本合同范围内车款总价值为：<span name="xstotal" class="bold">￥0.00</span>元，大写金额：<span id="dxTotal" class="bold">零元</span></span>。</div>
        <div class="noxh" style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">三、付款方式：</span>买受人在签订本订单后预付定金：<span class="bold">￥0.00</span>元，尾款：<span name="xstotal" class="bold">￥0.00</span>元。在提车前全部付清。</div>
        <div class="noxh" style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">四、维修的车辆：</span>我公司生产的部件可能与您的原车件有所不同，恕不另行通知。另维修按客户要求制作，查车、年审一律与我公司无关。</div>
        <div style="width: 80%;margin: auto;">
          <%--<c:import url="../common/uploadImg.jsp"/>--%>
          <script>
            $(function () {
              // 加载图片
              getImageIds();
            });
          </script>

          <div data-role="content" style="margin:auto;width: 100%;height:40px;display:table-cell;vertical-align:middle;line-height: 40px;">
            <input id="uploadImg" type="file" data-role="button" style="float: left">
            <input id="uploadIm" type="button" onclick="upload()" value="上传图片" style="float: left">
          </div>
          <input type="hidden" id="modelId" value="${modelId}">
          <input type="hidden" id="iamges" name="images">
          <div data-role="content" id="galley" style="overflow: hidden;width: 100%;">
            <ul class="pictures"></ul>
          </div>
        </div>
        <a href="#" id="commit" class="easyui-linkbutton" data-options="iconCls:'icon-save'" style="margin-top: 10px;font-weight: bold">提交</a>
      </div>
    </div>
  </div>

  <c:import url='../main/foot.jsp'/>

  <%--合同总价--%>
  <input type="hidden" id="tmoney" name="tmoney" value="0">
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
