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
  <link rel="stylesheet" href="<c:url value='/css/eui/easyui.css'/>" type="text/css">
  <link rel="stylesheet" href="<c:url value='/css/eui/icon.css'/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.11.1.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.core.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.excheck.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.ztree.exedit.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.easyui.min.js'/>"></script>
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

    #sortName:HOVER {
      cursor: pointer;
    }

    input[type=text], input[type=number], input[type=button], select {
      border:none;
      border:1px solid #95B8E7;
      height: 25px;
      border-radius: 5px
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
          if (!treeNode.isParent) {
              $("#sortName").val(treeNode.name);
              $("#sort1").val(treeNode.id);
              $(".content_wrap").hide(500);
              console.log(treeNode);
              console.log(treeNode.checked);
              // treeNode.checked = (treeNode.checked) ? false : true;
              flagTree = true;
          }


      }
      $(function () {

          if ("${message}" != "") {
              $.messager.show({
                  title:'提示信息',
                  msg:'${message}',
                  timeout:5000,
                  showType:'slide'
              });
          }


          $("#title").focus();

          // 打开、关闭产品分类选项
          $("#sortName").click(function () {

              if (flagTree) {
                  $(".content_wrap").show(400);
                  // $("#treeDemo").show(400);
                  flagTree = false;
              }
              else {
                  $(".content_wrap").hide(400);
                  // $("#treeDemo").hide(400);
                  flagTree = true;
              }
          });

          // 加载树
          var treeObj = $.fn.zTree.init($("#treeDemo"), setting, zNodes);
          // 打开、关闭下拉菜单选项
          var flagTree = true;

          // 新增验证
          $("#commit").click(function () {

              var treeObj = $.fn.zTree.getZTreeObj("treeDemo");
              var node = treeObj.getNodes(); // 获取所有父节点
              var nodes = treeObj.transformToArray(node); // 获取树
              console.log(nodes);
              console.log('checked：'+nodes[0].checked);
              console.log('父类1isParent：'+nodes[0].isParent);
              console.log('父类1id：'+nodes[0].id);
              console.log('父类1name：'+nodes[0].name);

              console.log('子类1checked：'+nodes[1].checked);
              console.log('子类1isParent：'+nodes[1].isParent);
              console.log('子类1id：'+nodes[1].id);
              console.log('子类1name：'+nodes[1].name);


              // console.log('m_nodes[0]');
              // console.log(nodes[0]);
              // console.log('m_nodes');
              // console.log(nodes);
              // var treeNode = nodes[0];
              // var treeNodeP = treeNode.parentTId ? treeNode.getParentNode():null;
              // for(var i=0;i<treeNode.children.length;i++) {
              //     var childNode = treeNode.children[i];
              //     alert('childNode.name: '+childNode.name);
              // }

              // if ($("#unit").val() == null) {
              //     alert("物料【单位】不能为空！");
              //     return;
              // }
              // // 验证产品名称不为空、产品分类不为空
              // if (textEmpty("title") && textEmpty("sortName")) {
              //
              //     $.ajax({
              //         type: "post",
              //         url: "checkProduct",
              //         data: JSON.stringify({title: $("#title").val(), type1: $("#type1").val()}),
              //         contentType: "application/json;charset=utf-8",
              //         datatype: "json",
              //         success: function (data) {
              //             if (data) {
              //
              //                 alert("【" + $("#title").val() + "】已存在！");
              //             }
              //             else {
              //
              //                 commit("create", "create");
              //             }
              //         },
              //         fail: function () {
              //
              //             alert("提交信息失败！");
              //         }
              //     });
              // }
          });
      });
  </script>
</head>
<body>

<form id="create">
  <div class="main">
    <c:import url='../main/top.jsp'/>

    <div style="width:100%;text-align: center;margin: auto;">
      <p style="text-align:left;" class="grad">仓库管理 > 出库查询</p>
    </div>
    <div id="message" class="msg">${message}sdfsdf</div>
    <div style="margin-top: 15px;">
      <c:import url='../main/left.jsp'/>
      <div class="detail">
        <div> <label>物品分类11：</label>
          <ul>
            <li>
              <label>物品分类：</label>
              <input type="text" id="sortName" name="sortName" readonly="readonly">
              <input type="hidden" id="sort1" name="sort1">
            </li>
            <li></li>
          </ul>
        </div>
        <table style="width: 80%;margin:auto;">
        <tr>
          <td align="right" width="15%"><p>产品名称：</p></td>
          <td width="35%">
            <input type="text" id="title" name="title">
            <span style="color: red;vertical-align: middle;">*</span>
          </td>
          <td align="right" width="15%"><p>产品型号：</p></td>
          <td width="35%"><input type="text" id="type1" name="type1"></td>
        </tr>
        <tr>
          <td align="right"><p>产品属性：</p></td>
          <td>
            <input type="radio" id="canOutStore1" name="canOutStore" value="1" checked="checked">实体
            <input type="radio" id="canOutStore0" name="canOutStore" value="0">非实体<br>
            <span>(注：非实体产品不允许出入库)</span>
          </td>
          <td align="right"><p>产品角色：</p></td>
          <td>
            <input type="checkbox" id="role1" name="roles" value="1">自制件
            <input type="checkbox" id="role2" name="roles" value="2">委外件
            <input type="checkbox" id="role3" name="roles" value="3" checked="checked">外购件
            <span style="color: red">*</span>
          </td>
        </tr>
        <tr>
          <td align="right">
            <p>产品分类：</p>
          </td>
          <td>
            <%--<input type="text" id="sortName" name="sortName" readonly="readonly">--%>
            <%--<input type="hidden" id="sort1" name="sort1">--%>
            <%--<span style="color: red;vertical-align: middle;">*</span>--%>
          </td>
        </tr>
        <tr style="height: 45px">
          <td align="right"><p>采购提前期：</p></td>
          <td><input type="number" id="purchaleaddays" name="purchaleaddays">天</td>
          <td align="right"><p>安全库存：</p></td>
          <td><input type="text" id="safenum" name="safenum"></td>
        </tr>
        <tr>
          <td align="right"><p>库存上限：</p></td>
          <td>
            <input type="text" id="aleat2" name="aleat2" value="1000000">
          </td>
          <td></td>
          <td></td>
        </tr>
      </table>
        <div style="margin-top: 5px;">
          <table style="width: 80%;margin:auto;">
              <td style="text-align:center;">

                <div class="easyui-panel" style="width: 100%;border: none;text-align: center;margin: 0 auto">
                  <select id="unit" name="unit" class="easyui-combobox" style="width: 100px;height: 25px;">
                    <c:forEach items="${units}" var="unit">
                      <option style="text-align: center" value='<c:out value="${unit.id}"/>'><c:out value="${unit.sort1}"/></option>
                    </c:forEach>
                  </select>
                </div>
              </td>
              <td>
                <input type="text" id="bl" name="bl" value="1" size="10" readonly="readonly" style="margin-left: 5px;text-align: center">
                <input style="margin-left: 50px" type="button" id="commit" value="提交">
              </td>
            </tr>
          </table>
        </div>
        <div style="margin-top: -163px; margin-left: 15.5%;position:absolute;">
          <div class="content_wrap" style="display: none;margin-top:-35px;">
            <div class="zTreeDemoBackground left">
              <ul id="treeDemo" class="ztree" style="border-radius: 5px;border: #95B8E7 2px solid">
              </ul>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <c:import url='../main/foot.jsp'/>
</form>
</body>
</html>