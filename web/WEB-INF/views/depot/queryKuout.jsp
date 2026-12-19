<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>
  <link rel="stylesheet" href="<c:url value='/css/style.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/oa_table.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/zTreeStyle/zTreeStyle.css'/>" type="text/css">
  <%--<link rel="stylesheet" href="<c:url value='/css/eui/easyui.css'/>" type="text/css">--%>
  <link rel="stylesheet" href="<c:url value='/css/eui/icon.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/skin/jedate.css'/>" type="text/css">

  <%--<script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/jquery-1.10.2.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/jedate.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/jquery.easyui.min.js'/>"></script>--%>
  <script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/bs.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/depot.js?v=240416'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/JsonExportExcel.min.js'/>"></script>
  <style type="text/css">

    table {
      margin: 20px; /* 外边距50px */
      border-collapse: collapse; /* 合并为单一的边框线 */
    }

    table tr {
      height: 35px;
    }

    table tr td {
      /* 		border: 1px solid #C0CCDD; */
      vertical-align: middle;
      padding: 10px;
      border: 1px solid #95D2FF;
    }

    .even {background:#D5EBF9;}

    #sortName:HOVER {
      cursor: pointer;
    }

    input[type=text], input[type=number], input[type=button], select {
      border:none;
      border:1px solid #95B8E7;
      height: 25px;
      border-radius: 5px
    }

    .kuout-title {
      /*border: #0b2e13 1px solid;*/
      width: 70%;
      margin: auto;
    }
    .kuout-title li {
      /*border: red 1px solid;*/
      text-align: left;
      list-style: none;
      height: 35px;

    }
  </style>
  <script type="text/javascript">
      var setting = {
          check:{
              enable: true
          },
          data: {
              simpleData: {
                  enable: true
              }
          },
          callback: {
              onClick: onClick
          }
      };

      var zNodes = ${menus};
      function onClick(event, treeId, treeNode, clickFlag) {

          // var nodes = zTree.getNodes();
          // alert(nodes.length)
          // if (!treeNode.isParent) {
          //     // $("#sortName").val(treeNode.name);
          //     // $("#sort1").val(treeNode.id);
          //     $(".content_wrap").hide(500);
          //     console.log(treeNode);
          //     console.log(treeNode.checked);
          //     // treeNode.checked = (treeNode.checked) ? false : true;
          //     flagTree = true;
          // }
      }

      $(function () {

        if ($('#flag').val() == 0) {
          // 加载领料单位
          queryLldw();
          jeDate('#dateBegin', {format:'YYYY-MM-DD'});
          jeDate('#dateEnd', {format:'YYYY-MM-DD'});
        }
          if ("${message}" != "") {
              $.messager.show({
                  title:'提示信息',
                  msg:'${message}',
                  timeout:5000,
                  showType:'slide'
              });
          }

          // 加载树
          $.fn.zTree.init($("#treeDemo"), setting, zNodes);

          // 打开、关闭产品分类选项
          $("#sortName").click(function () {
              $(".content_wrap").show(400);
          });

          $("#myClose").click(function () {
              var treeObj = $.fn.zTree.getZTreeObj("treeDemo");
              var node = treeObj.getNodes(); // 获取所有父节点
              var nodes = treeObj.transformToArray(node); // 获取树
              // console.log(nodes);
              var sname = '';
              var sid = '';
              var i = 0;
              for (i in nodes) {
                  if (nodes[i].isParent === undefined && nodes[i].checked){
                      sname += nodes[i].name + ' ';
                      sid += nodes[i].id +','
                  }
              }
              $('#sortName').val(sname);
              $('#sortStr').val(sid);
              $(".content_wrap").hide(400);
          });

          $('#myClear').click(function () {
              $('#sortName').val('');
              $('#sortStr').val('');
              $.fn.zTree.init($("#treeDemo"), setting, zNodes);
          });

        // 查询
        $('#query').click(function () {
          $('#lldwName').val($.trim($('#lldwName').val()));
          $('#pageIndex').val(1);
          // console.log($('#myForm').parseForm());
          // 若只查合同号，则验证合同号格式
          if ($('#flag').val() != 0) {
            var title = $.trim($('#title').val());
            if (isEmpty(title)) {
                alert('合同号不能为空！');
                return;
            }
            else if (title.substr(0, 1) == 'D') {
                if (title.length != 12) {
                    alert('合同号格式错误！');
                    return;
                }
            }
            else if (title.length != 11) {
                alert('合同号格式错误！');
                return;
            }
          }
          queryKuoutInfoDetail();
        });

        /*$("#kuoutDownload").click(function () {
          console.log("开始下载。。");
          var $eleForm = $("<form id='dform' method='get'></form>");
          // $eleForm.attr("<input id='queryParams' name='queryParams'>");
          // $eleForm.attr("action", 'kuoutDownload?queryParams='+JSON.stringify($('#myForm').parseForm()));
          // $('#queryParams').val(JSON.stringify($('#myForm').parseForm()));
          $eleForm.attr("action", 'kuoutDownload?queryParams=sdfs');
          console.log($eleForm.attr("action"));
          $(document.body).append($eleForm);
          //提交表单，实现下载
          $eleForm.submit();
        });*/

        $('#kuoutDownload').click(function () {
          $("body").mLoading();

          $.ajax({
            headers:{token: "kuoutDownload heaeder ..."},
            url:"kuoutDownload",//请求路径
            type: 'post',
            data : JSON.stringify($('#myForm').parseForm()),
            dataType: 'json',
            contentType : "application/json;charset=utf-8",
            success:function(rs){
              // console.log(rs);
              // console.log(rs.dataList[0]);
              var option={};
              option.fileName = rs.fileName;
              // option.fileName = 'ceshi';
              option.datas = rs.dataList;
              // option.datas = [{sheetData:[
              //     {name:'lili',age:'18'},
              //     {name:'mary',age:'20'}
              //   ],
              //   sheetHeader:['姓名','年龄']}];

              var toExcel= new ExportJsonExcel(option);
              toExcel.saveExcel();
              $("body").mLoading('hide');
            },
            error:function(data) {
              console.log("失败啦：" + data);
              console.log(data);
              $("body").mLoading('hide');
            }
          });

          /*var option={};
          option.fileName = 'excel';
          option.datas=[
            {
              //第一个sheet
              sheetData:[{"one":"一行一列",'two':'一行二列'},{one:'二行一列',two:'二行二列'}],
              sheetName:'sheet',
              sheetFilter:['two','one'],
              sheetHeader:['第一列','第二列']
            },
            {
              //第二个sheet
              sheetData:[{one:'一行一列',two:'一行二列'},{one:'二行一列',two:'二行二列'}]
            }
          ];
          var toExcel=new ExportJsonExcel(option);
          toExcel.saveExcel();*/
        });

      });
  </script>
