<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
<%--  <link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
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
  <script type="text/javascript" src="<c:url value='/js/oa/postSale.js'/>"></script>--%>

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

    var data = ${data};

    $(function () {

      if (data.postSale.psNo.search('X') == 0) {
        $('.xl_div').remove();
        $('#xlmx_div span').html('销货明细：');
      }

      $('#ps').val(data.postSale.id);

      $.ajax({
        type: 'post',
        url:"queryOptionsForWX",
        contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        // data: JSON.stringify(d),
        dataType:"json",
        success:function(json){

          if(json != '') {

            // 挂车样式
            $('#gcys').combobox({
              data : json.o1,
              valueField:'id',
              textField:'pname'
            });
            // 车厢颜色
            $('#cxys').combobox({
              required : true,
              data : json.o2,
              valueField : 'id',
              textField : 'pname'
            });
            // 大梁颜色
            $('#dlys').combobox({
              required : true,
              editable : false,
              data : json.o3,
              valueField : 'id',
              textField : 'pname'
            });
            // 销售人员
            $('#saleUid').combobox({
              data : json.gate,
              valueField : 'ord',
              textField : 'name'
            });

            $('#gcys').combobox('setValue', data.postSale.gcys);
            $('#cxys').combobox('setValue', data.postSale.cxys);
            $('#dlys').combobox('setValue', data.postSale.dlys);
            $('#saleUid').combobox('setValue', data.postSale.saleUid);
          }
        }
      });

      $('#commit').click(function () {

        $('.tdInput').each(function () {
          var val = $(this).val();
          $(this).val((val == '') ? ' ' : val);
        })

        if ($('form').form('validate')) {//所有字段有效返回true
          commit2("create", "updateXL");
        }

      });

      $('#detailTb tr td').on('change', '.tdInput', function () {
        alert($(this).val());
      });

      // 加载修理明细
      var psList = data.psList;
      var psBz = data.psBz;
      var trIndex = 0;

      // 显示添加备注按钮
      if (psBz == '') {
        $('#addBz').show();
      }

      if (psList.length > 0) {

        for (var i = 0; i < psList.length; i++) {
          var myTr = '<tr>'
            + '<td class="myTd" align="center"><span>' + (trIndex + 1) + '</span><img src="/oa/css/eui/images/clear.png" onclick="removeMyTr($(this))"></td>'
            + '<td class="myTd"><input name="pjname" id="pjname'+trIndex+'" class="easyui-textbox" class="tdInput" data-options="required:true,validType:\'length[1,50]\'" style="width: 100%;"></td>'
            + '<td class="myTd"><input name="pjtype" class="tdInput" style="width: 100%;"></td>'
            + '<td class="myTd"><input name="count" class="tdInput" onchange="pjCountChange($(this))" style="width: 100%;text-align: right"></td>'
            + '<td class="myTd"><input name="price" class="tdInput" onchange="pjPriceChange($(this))" style="width: 100%;text-align: right"></td>'
            + '<td class="myTd"><input name="pjTotal" id="" class="tdInput" style="width: 100%;text-align: right" readonly value="0.00"></td>'
            + '<td class="myTd" align="center"><select id="isXz'+ trIndex +'" name="isXz" class="easyui-combobox" style="width:80px" data-options="editable:false"><option value="2">否</option><option value="1">是</option></select></td>'
            + '</tr>';

          $(myTr).appendTo($('#detailTb tbody'));//.append(myTr);
          $("#detailTb tr:odd").addClass("even");
          $.parser.parse($('#detailTb tbody').find('tr')[trIndex]); // 加载样式
          trIndex++;
        }

        // 加载修理配置明细
        $('#detailTb tbody').find('tr').each(function (i) {
          $(this).find('td').eq(1).children('input').textbox('setValue', psList[i].pjname);
          $(this).find('td').eq(1).children('[name=pjname]').attr('id');
          $(this).find('td').eq(2).children().val(psList[i].pjtype);
          $(this).find('td').eq(3).children().val(psList[i].count);
          $(this).find('td').eq(4).children().val(psList[i].price);
          $(this).find('td').eq(6).children('select').combobox('setValue', psList[i].isXz);

          // 计算价格
          pjPriceChange($(this).find('td').eq(4).children());
        });

        var myBz = '';
        for (var j = 0; j < psBz.length; j++) {
          myBz += psBz[j].remark;
        }

        // 加载备注信息
        var myTr = '<tr>'
          + '<td class="myTd" colspan="8"><textarea name="remark" class="my-textarea" placeholder="合同备注信息">' + myBz + '</textarea></td>'
          + '</tr>';

        $('#detailTb tfoot').append(myTr);
      }
      else {
        $.messager.alert('', '无配置明细资料!', 'warning');
      }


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
    }) // end $


  </script>
</head>
<body>

