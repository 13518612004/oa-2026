<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
  <link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/eui/easyui.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/eui/icon.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/oa/postSale.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.printarea.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.easyui.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/easyui-lang-zh_CN.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/validatsion.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/imgTool.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/postSale.js?v=260227'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>
  <style type="text/css">
    .list-ul {
      width: 80%;
      /*height: 50px;*/
      list-style: none;
      margin: 0;
      padding:0;
      /*border: 1px solid green;*/
    }
    .list-ul li {
      width: 220px;
      margin: 5px 10px;
      display:inline-block;
      text-align: left;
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
  </style>
  <script>
    $(function () {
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

      // 查询
      $('#query').click(function () {

        var d = {
          "psNo":$('#psNo').val(),
          "gcysName":$('#gcysName').val(),
          "company":$('#company').val(),
          "person":$('#person').val(),
          "saleUser":$('#saleUser').val(),
          "cxysName":$('#cxysName').val(),
          "psNoHead":$('#psNoHead').val()
        };

        //动态加载标题和数据
        $.ajax({
          type:"post",
          url:"queryXL",
          contentType : 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
          data: JSON.stringify(d),
          dataType:"json",
          success:function(data){
            console.log(data);
            $("#dg").datagrid({
              columns:[[
                {field:'psNo', title:'编号', width:fixWidth(0.1), align:'left',
                  formatter: function (value, rowData, index) {
                    if (rowData.version > 1) {
                      return '<a href="JavaScript:getDetail(' + rowData.id + ', 0)">' + rowData.psNo + "(v"+ rowData.version + ')</a>';
                    }
                    else {
                      return '<a href="JavaScript:getDetail(' + rowData.id + ', 0)">' + rowData.psNo + '</a>';
                    }
                  },
                  sortbale:true,
                  sorter:function (a,b) {
                    return (a > b ? 1 : -1);
                  },
                  rowStyler: function (index, row) {
                    // return 'background-color:red;font-weight:bold';
                    if (row.status == 0) {
                      return 'background-color:pink;font-weight:bold';
                    }
                    else if (row.status == 2) {
                      return 'background-color:red;';
                    }
                  }
                },
                {field:'lastStatusName', title:'服务项目', width:fixWidth(0.08), align:'center'},
                {field:'createUser', title:'制单人', width:fixWidth(0.05), align:'center'},
                {field:'saleUser', title:'销售人员', width:fixWidth(0.05), align:'center'},
                {field:'company', title:'客户', width:fixWidth(0.15), align:'left'},
                {field:'gcysName', title:'样式', width:fixWidth(0.1), align:'center'},
                {field:'cxysName', title:'颜色', width:fixWidth(0.06), align:'center'},
                {field:'ccrq', title:'约定提车', width:fixWidth(0.08), align:'center',
                  formatter: function (value) {
                    return formatDate(value);
                  }},
                {field:'dqspr', title:'审批人', width:fixWidth(0.06), align:'center'},
                {field:'statusName', title:'状态', width:fixWidth(0.06),align:'center',
                  formatter: function (value, rowData, index) {
                    if (rowData.status == 0) {
                      return '<a href="JavaScript:getDetail(' + rowData.id + ', 2)">' + getValue(rowData.statusName) + '</a>';
                    } else {
                      if (rowData.status == 1) {
                        return '<span style="color:green">'+getValue(rowData.statusName)+'</span>'
                      }
                      else {
                        return getValue(rowData.statusName);
                      }
                    }
                  },
                  rowStyler:function () {
                    return 'background-color:pink;font-weight:bold;';
                  }
                },
                {field:'updateStatusName', title:'变更状态', width:fixWidth(0.06), align:'center',
                  formatter: function (value, rowData, index) {
                    if (rowData.updateStatus == 3) {
                      return '<a href="JavaScript:getDetail(' + rowData.id + ', 2)" style="color:blue">' + getValue(rowData.updateStatusName) + '</a>';
                    } else {
                      if (rowData.updateStatus == 1) {
                        return '<span style="color:green">'+getValue(rowData.updateStatusName)+'</span>'
                      }
                      else if (rowData.updateStatus == 2) {
                        return '<a href="JavaScript:getDetail(' + rowData.id + ', 2)" style="color:red">' + getValue(rowData.updateStatusName) + '</a>';
                      }
                    }
                  }
                },
                {field: 'pgStatus', title: '派工状态', width: fixWidth(0.06), align: 'center',
                  formatter: function (value, rowData, index) {
                    if (rowData.sfpg != 1) {
                      return '<span>无需派工</span>';
                    }
                    else {
                      if (rowData.status == 1 && rowData.pgUid == null) {
                        return '<a href="JavaScript:getDetailForPg(' + rowData.id + ', 0)" style="color:blue">未派工</a>';
                      }

                      if ((rowData.status == 1 || rowData.status == 3 || rowData.status == 4) && rowData.pgUid != null) {
                        return '<a href="JavaScript:getPgDetail(' + rowData.id + ', 0, 1)" onclick="getDetail(' + rowData.id + ', 2, 1)" style="color:green">已派工</a>';
                      }
                    }
                  }
                },
                {field: 'pgUser', title: '派工人', width: fixWidth(0.06), align: 'center'},
                {field: 'pgDate', title: '派工日期', width: fixWidth(0.08), align: 'center',
                  formatter: function (value) {
                    return (value != null) ? formatDate(value) : "";
                  }
                },
                  {field: 'checkRemark', title: '结算备注', width: fixWidth(0.06), align: 'left', formatter: function (value) {
                          return "<span title='" + value + "'>" + (value == null ? '' : value) + "</span>";
                      }}
              ]]//动态取标题
            });
            $("#dg").datagrid("loadData",data.rows);  //动态取数据
          }
        });
      });

      $("#dg").datagrid({
        rowStyler:function (index, row) {
          if (row.status == 0) {
            return 'background-color:pink;color:blue;';
          }
          else if (row.status == 2) {
            return 'background-color:red;color:white;';
          }
        }
      });

      // 打印修理明细
      $('#prt').click(function () {
        vardefaults = {
          // mode : modes.iframe,
          // standard : standards.html5,
          popHt : 500,
          popWd : 400,
          popX : 200,
          popY : 200,
          popTitle : '正在打印', //打印窗口标题
          popClose : false,
          extraCss : '',
          extraHead : '',
          retainAttr : ["id", "class", "style"]
        };
        $("#xlDetail").printArea();
      });

      // 点击出门证
      $('#cmz').click(function () {
        ge_cmz();
      });

    });
    // $(function ()) end..........
    function ge_cmz() {
      $('#cmzInfo').dialog({
        title : '出门证',
        width : 600,
        height : 700,
        closed : false,
        cache : false,
        modal : true
      });
      $('.cmz-t').textbox("setValue", "");
      $('#cmzt tbody tr').remove();
      $('#rowIndex').val(1);

      $('input:radio[name="jffs"]').each(function () {
        // alert($(this).val())
        if ($(this).val() == $('#postType').val()) {
          $(this).attr('checked', true);
        }
      });

      if ($('#xhFlag').val() == 'true') {
        var index = 0;
        $('#head3 tbody tr').each(function () {
          index++;
          var data = $(this).children();

          // 新增出门证明细
          var rIndex = parseInt($('#rowIndex').val());
          var trinf = '<tr><td align="center">'+(rIndex)+'</td>'+
              '<td><input type="text" name="cname" style="width: 100%;height:28px;border: none" required value="'+data.eq(1).html()+'" readonly></td>' +
              '<td><input type="text" name="cdw" class="easyui-textbox" style="width: 100%;height:28px;text-align:center;border: none" required value="'+data.eq(2).html()+'" readonly></td>' +
              '<td><input type="text" name="csl" class="easyui-textbox" style="width: 100%;height:28px;text-align:center;border: none" required value="'+data.eq(3).html()+'" readonly></td>' +
              '</tr>';
          $('#cmzt').append(trinf);
          $('#rowIndex').val((++rIndex));
        });

        $('#rowIndex').val(++index);
      }
      $.ajax({
        type: "post",
        url: "/oa/queryCmz",
        contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
        data: JSON.stringify({'contractNo':$('#contractNo').val()}),
        dataType: "json",
        success: function (data) {
          // 清空表格
          $('#showT tr').remove();

          // 如果为空，则新增，否则显示
          if (data.conNo == null) {
            $('#showPass').hide();
            $('#addPass').show();
          }
          else {
            $('#showPass').show();
            $('#addPass').hide();
            // 显示出门证
            showCmzUtil(data)
          }
        }
      });
    }
  </script>
</head>
<body>

<form id="mainForm">
  <div class="main">
    <c:import url='../main/top.jsp'/>

    <div style="width:100%;text-align: center;margin: auto;min-width: 1500px">
      <p style="text-align:left;" class="grad">售后服务 > 服务列表</p>
    </div>
    <div id="message" class="msg">${message}</div>
    <div style="margin-top: 15px;">
      <c:import url='../main/left.jsp'/>

      <div style="max-height: 800px;overflow:auto;margin-left:150px;width: 90%;z-index: 1000">
        <div>
          <ul class="list-ul">
            <li>编号：<input type="text" id="psNo" name="psNo" class="easyui-textbox" style="height: 28px" value="2026"></li>
            <li>汽贸：<input type="text" id="company" name="company" class="easyui-textbox" style="height: 28px"></li>
            <li>客户：<input type="text" id="person" name="person" class="easyui-textbox" style="height: 28px"></li>
            <li>
              <a href="#" id="queryWx" onmousedown="$('#psNoHead').val('W');" onclick="$('#query').click();" class="easyui-linkbutton" data-options="iconCls:'icon-search'" style="font-weight: bold">维修</a>
              <a href="#" id="queryZb" onmousedown="$('#psNoHead').val('Z');" onclick="$('#query').click();" class="easyui-linkbutton" data-options="iconCls:'icon-search'" style="font-weight: bold;margin-left: 10px">质保</a>
            </li>
          </ul>
          <ul class="list-ul">
            <li>销售：<input type="text" id="saleUser" name="saleUser" class="easyui-textbox" style="height: 28px"></li>
            <li>样式：<input type="text" id="gcysName" name="gcysName" class="easyui-textbox" style="height: 28px"></li>
            <li>颜色：<input type="text" id="cxysName" name="cxysName" class="easyui-textbox" style="height: 28px"></li>
            <li>
              <a href="#" id="queryXh" onmousedown="$('#psNoHead').val('X');" onclick="$('#query').click();" class="easyui-linkbutton" data-options="iconCls:'icon-search'" style="font-weight: bold">销货</a>
              <a href="#" id="query" onmousedown="$('#psNoHead').val('');" onclick="" class="easyui-linkbutton" data-options="iconCls:'icon-search'" style="font-weight: bold;margin-left: 10px">全部</a>
            </li>
          </ul>
        </div>
        <table id="dg" class="easyui-datagrid" title="服务列表" style="width:100%;height:700px"
               data-options="
               <%--url: 'queryXL',--%>
				<%--method: 'post',--%>
                <%--fitColumns: true,--%>
                <%--singleSelect: true,--%>
                striped: true,
                sortable:true,
                remoteSort: false,
                rownumbers: true,
                showFooter: true
                ">
          <thead>
            <tr>
              <%--<th data-options="field:'type',width:5,align:'center',editor:{type:'checkbox',options:{on:'1',off:'2'}}">Item ID</th>--%>
              <%--<th data-options="field:'psNo',width:200,align:'center'">编号</th>--%>
              <%--<th data-options="field:'company',width:250,align:'center'">客户</th>--%>
              <%--<th data-options="field:'gcysName',width:250,align:'center'">样式</th>--%>
              <%--<th data-options="field:'gcysName',width:250,align:'center'">颜色</th>--%>
              <%--<th data-options="field:'ccrq',width:250,align:'center'">约定提车</th>--%>
            </tr>
          </thead>
        </table>
      </div>
    </div>
  </div>

<%--  合同明细--%>
  <div id="dd" style="display: none">
    <div style=";top: 25px;float: right;">
      <a href="#" id="updateDegree" onclick="updateDegree()" class="easyui-linkbutton" data-options="iconCls:'icon-next'" title="进度" style="margin-top: 10px;"></a>
      <a href="#" id="spXL" onclick="spXL()" class="easyui-linkbutton" data-options="iconCls:'icon-man'" title="审批" style="margin-top: 10px;display: none"></a>
      <a href="#" id="updateXL" onclick="updateXL()" class="easyui-linkbutton" data-options="iconCls:'icon-edit'" title="修改" style="margin-top: 10px;display: none"></a>
      <a href="#" id="cmz" class="easyui-linkbutton" data-options="iconCls:'icon-cmz'" title="出门证" style="margin-top: 10px;margin-right: 5px;display: none"></a>
      <a href="#" id="prt" class="easyui-linkbutton" data-options="iconCls:'icon-print'"  title="打印" style="margin-top: 10px;margin-right: 5px;"></a>
    </div>
    <div id="xlDetail">
      <style>
        .ps-ul {
          width: 100%;
          height: 30px;
          margin: 0;
          padding: 0;
        }

        .ps-ul li {
          width: 25%;
          margin: 5px 0;
          list-style: none;
          text-align: left;
          float: left;
          /*display: inline-block; 效果同上*/
        }

        .ps-textarea {
          width: 100%;
          height: 200px;
          max-width: 1500px;
          outline: none;
          resize: none;
          border: none;
        }
      </style>
      <div id="xlTitle" style="margin: auto;font-size: 28px;text-align: center;padding-top: 20px">首达<span id="htlx"></span>合同</div>
      <div id="head1" style="width:95%;margin:auto;margin-top:20px;"></div>
      <div class="xl_div" style="width: 95%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">一、修理车型：</span></div>
      <div class="xl_div" style="width: 95%;margin: auto;text-align: left">
        <table id="head2" class="oa-table" style="width: 100%;margin:auto;">
          <thead>
          <tr>
            <td align="center" width="15%" class="vert">挂车样式</td>
            <td align="center" width="20%" class="vert">规格型号</td>
            <td align="center" width="20%" class="vert">车架号</td>
            <td colspan="2" align="center" width="30%" class="vert">颜色（车厢/大梁）</td>
            <td align="center" width="20%" class="vert">数量（台）</td>
          </tr>
          </thead>
          <tbody></tbody>
        </table>
      </div>
      <div id="xlmx_div" style="width: 95%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">二、修理配置明细：</span></div>
      <table id="head3" class="oa-table" style="width: 95%;margin:auto;">
        <thead></thead>
        <tbody></tbody>
        <tfoot></tfoot>
      </table>
      <div class="noxh" style="width: 95%;margin:auto;text-align: left;padding-top: 5px"><span style="margin-left:5px;font-weight: bold">维修的车辆：</span>我公司生产的部件可能与您的原车件有所不同，恕不另行通知。另维修按客户要求制作，查车、年审一律与我公司无关。</div>
      <input type="hidden" id="funId" name="funId" value="ddd">
      <div id="doInfo" style="width: 95%;margin:auto;margin-top: 5px"></div>
    </div>

    <%--模块id--%>
    <input type="hidden" id="modelId" value="${modelId}">
    <div data-role="content" id="galley" style="overflow:hidden;width: 95%;margin:auto;">
      <ul class="pictures" style="display: table;text-align: center;list-style-type: none"></ul>
    </div>
    <%--<c:import url="../common/showImg.jsp"/>--%>

    <%--<div class="noxh" style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;">本合同范围内车款总价值为：<span name="xstotal" class="bold">￥0.00</span>元，大写金额：<span id="dxTotal" class="bold">零元</span></span>。</div>--%>
    <%--<div class="noxh" style="width: 80%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">三、付款方式：</span>买受人在签订本订单后预付定金：<span class="bold">￥0.00</span>元，尾款：<span name="xstotal" class="bold">￥0.00</span>元。在提车前全部付清。</div>--%>
    <div style="margin-top: 15px;">
      <table id="spList" class="oa-table" style="width: 95%;margin:auto;margin-top: 10px">
        <thead>
          <tr>
            <td align="center" width="15%" class="vert">审批时间</td>
            <td align="center" width="15%" class="vert">审批版本</td>
            <td align="center" width="15%" class="vert">审批人员</td>
            <td align="center" width="15%" class="vert">审批结果</td>
            <td align="center" width="40%" class="vert">审批意见</td>
          </tr>
        </thead>
        <tbody>
          <tr>
            <td colspan="5">暂无资料！</td>
          </tr>
        </tbody>
      </table>
    </div>
    <div id="oldver" style="margin-top: 15px;text-align: center">
      <input type="button" id="queryOld" onclick="queryOldVer();" value="查看之前版本" style="display: none">
    </div>


    <div id="spDialog" style="display: none">
      <div>
        <p style="margin: 20px">
          <span class="red">*</span><label id="spjgL">审批结果：</label>
          <input type="radio" id="spjg1" name="rspjg" value="1"><label>同意</label>
          <input type="radio" id="spjg2" name="rspjg" value="2"><label class="red bold">否决</label>
        </p>
        <p style="margin: 20px">
          <span class="red">*</span><label id="spyjL">审批意见：</label>
          <textarea id="tspyj" placeholder="审批结果不少于4个字" style="resize: none;width: 200px;height: 50px;outline: none;border-radius: 3px;border-color: #95B8E7"></textarea>
        </p>
        <div style="text-align: center">
          <a style="margin-right: 20px" href="#" class="easyui-linkbutton" title="提交" data-options="iconCls:'icon-ok'" onclick="spCommit()"></a>
          <a style="margin-right: 20px" href="#" class="easyui-linkbutton" title="取消" data-options="iconCls:'icon-cancel'" onclick="spCancel()"></a>
        </div>
      </div>
    </div>

    <div id="degreeDialog" style="display: none">
      <div>
        <p style="margin: 20px">
          <span class="red">*</span><label>下级进度：</label>
          <select class="easyui-combobox" id="status" name="status"></select>
        </p>
        <p style="margin: 20px">
          <span class="red">*</span><label>完成日期：</label>
          <input type="text" id="jdrq" name="jdrq" class="easyui-datebox" style="width: 148px" editable="false" required>
        </p>
        <p style="margin: 20px;display: none" id="checkRemarkP">
          <label>结算备注：</label>
<%--          <input type="text" id="checkRemark" name="checkRemark" class="easyui-textbox" style="width: 148px">--%>
          <textarea rows="3" id="checkRemark" name="checkRemark" class="textarea"></textarea>
        </p>
        <div style="text-align: center">
          <a style="margin-right: 20px" href="#" class="easyui-linkbutton" title="提交" data-options="iconCls:'icon-ok'" onclick="updateStatus()"></a>
        </div>
      </div>
    </div>

    <div id="showInfo" style="display: none;text-align: center">
      <p id="infoText" style="margin-top: 20px;color: red"></p>
    </div>

    <%--出门证--%>
    <div id="cmzInfo" style="display: none">
      <c:import url="../common/cmzModel.jsp"/>
    </div>

  </div>

<%-- 生产派工 --%>
  <div id="pgd" style="display: none">
    <div style=";top: 25px;float: right;">
<%--      <a href="#" id="prt" class="easyui-linkbutton" data-options="iconCls:'icon-print'"  title="打印" style="margin-top: 10px;margin-right: 5px;"></a>--%>
    </div>
    <div id="pgDetail">
      <div id="gpTitle" style="margin: auto;font-size: 28px;text-align: center;padding-top: 20px">售后维修派工单</div>
      <div id="pghead1" style="width:95%;margin:auto;margin-top:20px;">
        <ul id="pgdTitle" class="list-ul">
          <li>服务编号：<span id="fwbh" class="pgInfo"></span></li>
          <li>原合同号：<span id="yhth" class="pgInfo"></span></li>
          <li>客户地址：<span id="khdz" class="pgInfo"></span></li>
        </ul>
      </div>
      <div class="xlcx" style="width: 95%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">一、修理车型：</span></div>
      <div class="xl_div" style="width: 95%;margin: auto;text-align: left">
        <table id="pghead2" class="oa-table" style="width: 100%;margin:auto;">
          <thead>
          <tr>
            <td align="center" width="15%" class="vert">挂车样式</td>
            <td align="center" width="20%" class="vert">规格型号</td>
            <td colspan="2" align="center" width="30%" class="vert">颜色（车厢/大梁）</td>
            <td align="center" width="20%" class="vert">数量（台）</td>
          </tr>
          </thead>
          <tbody></tbody>
        </table>
      </div>
      <div style="width: 95%;margin:auto;text-align: left;margin-top: 5px"><span style="margin-left:5px;font-weight: bold">二、服务性质： </span>
        <input type="checkbox" name="fwxz" value="质保">质保
        <input type="checkbox" name="fwxz" value="维修">维修
        <input type="checkbox" name="fwxz" value="销货">销货
<%--        <input type="checkbox" name="fwxz" value="变更">变更--%>
        <input type="checkbox" name="fwxz" value="商务运损">商务运损
      </div>
      <div class="bzpg" style="width: 95%;margin:auto;text-align: left;padding-top: 5px"><span style="margin-left:5px;font-weight: bold">三、班组派工：</span></div>
      <div id="" style="width: 95%;margin:auto;margin-top: 5px">
        <table id="pghead3" style="width: 95%;margin:auto;">
          <tr>
            <td><input type="checkbox" id="bzpg1" name="bzpg" value="大梁组">大梁组</td>
            <td><input type="checkbox" id="bzpg2"  name="bzpg" value="底盘组装组">底盘组装组</td>
            <td><input type="checkbox" id="bzpg3"  name="bzpg" value="厢板装配组">厢板装配组</td>
            <td><input type="checkbox" id="bzpg4"  name="bzpg" value="网式工具箱组">网式工具箱组</td>
            <td><input type="checkbox" id="bzpg5"  name="bzpg" value="下料组">下料组</td>
            <td><input type="checkbox" id="bzpg6"  name="bzpg" value="装轴组">装轴组</td>
          </tr>
          <tr>
            <td><input type="checkbox" name="bzpg" value="龙门架">龙门架</td>
            <td><input type="checkbox" name="bzpg" value="底盘焊接组">底盘焊接组</td>
            <td><input type="checkbox" name="bzpg" value="厢板制作组">厢板制作组</td>
            <td><input type="checkbox" name="bzpg" value="工具箱安装组">工具箱安装组</td>
            <td><input type="checkbox" name="bzpg" value="打砂组">打砂组</td>
            <td><input type="checkbox" name="bzpg" value="喷漆组">喷漆组</td>
          </tr>
          <tr>
            <td><input type="checkbox" name="bzpg" value="立柱组">立柱组</td>
            <td><input type="checkbox" name="bzpg" value="成品边梁组">成品边梁组</td>
            <td><input type="checkbox" name="bzpg" value="悬挂制作组">悬挂制作组</td>
            <td><input type="checkbox" name="bzpg" value="篷杆爬梯小框">篷杆爬梯小框</td>
            <td><input type="checkbox" name="bzpg" value="零工组">零工组</td>
            <td><input type="checkbox" name="bzpg" value="售后组">售后组</td>
          </tr>
        </table>
      </div>
      <div class="bzpg" style="width: 95%;margin:auto;text-align: left;padding-top: 5px"><span style="margin-left:5px;font-weight: bold">四、派工明细：</span></div>
      <table id="pgmx" style="width: 95%;margin:auto;" class="gridtable">
        <thead>
          <tr>
            <th style="text-align:center">序号</th>
            <th style="text-align:center">名称</th>
            <th style="text-align:center">规格</th>
            <th style="text-align:center">数量</th>
          </tr>
        </thead>
        <tbody></tbody>
        <tfoot></tfoot>
      </table>
      <div class="bzpg" style="width: 95%;margin:auto;text-align: right;padding-top: 5px"><input type="button" onclick="addPgMx()" value="新增明细"></div>
      <div class="bzpg" style="width: 95%;margin:auto;text-align: center;padding-top: 5px"><input type="button" onclick="commitPgd()" value="提交派工"></div>
    </div>
<%--    <div class="bzpg" style="width: 95%;margin:auto;text-align: center;padding-top: 5px"><input type="button" onclick='$("#pgDetail").printArea();' value="打印"></div>--%>

<%--    派工单查看--%>
    <div id="pgDetailShow" style="display: none">
      <style type="text/css">
          .list-uls {
              width: 100%;
              /*height: 50px;*/
              list-style: none;
              margin: 0;
              padding:0;
              /*border: 1px solid green;*/
              /*text-align: left;*/
          }
          .list-uls li {
              width: 220px;
              /*margin: 5px 10px;*/
              display:inline-block;
              text-align: left;
              /*border: 1px solid red;*/
          }

          .list-uls2 {
            width: 100%;
            /*height: 50px;*/
            list-style: none;
            margin: 0;
            padding:0;
            /*border: 1px solid green;*/
            /*text-align: left;*/
          }
          .list-uls2 li {
            width: 160px;
            /*margin: 5px 10px;*/
            display:inline-block;
            text-align: left;
            /*border: 1px solid red;*/
          }
      </style>
      <div style="margin: auto;font-size: 28px;text-align: center;padding-top: 20px">售后维修派工单</div>
      <div style="width:95%;height:25px;margin:auto;margin-top:20px;">
        <ul class="list-uls" style="float:left">
          <li>服务编号：<span id="fwbhShow" class="pgInfo"></span></li>
          <li>原合同号：<span id="yhthShow" class="pgInfo"></span></li>
          <li>客户地址：<span id="khdzShow" class="pgInfo"></span></li>
        </ul>
      </div>
      <div style="width: 95%;margin:auto;text-align: left;"><span style="margin-left:5px;font-weight: bold">一、修理车型：</span></div>
      <div class="xl_div" style="width: 95%;margin: auto;text-align: left">
        <table id="pgheadShow" class="gridtable" style="width: 100%;margin:auto;">
          <thead>
          <tr>
            <td align="center" width="15%" class="vert">挂车样式</td>
            <td align="center" width="20%" class="vert">规格型号</td>
            <td colspan="2" align="center" width="30%" class="vert">颜色（车厢/大梁）</td>
            <td align="center" width="20%" class="vert">数量（台）</td>
          </tr>
          </thead>
          <tbody></tbody>
        </table>
      </div>
      <div style="width: 95%;margin:auto;text-align: left;margin-top: 5px"><span style="margin-left:5px;font-weight: bold">二、服务性质： </span>
        <span id="fwxzShow"></span>
      </div>
      <div class="bzpg" style="width: 95%;margin:auto;text-align: left;padding-top: 5px"><span style="margin-left:5px;font-weight: bold">三、班组派工：</span></div>
      <div id="bzpgShow" style="width: 95%;margin:auto;margin-top: 5px"></div>
      <div class="bzpg" style="width: 95%;margin:auto;text-align: left;padding-top: 5px"><span style="margin-left:5px;font-weight: bold">四、派工明细：</span></div>
      <table id="pgmxShow" style="width: 95%;margin:auto;" class="gridtable">
        <thead>
        <tr>
          <th style="text-align:center">序号</th>
          <th style="text-align:center">名称</th>
          <th style="text-align:center">规格</th>
          <th style="text-align:center">数量</th>
        </tr>
        </thead>
        <tbody></tbody>
        <tfoot></tfoot>
      </table>
      <div style="width: 95%;margin-left: 25px;">
<%--        <div style="width: 300px;height: 25px;display: inline">派工人：张三</div>--%>
<%--        <div style="width: 29%;height: 25px;display: inline">派工人：张三</div>--%>
<%--        <div style="width: 29%;height: 25px;display: inline">派工人：张三</div>--%>
      <ul class="list-uls" style="float:left;">
        <li><span style="margin-left: 10px">派工人：<span id="pgr"></span></span></li>
        <li></li>
        <li>打印时间：<span id="sysDate"></span></li>
      </ul>
      <ul class="list-uls2" style="float:left;margin-top: 10px">
        <li><span style="margin-left: 10px">申请人：<span id="pgr"></span></span></li>
        <li>审批人：</li>
        <li>金额：￥</li>
        <li>批准人：</li>
      </ul>
      </div>

      <div class="bzpg" style="width: 95%;margin:auto;text-align: center;padding-top: 5px">
        <input type="button" id="addBg" onclick="$('#bgdiv').show();$(this).hide();$('#bgDetail').focus()" value="变更">
        <input type="button" id="prtPgd" onclick="$(this).hide();$('#addBg').hide();$('#pgDetailShow').printArea();$(this).show();$('#addBg').show()" value="打印">
      </div>
      <div id="bgdiv" style="width: 95%;height:auto;margin:auto;text-align: center;margin-top: 5px;display: none">
        <textarea id="bgDetail" placeholder="填写变更内容" style="width:100%;height:120px;font-size: 14px"></textarea>
        <input type="button" style="margin-top: 5px" onclick="pgdUpdate();" value="提交变更">
      </div>
    </div>
  </div>

  <c:import url='../main/foot.jsp'/>

  <%--合同总价--%>
  <input type="hidden" id="tmoney" name="tmoney" value="0">
  <input type="hidden" id="ps" name="ps" value="0">
  <input type="hidden" id="psId" name="psId" value="0">
  <input type="hidden" id="spjg" name="spjg">
  <input type="hidden" id="spyj" name="spyj">
  <input type="hidden" id="contractNo">
  <%--当前登录者--%>
  <input type="hidden" id="curName" value="${gate.name}">
  <%--总合同价--%>
  <input type="hidden" id="tprice">
  <%--销货合同--%>
  <input type="hidden" id="xhFlag">
  <%--交货方式--%>
  <input type="hidden" id="postType">
<%--  维修类型头字母--%>
  <input type="hidden" id="psNoHead">
  <input type="hidden" id="pgdId">
  <input type="hidden" id="wxpgC" value="${role.wxpgC}">
</form>
</body>
</html>