</head>
<body>

<form id="myForm">
  <div class="main">
    <c:import url='../main/top.jsp'/>

    <div style="width:100%;text-align: center;margin: auto;">
      <c:if test="${role.ckcb eq 0}">
        <p style="text-align:left;" class="grad">财务管理 > 出库成本</p>
      </c:if>
      <c:if test="${role.ckcb ne 0}">
        <p style="text-align:left;" class="grad">客服管理 > 下盘件查询</p>
      </c:if>
    </div>
    <div id="message" class="msg">${message}</div>
    <div style="margin-top: 15px;">
      <c:import url='../main/left.jsp'/>
      <div class="detail">

        <%--树--%>
        <div style="margin-top: -10px; margin-left: 40%;position:absolute;">
          <div class="content_wrap" style="display: none;">
            <div class="zTreeDemoBackground left">
              <img id="myClose" style="height: 20px;margin-top: 50px;float:right;margin-right:30px;z-index: 100;cursor: pointer" title="关闭" src="<c:url value='/img/yes.png'/>">
              <ul id="treeDemo" class="ztree" >
              </ul>
            </div>
          </div>
        </div>

        <div>
          <ul class="kuout-title">
            <%--有查看出库成本权限的有以下功能--%>
            <c:if test="${role.ckcb eq 0}">
              <li><label>产品分类：</label>
                <input type="text" id="sortName" readonly placeholder="   点击此处打开分类选项" style="width: 80%">
                <img id="myClear" style="height: 20px;cursor: pointer;" title="关闭" src="<c:url value='/img/close1.png'/>">
                <br>
                <input type="hidden" id="sortStr" name="sortStr"></li>
              <li>领料单位：
                <select id="lldw" name="lldw">
                  <option value="">请选择</option>
                </select>&nbsp;
                <input type="text" id="lldwName" name="lldwName" style="width: 123px">
              </li>
              <li>出库日期：
                <input type="text" id="dateBegin" name="dateBegin" readonly placeholder=" 起始日期" style="width: 123px">-
                <input type="text" id="dateEnd" name="dateEnd" readonly placeholder=" 结束日期" style="width: 123px">
              </li>
              <li>
                <select id="typeFlag" name="typeFlag">
                  <option value="1">出库主题</option>
                  <option value="2">物料名称</option>
                  <option value="3">物料类型</option>
                  <option value="4">物料编号</option>
                </select>&nbsp;
                <input type="text" id="title" name="title" placeholder=" 关键字" style="width: 240px">
                <input type="button" id="query" value="查询" style="margin-left: 30px">
                <input type="button" id="kuoutDownload" value="下载" style="margin-left: 30px">
              </li>
            </c:if>
            <c:if test="${role.ckcb ne 0}">
              <li>
                <%--<select id="typeFlag" name="typeFlag">
                  <option value="1">出库主题</option>
                  <option value="2">物料名称</option>
                  <option value="3">物料类型</option>
                  <option value="4">物料编号</option>
                </select>&nbsp;--%>
                <label>合同号：</label>
                <input type="hidden" id="typeFlag" name="typeFlag" value="1">
                <input type="text" id="title" name="title" placeholder="合同号（单车以“D”开头）" style="width: 160px">
                <input type="button" id="query" value="查询" style="margin-left: 30px">
                <%--<input type="button" id="kuoutDownload" value="下载" style="margin-left: 30px">--%>
              </li>
            </c:if>
          </ul>
        </div>

        <%--出库明细--%>
        <table id="ckDetail" style="width: 80%;margin:auto;">
          <thead>
            <tr>
              <td class="vert">序号</td>
              <td class="vert">出库日期</td>
              <td class="vert">名称</td>
              <td class="vert">型号</td>
              <td class="vert">单位</td>
              <td class="vert">数量</td>
              <c:if test="${role.ckcb eq 0}">
                <td class="vert">单价</td>
                <td class="vert">总价</td>
              </c:if>
              <td class="vert">批号</td>
              <td class="vert">仓库</td>
              <td class="vert">领料单位</td>
            </tr>
          </thead>
          <tbody></tbody>
        </table>
        <div id="pageDiv" style="width: 80%;margin:auto;display:none">
          <c:import url="../common/pageModel.jsp"/>
        </div>
      </div>
    </div>
  </div>
  <c:import url='../main/foot.jsp'/>

  <%--出库成本标识--%>
  <input type="hidden" id="flag" value="${role.ckcb}">
</form>
</body>
</html>