<form id="create">
  <div class="main">
    <c:import url='../main/top.jsp'/>

    <div style="width:100%;text-align: center;margin: auto;">
      <p style="text-align:left;" class="grad">售后服务 > 变更单据</p>
    </div>
    <div id="message" class="msg">${message}</div>
    <div style="margin-top: 15px;">
      <c:import url='../main/left.jsp'/>

      <div style="max-height: 800px;width: auto;overflow:auto;">
        <table id="myTitle" style="width: 80%;margin:auto;">
          <tr>
            <td>服务编号：${data.postSale.psNo}
            </td>
            <td>购货单位：<input type="text" name="company" value="${data.postSale.company}" class="easyui-textbox" data-options="required:true,validType:'length[2,20]'" readonly></td>
            <td>客户姓名：<input type="text" name="person" value="${data.postSale.person}" class="easyui-textbox" data-options="required:true" readonly></td>
            <td>联系电话：<input type="text" name="tel" class="easyui-textbox" required value="${data.postSale.tel}" readonly
                            data-options="prompt:'输入正确的电话号码',validType:'telNum'"></td>
          </tr>
          <tr>
            <td>原合同号：
              <input type="text" id="contractNo" name="contractNo" class="easyui-searchbox"  data-options="searcher:qq,prompt:'合同/车架/生产号'" readonly>
              <%--<div id="mm" style="width:150px">--%>
                <%--<div data-options="name:'item1'">合同号</div>--%>
                <%--<div data-options="name:'item2',selected:true">车架号</div>--%>
                <%--<div data-options="name:'item3'">生产号</div>--%>
              <%--</div>--%>
              <script type="text/javascript">
                function qq(value,name){
                  var d = {'contractNo':$('#contractNo').val()};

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
              <select id="saleUid" name="saleUid" class="easyui-combobox" editable="false" style="width:150px" readonly></select>
            </td>
            <td>交付日期：<input type="text" name="ccrq" class="easyui-datebox" editable="false" required value="${data.postSale.ccrq}" readonly></td>
            <td>客户地址：<input type="text" name="address" class="easyui-textbox" style="width: 80%" required value="${data.postSale.address}" readonly>
            </td>
          </tr>
        </table>

        <div class="xl_div" style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">一、修理车型：</span></div>
        <table class="xl_div"  style="width: 80%;margin:auto;">
          <tr>
            <td align="center" width="15%" class="vert">挂车样式</td>
            <td align="center" width="20%" class="vert">规格型号</td>
            <td align="center" width="20%" class="vert">车架号</td>
            <td colspan="2" align="center" width="35%" class="vert">颜色（车厢/大梁）</td>
            <td align="center" width="15%" class="vert">数量（台）</td>
          </tr>
          <tr>
            <td align="center">
              <select name="gcys" id="gcys" class="easyui-combobox" style="width: 150px" data-options="required:true,editable:false" readonly></select>
            </td>
            <td align="center">
              <input type="text" name="ggxx" class="easyui-textbox" value="${data.postSale.ggxx}" prompt="格式：13000*2550*600" style="width: 280px;text-align: center" readonly>
            </td>
            <td align="center">
              <input type="text" name="vin" class="easyui-textbox" value="${data.postSale.vin}" prompt="格式：LAXXXX" style="width: 280px;text-align: center" readonly>
            </td>
            <td align="center">
              <select name="cxys" id="cxys" class="easyui-combobox icon-clear" data-options="required:true,editable:false" style="width: 120px;text-align: center" readonly></select>
            </td>
            <td align="center">
              <select name="dlys" id="dlys" class="easyui-combobox" style="width: 120px" data-options="required:true,editable:false" style="text-align: center" readonly></select>
            </td>
            <td align="center">
              <input type="text" name="total" class="easyui-textbox" style="text-align: center;width: 50px" value="1" readonly>
            </td>
          </tr>
        </table>
        <div id="xlmx_div" style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">二、修理配置明细：</span></div>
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
                <a href="#" id="addBz" class="easyui-linkbutton" data-options="iconCls:'icon-add'" style="height: 20px;display: none">添加备注</a>
              </td>
              <td align="right" style="padding: 2px;background-color: #D5EBF9">总价合计：</td>
              <td align="right" style="padding: 2px;background-color: #D5EBF9"><span name="xstotal">￥0.00</span></td>
              <td style="padding: 2px;background-color: #D5EBF9"></td>
            </tr>
            </tfoot>
          </table>
        </div>
        <div style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;">本合同范围内车款总价值为：<span name="xstotal" class="bold">￥0.00</span>元，大写金额：<span id="dxTotal" class="bold">零元</span></span>。</div>
        <div style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">三、付款方式：</span>买受人在签订本订单后预付定金：<span class="bold">￥0.00</span>元，尾款：<span name="xstotal" class="bold">￥0.00</span>元。在提车前全部付清。</div>
        <div style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">四、维修的车辆：</span>我公司生产的部件可能与您的原车件有所不同，恕不另行通知。另维修按客户要求制作，查车、年审一律与我公司无关。</div>
        <%--<c:import url="../common/uploadImg.jsp"/>--%>
        <script>
          $(function () {
            // 加载图片
            getImageIds();
          });
        </script>

        <input type="hidden" id="funId" value="${data.postSale.id}">
        <div data-role="content" style="overflow:hidden;width: 80%;margin:auto;height:40px;">
          <div style="display:table-cell;vertical-align:middle;line-height: 40px;">
          <input id="uploadImg" type="file" data-role="button" style="float: left">
          <input id="uploadIm" type="button" onclick="upload()" value="上传图片" style="float: left">
          </div>
        </div>
        <input type="hidden" id="modelId" value="${modelId}">
        <input type="hidden" id="iamges" name="images">
        <div data-role="content" id="galley" style="overflow:hidden;width: 80%;margin:auto;">
          <ul class="pictures" style="display: table;text-align: center"></ul>
        </div>
        <a href="#" id="commit" class="easyui-linkbutton" data-options="iconCls:'icon-save'" style="margin-top: 10px;font-weight: bold">提交</a>
      </div>
    </div>
  </div>

  <c:import url='../main/foot.jsp'/>

  <%--合同总价--%>
  <input type="hidden" id="tmoney" name="tmoney" value="0">
  <%--id--%>
  <input type="hidden" id="ps" name="ps" value="0">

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
