<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <title>首达汽车企业管理</title>

  <link rel="stylesheet" href="<c:url value='/css/jquery.mobile-1.4.5.min.css'/>"type="text/css">

  <link rel="stylesheet" href="<c:url value="/css/viewer.css"/>" type="text/css">
  <link rel="stylesheet" href="<c:url value="/css/m_style.css"/>" type="text/css">

  <script type="text/javascript" src="<c:url value='/js/jquery-1.4.4.min.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <%--<script type="text/javascript" src="<c:url value='/js/jquery.printarea.js'/>"></script>--%>

  <script type="text/javascript" src="<c:url value='/js/json2.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util_m.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/util.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/viewer.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/ckeditor/ckeditor.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/jquery.printarea.js'/>"></script>
  <script type="text/javascript" src="<c:url value='/js/oa/jsonParseForm.js'/>"></script>

  <style>
    tr :hover {
      background-color: red;
    }
  </style>

  <script type="text/javascript">
    $(function () {
      // 最大长度40
      $('input').attr('maxlength', 40);
      $('input[type=text]').css('width', '350px');
      $('input[type=text]').css('cursor', 'pointer');
      if ("${zppgd.status}" == 4) {
        $("#bgTemp").show();
        $("#bgTemp").attr("disabled", true);
      }

      // 当前登录者有查看权限且审批状态为审批通过、非新增人，只能查看
      if ("${role.zpR}" != "" && ("${zppgd.status}" == 3 || "${zppgd.status}" == 1 || "${zppgd.status}" == 4 || "${zppgd.status}" == 5 || '${gate.name}' != '${zppgd.createUser}')) {
        $('.hd').each(function() {
          $(this).parent().html($(this).val());
          $(this).css('display', 'none');
          // $('#remark').attr('disabled', 'disabled');
          $('#remark').attr('readonly', 'readonly');
        });
        $('select').each(function() {
          $(this).parent().html($(this).val());
          $(this).css('display', 'none');
        });
      }
      $('#commit').click(function () {
        // alert(JSON.stringify($('form').parseForm()));
        var parentWindow = window.opener;// 获取父级window
        if(parentWindow){
          $.ajax({
            type: 'POST',
            url: '/oa/task/createZppgd',
            contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            traditional: true, //传统的方式来序列化数据
            data: JSON.stringify($('form').parseForm()),
            success: function (result) {
              if (result.status) {
                parentWindow.document.getElementById("query").click(); //= "xxxx";// 给父级画面的元素赋值
                window.open("", parentWindow.name).focus();// 返回父级画面
                window.close(); // 关闭当前画面
              }
              else {
                alert(result.msg);
              }
            }
          });
        }
      });

      $('#commitSh').click(function () {
        var msg = '';
        if ($('[name=jg]:checked').val() == undefined) {
          msg = "请选择审批结果！\n";
        }
        if (($.trim($('#spyj').val())).length < 4) {
          msg += "请填写审批意见！"
        }
        if (msg.length > 0) {
          alert(msg);
        }
        else {
          var data = {'jg': $('[name=jg]:checked').val(), 'spyj': $.trim($('#spyj').val()), 'spr': "${gate.name}"};
          // alert(JSON.stringify(data));
          $('#shLog').val(JSON.stringify(data));
          var parentWindow = window.opener;// 获取父级window
          if(parentWindow){
            $.ajax({
              type: 'POST',
              url: 'zppgdSH',
              contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
              traditional: true, //传统的方式来序列化数据
              data: JSON.stringify($('form').parseForm()),
              success: function (result) {
                if (result.status) {
                  parentWindow.document.getElementById("query").click(); //= "xxxx";// 给父级画面的元素赋值
                  window.open("", parentWindow.name).focus();// 返回父级画面
                  window.close(); // 关闭当前画面
                }
                else {
                  alert(result.msg);
                }
              }
            });
          }
        }
      });

      $('#commitUpdate').click(function () {
        var parentWindow = window.opener;// 获取父级window
        if(parentWindow){
          $.ajax({
            type: 'POST',
            url: 'updateZppgd',
            contentType: 'application/json;charset=UTF-8', //发送信息至服务器时内容编码类型
            traditional: true, //传统的方式来序列化数据
            data: JSON.stringify($('form').parseForm()),
            success: function (result) {
              if (result.status) {
                parentWindow.document.getElementById("query").click(); //= "xxxx";// 给父级画面的元素赋值
                window.open("", parentWindow.name).focus();// 返回父级画面
                window.close(); // 关闭当前画面
              }
              else {
                alert(result.msg);
              }
            }
          });
        }
      });
    });
  </script>
</head>
<body>
<form id="form">
  <div style="width: 800px;z-index: 1000;background-color: #fff;border-radius: 5px;opacity:0.98;">
  <div id="dispatch" style="width: 100%;">
    <div style="font-size: 24px;text-align: center;font-weight: bold;padding: 8px;">${zppgd.trans}装配派工单</div>
    <c:if test="${zppgd.status eq 1}">
      <div style="color: red;text-align: center">☆新派工单待审☆</div>
    </c:if>
    <c:if test="${zppgd.status eq 2}">
      <div style="color: red;text-align: center">☆派工修改☆</div>
    </c:if>
    <c:if test="${zppgd.status eq 4}">
      <div style="color: red;text-align: center">☆派工变更待审☆</div>
    </c:if>
    <c:if test="${zppgd.status eq 5}">
      <div style="color: red;text-align: center">☆派工变更☆</div>
    </c:if>
    <style>

      /* FFF38F D5EBF9 */
      .table tr:nth-child(odd){
        background: #fff;
      }

      .table tr:nth-child(even){
        background: #fff;
      }

      /*居中*/
      .center {
        text-align: center
      }
      .w50 {
        width: 70px;
      }
      .w100 {
        width: 100px;
      }
      .w160 {
        width: 160px;
      }
      .w200 {
        width: 200px;
      }
      .w250 {
        width: 250px;
      }
      .w360 {
        width: 360px;
      }

      /*手动输入项标识*/
      .sdsr {
        background-color: #fbdd52;
      }
      input {
        border: 0;
      }
      .table thead tr td {
        font-size: 1.25rem;
        font-family: '微软雅黑';
        /*background-color: #C9E8FF;*/
        text-align: center;
        font-weight: bold;
      }
      .table tbody tr td {
        font-size: 0.9rem;
        padding: 4px;
        border: 1px solid black;
      }

      ul {
          height: 25px;
          list-style-type: none;
          padding: 0
      }
      li {
          /*height: 30px;*/
          display: inline-block;
          /*width: 32%;*/
          /*margin: 0 10px;*/
          /*border: #0f74a8 1px solid;*/
      }
    </style>
    <div style="width: 98%;height: 90%;margin: auto">
      <div style="width: 100%;height:25px;">
        <ul>
          <li style="width: 25%;">合同：${zppgd.contractNo}</li>
          <li style="width: 20%;text-align: right">预提：<fmt:formatDate value="${zppgd.yyDate}" pattern="yyyy-MM-dd"/></li>
          <li style="width: 18%;text-align: right;">区域：${zppgd.areaName}</li>
          <li style="width: 34%;text-align: right;">编号：${zppgd.dpNo}<c:if test="${zppgd.version gt 0}">(v${zppgd.version})</c:if></li>
        </ul>
      </div>
<%--      新车派工单--%>
      <c:if test="${zppgd.trans eq '新车'}">
        <table style="width: 100%;margin: 3px;border: 1px black;border-collapse: collapse" class="table">
          <tbody>
            <tr style="font-weight: bold">
              <td style="width: 40px;text-align: center">类型</td>
              <td style="width: 90px;text-align: center">名称</td>
              <td style="width: 400px;text-align: center">配置</td>
              <td style="width: 240px;text-align: center">备注</td>
            </tr>
            <%--第1行--%>
            <tr>
              <td rowspan="14" style="text-align:center;">上装</td>
              <td style="text-align:center;">牵引车</td>
              <td>${zppgd.qyc}</td>
              <input type="hidden" name="qyc" value="${zppgd.qyc}">
              <%-- 备注--%>
              <td rowspan="14">
                <div style="width: 100%;max-width: 240px;height:auto;">
                  <textarea id="remark" name="remark" rows="20" cols="20" style="width: 100%;height:420px;border: 0;padding-top: 0">${zppgd.remark}</textarea>
                </div>
              </td>
            </tr>
            <%-- 第2行--%>
            <tr>
              <td style="text-align: center">新旧</td>
              <td>${zppgd.trans}
                <input type="hidden" name="trans" value="${zppgd.trans}">
              </td>
            </tr>
            <%-- 第3行--%>
            <tr>
              <td style="text-align: center">车型</td>
              <td>${zppgd.gcys}</td>
              <input type="hidden" name="gcys" value="${zppgd.gcys}">
            </tr>
            <tr>
              <td style="text-align: center">规格</td>
              <td>${zppgd.ggxx}</td>
              <input type="hidden" name="ggxx" value="${zppgd.ggxx}">
            </tr>
            <%-- 第4行--%>
            <tr>
              <td style="text-align: center">颜色</td>
              <td>${zppgd.cxys}</td>
              <input type="hidden" name="cxys" value="${zppgd.cxys}">
            </tr>
            <%-- 第5行--%>
            <tr>
              <td style="text-align: center">中心距</td>
              <td>${zppgd.zxj}</td>
              <input type="hidden" name="zxj" value="${zppgd.zxj}">
            </tr>
            <%-- 第6行--%>
            <tr>
              <td style="text-align: center">离地高度</td>
              <td>${zppgd.ldgd}</td>
              <input type="hidden" name="ldgd" value="${zppgd.ldgd}">
            </tr>
            <%-- 第7行--%>
            <tr>
              <td class="center">后门样式</td>
              <td>${zppgd.hmys}<c:if test="${empty zppgd.hmys}">无</c:if>
                <input type="hidden" id="hmys" name="hmys" value="${zppgd.hmys}">
              </td>
            </tr>
            <%-- 第8行--%>
            <tr>
              <td class="center">栏板样式</td>
              <td>${zppgd.clbys}<c:if test="${empty zppgd.clbys}">无</c:if>
                <input type="hidden" style="width:260px" id="clbys" name="clbys" value="${zppgd.clbys}">
              </td>
            </tr>
            <%-- 第9行--%>
            <tr>
              <td class="center">棚杆</td>
              <td>
                <input type="text" id="pg" name="pg" value='${zppgd.pg}' class="hd">
              </td>
            </tr>
            <%-- 第10行--%>
            <tr>
              <td class="center">爬梯</td>
              <td>
                <input type="text" id="pt" name="pt" value="${zppgd.pt}" class="hd">
              </td>
            </tr>
            <%-- 第11行--%>
            <tr>
              <td class="center">小框</td>
              <td>
                <input type="text" id="xk" name="xk" value="${zppgd.xk}" class="hd">
              </td>
            </tr>
            <%-- 第12行--%>
            <tr>
              <td class="center">工具箱左</td>
              <td>
                <input type="text" id="gjxz" name="gjxz" value="${zppgd.gjxz}" class="hd">
              </td>
            </tr>
            <%-- 第13行--%>
            <tr>
              <td class="center">工具箱右</td>
              <td>
                <input type="text" id="gjxy" name="gjxy" value="${zppgd.gjxy}" class="hd">
              </td>
            </tr>
            <%-- 第14行--%>
            <tr>
              <td rowspan="10" class="center">下盘</td>
              <td class="center">打车架号</td>
              <td>
                <select id="dvin" name="dvin" style="width: 50px">
                  <option <c:if test="${zppgd.dvin eq '是'}">selected</c:if> value="是">是</option>
                  <option <c:if test="${zppgd.dvin eq '否'}">selected</c:if> value="否">否</option>
                </select>
              </td>
              <td rowspan="10">
                <div style="width: 100%;max-width: 240px;height:auto;">
                  <textarea id="bgTemp" name="bgTemp" rows="12" maxlength="500" style="display: none;color:red;width:100%;height:auto;border: 0;padding-top: 0" placeholder="请输入变更内容">${zppgd.bgTemp}</textarea>
<%--                  审批状态为通过时显示--%>
                  <c:if test="${role.zpU eq gate.ord and zppgd.status eq 3}">
                    <input type="button" style="margin-left:80px;cursor:pointer" id="iybg" onclick="$('#bgTemp').show(200).focus();$(this).hide(200);$('#commitUpdate').show(200)" value="变更">
                    <input style="margin:auto;cursor: pointer;display: none" type="button" id="commitUpdate" value="变更提交"/>
                  </c:if>
                  <c:if test="${role.zpU eq gate.ord and zppgd.status eq 5}">
                    <script>
                      $(function() {
                        $('#bgTemp').show();
                      });
                    </script>
                  </c:if>
                  <c:if test="${not empty zppgd.bgTempJson}">
                    <span style="color: #007bff">变更日期：${zppgd.bgTempJson}</span>
                  </c:if>
                </div>
              </td>
            </tr>
            <%-- 第15行--%>
            <tr>
              <td class="center">棚杆吊架</td>
              <td>
                <select id="pgdj" name="pgdj" style="width: 50px">
                  <option <c:if test="${zppgd.pgdj eq '是'}">selected</c:if> value="是">是</option>
                  <option <c:if test="${zppgd.pgdj eq '否'}">selected</c:if> value="否">否</option>
                </select>
              </td>
            </tr>
            <tr>
              <td style="text-align: center">升降器</td>
              <td>
                <input type="text" id="sjq" name="sjq" value="${zppgd.sjq}" class="hd">
              </td>
            </tr>
            <tr>
              <td style="text-align: center">前支腿</td>
              <td>
                <input type="text" id="qzt" name="qzt" value="${zppgd.qzt}" class="hd">
              </td>
            </tr>
            <tr>
              <td class="center">继动阀</td>
              <td>
                <input type="text" id="jdf" name="jdf" value="${zppgd.jdf}" class="hd">
              </td>
            </tr>
            <tr>
              <td class="center">ABS</td>
              <td>
                <input type="text" id="abs" name="abs" value="${zppgd.abs}" class="hd">
              </td>
            </tr>
            <tr>
              <td class="center">板簧</td>
              <td>
                <input type="text" id="bh" name="bh" value="${zppgd.bh}" class="hd">
              </td>
            </tr>
            <tr>
              <td class="center">车桥</td>
              <td>
                <input type="text" style="width:300px" id="cz" name="cz" value="${zppgd.cz}" class="hd">
              </td>
            </tr>
            <tr>
              <td class="center">轮胎</td>
              <td>
                <input type="text" id="ltxh" name="ltxh" value="${zppgd.ltxh}" class="hd">
              </td>
            </tr>
            <tr>
              <td class="center">钢圈</td>
              <td>
                <input type="text" id="gq" name="gq" value="${zppgd.gq}" class="hd">
              </td>
            </tr>
          </tbody>
        </table>
      </c:if>
<%--置换--%>
<%--      修车装配选项--%>
      <c:if test="${zppgd.trans eq '置换'}">
        <table style="width: 100%;margin: 3px;border: 1px black;border-collapse: collapse" class="table">
          <tbody>
          <tr style="font-weight: bold">
            <td style="width: 40px;text-align: center">类型</td>
            <td style="width: 90px;text-align: center">名称</td>
            <td style="width: 400px;text-align: center">配置</td>
            <td style="width: 240px;text-align: center">备注</td>
          </tr>
            <%--第1行--%>
          <tr>
            <td rowspan="14" style="text-align:center;">上装</td>
            <td style="text-align:center;">牵引车</td>
            <td>${zppgd.qyc}
              <input type="hidden" name="qyc" value="${zppgd.qyc}">
            </td>
              <%-- 备注--%>
            <td rowspan="14">
              <div style="width: 100%;max-width: 240px;height:auto;">
                <textarea id="remark" name="remark" rows="23" cols="20" style="width: 100%;height:450px;border: 0px;padding-top: 0">${zppgd.remark}</textarea>
              </div>
            </td>
          </tr>
            <%-- 第2行--%>
          <tr>
            <td style="text-align: center">新旧</td>
            <td>${zppgd.trans}
              <input type="hidden" name="trans" value="${zppgd.trans}">
            </td>
          </tr>
            <%-- 第3行--%>
          <tr>
            <td style="text-align: center">车型</td>
            <td>${zppgd.gcys}</td>
            <input type="hidden" name="gcys" value="${zppgd.gcys}">
          </tr>
          <tr>
            <td style="text-align: center">规格</td>
            <td>${zppgd.ggxx}</td>
            <input type="hidden" name="ggxx" value="${zppgd.ggxx}">
          </tr>
            <%-- 第4行--%>
          <tr>
            <td style="text-align: center">颜色</td>
            <td>${zppgd.cxys}</td>
            <input type="hidden" name="cxys" value="${zppgd.cxys}">
          </tr>
            <%-- 第5行--%>
          <tr>
            <td style="text-align: center">中心距</td>
            <td>${zppgd.zxj}</td>
            <input type="hidden" name="zxj" value="${zppgd.zxj}">
          </tr>
            <%-- 第6行--%>
          <tr>
            <td style="text-align: center">离地高度</td>
            <td>${zppgd.ldgd}</td>
            <input type="hidden" name="ldgd" value="${zppgd.ldgd}">
          </tr>
            <%-- 第7行--%>
          <tr>
            <td class="center">后门样式</td>
            <%--<td>${zppgd.hmys}--%>
            <td>${zppgd.hmys}<c:if test="${empty zppgd.hmys}">无</c:if>
              <input type="hidden" id="hmys" name="hmys" value="${zppgd.hmys}">
            </td>
          </tr>
            <%-- 第8行--%>
          <tr>
            <td class="center">栏板样式</td>
            <td>${zppgd.clbys}
              <input type="hidden" style="width:260px" id="clbys" name="clbys" value="${zppgd.clbys}">
            </td>
          </tr>
            <%-- 第9行--%>
          <tr>
            <td class="center">棚杆</td>
            <td>
              <input type="text" id="pg" name="pg" value='${zppgd.pg}' class="hd">
            </td>
          </tr>
            <%-- 第10行--%>
          <tr>
            <td class="center">爬梯</td>
            <td>
              <input type="text" id="pt" name="pt" value="${zppgd.pt}" class="hd">
            </td>
          </tr>
            <%-- 第11行--%>
          <tr>
            <td class="center">小框</td>
            <td>
              <input type="text" id="xk" name="xk" value="${zppgd.xk}" class="hd">
            </td>
          </tr>
            <%-- 第12行--%>
          <tr>
            <td class="center">工具箱左</td>
            <td>
              <input type="text" id="gjxz" name="gjxz" value="${zppgd.gjxz}" class="hd">
            </td>
          </tr>
            <%-- 第13行--%>
          <tr>
            <td class="center">工具箱右</td>
            <td>
              <input type="text" id="gjxy" name="gjxy" value="${zppgd.gjxy}" class="hd">
            </td>
          </tr>
            <%-- 第14行--%>
          <tr>
            <td rowspan="13" class="center">下盘</td>
            <td class="center">打车架号</td>
            <td>
              <select id="dvin" name="dvin" style="width: 50px">
                <option <c:if test="${zppgd.dvin eq '是'}">selected</c:if> value="是">是</option>
                <option <c:if test="${zppgd.dvin eq '否'}">selected</c:if> value="否">否</option>
              </select>
            </td>
            <td rowspan="13">
              <div style="width: 100%;max-width: 240px;height:auto;">
                <textarea id="bgTemp" name="bgTemp" rows="12" maxlength="500" style="display: none;color:red;width:100%;height:auto;border: 0;padding-top: 0" placeholder="请输入变更内容">${zppgd.bgTemp}</textarea>
                  <%--                  审批状态为通过时显示--%>
                <c:if test="${role.zpU eq gate.ord and zppgd.status eq 3}">
                  <input type="button" style="margin-left:80px;cursor:pointer" id="iybg" onclick="$('#bgTemp').show(200).focus();$(this).hide(200);$('#commitUpdate').show(200)" value="变更">
                  <input style="margin:auto;cursor: pointer;display: none" type="button" id="commitUpdate" value="变更提交"/>
                </c:if>
                <c:if test="${role.zpU eq gate.ord and zppgd.status eq 5}">
                  <script>
                    $(function() {
                      $('#bgTemp').show();
                    });
                  </script>
                </c:if>
                <c:if test="${not empty zppgd.bgTempJson}">
                  <span style="color: #007bff">变更日期：${zppgd.bgTempJson}</span>
                </c:if>
              </div>
            </td>
          </tr>
            <%-- 第15行--%>
          <tr>
            <td class="center">棚杆吊架</td>
            <td>
              <select id="pgdj" name="pgdj" style="width: 50px">
                <option <c:if test="${zppgd.pgdj eq '是'}">selected</c:if> value="是">是</option>
                <option <c:if test="${zppgd.pgdj eq '否'}">selected</c:if> value="否">否</option>
              </select>
            </td>
          </tr>
          <tr>
            <td style="text-align: center">储气筒</td>
            <td>
              <input type="text" id="cqt" name="cqt" value="${zppgd.cqt}" class="hd">
            </td>
          </tr>
          <tr>
            <td style="text-align: center">升降器</td>
            <td>
              <input type="text" id="sjq" name="sjq" value="${zppgd.sjq}" class="hd">
            </td>
          </tr>
          <tr>
            <td style="text-align: center">前支腿</td>
            <td>
              <input type="text" id="qzt" name="qzt" value="${zppgd.qzt}" class="hd">
            </td>
          </tr>
          <tr>
            <td style="text-align: center">平衡梁</td>
            <td>
              <input type="text" id="phl" name="phl" value="${zppgd.phl}" class="hd">
            </td>
          </tr>
          <tr>
            <td class="center">继动阀</td>
            <td>
              <input type="text" id="jdf" name="jdf" value="${zppgd.jdf}" class="hd">
            </td>
          </tr>
          <tr>
            <td class="center">尾灯</td>
            <td>
              <input type="text" id="wdys" name="wdys" value="${zppgd.wdys}" class="hd">
            </td>
          </tr>
          <tr>
            <td class="center">ABS</td>
            <td>
              <input type="text" id="abs" name="abs" value="${zppgd.abs}" class="hd">
            </td>
          </tr>
          <tr>
            <td class="center">板簧</td>
            <td>
              <input type="text" id="bh" name="bh" value="${zppgd.bh}" class="hd">
            </td>
          </tr>
          <tr>
            <td class="center">车桥</td>
            <td>
              <input type="text" style="width:300px" id="cz" name="cz" value="${zppgd.cz}" class="hd">
            </td>
          </tr>
          <tr>
            <td class="center">轮胎</td>
            <td>
              <input type="text" id="ltxh" name="ltxh" value="${zppgd.ltxh}" class="hd">
            </td>
          </tr>
          <tr>
            <td class="center">钢圈</td>
            <td>
              <input type="text" id="gq" name="gq" value="${zppgd.gq}" class="hd">
            </td>
          </tr>
          </tbody>
        </table>
      </c:if>
<%--单车--%>
      <%--      单车装配选项--%>
      <c:if test="${zppgd.trans eq '单车'}">
        <table style="width: 100%;margin: 3px;border: 1px black;border-collapse: collapse" class="table">
          <tbody>
          <tr style="font-weight: bold">
            <td style="width: 40px;text-align: center">类型${zppgd.trans}</td>
            <td style="width: 90px;text-align: center">名称</td>
            <td style="width: 400px;text-align: center">配置</td>
            <td style="width: 240px;text-align: center">备注</td>
          </tr>
            <%--第1行--%>
          <tr>
            <td rowspan="13" style="text-align:center;">单车</td>
            <td style="text-align:center;">牵引车</td>
            <td>${zppgd.qyc}
              <input type="hidden" name="qyc" value="${zppgd.qyc}">
            </td>
              <%-- 备注--%>
            <td rowspan="9">
              <div style="width: 100%;max-width: 240px;height:auto;">
                <textarea id="remark" name="remark" rows="23" cols="20" style="width: 100%;height:450px;border: 0px;padding-top: 0">${zppgd.remark}</textarea>
              </div>
            </td>
          </tr>
            <%-- 第2行--%>
          <tr>
            <td style="text-align: center">车架号</td>
            <td>${zppgd.vin}
              <input type="hidden" name="vin" value="${zppgd.vin}">
            </td>
          </tr>
            <%-- 第3行--%>
          <tr>
            <td style="text-align: center">规格</td>
            <td>${zppgd.ggxx}
              <input type="hidden" name="ggxx" value="${zppgd.ggxx}">
            </td>
          </tr>
            <%-- 第4行--%>
          <tr>
            <td style="text-align: center">颜色</td>
            <td>${zppgd.cxys}</td>
            <input type="hidden" name="cxys" value="${zppgd.cxys}">
          </tr>
            <%-- 第7行--%>
          <tr>
            <td class="center">后门样式</td>
            <td>${zppgd.hmys}<c:if test="${empty zppgd.hmys}">无</c:if>
              <input type="hidden" id="hmys" name="hmys" value="${zppgd.hmys}">
            </td>
          </tr>
            <%-- 第8行--%>
          <tr>
            <td class="center">栏板样式</td>
            <td>${zppgd.clbys}<c:if test="${empty zppgd.clbys}">无</c:if>
              <input type="hidden" style="width:260px" id="clbys" name="clbys" value="${zppgd.clbys}">
            </td>
          </tr>
            <%-- 第9行--%>
          <tr>
            <td class="center">棚杆</td>
            <td>
              <input type="text" id="pg" name="pg" value='${zppgd.pg}' class="hd">
            </td>
          </tr>
            <%-- 第10行--%>
          <tr>
            <td class="center">爬梯</td>
            <td>
              <input type="text" id="pt" name="pt" value="${zppgd.pt}" class="hd">
            </td>
          </tr>
            <%-- 第11行--%>
          <tr>
            <td class="center">小框</td>
            <td>
              <input type="text" id="xk" name="xk" value="${zppgd.xk}" class="hd">
            </td>
          </tr>
            <%-- 第12行--%>
          <tr>
            <td class="center">工具箱左</td>
            <td>
              <input type="text" id="gjxz" name="gjxz" value="${zppgd.gjxz}" class="hd">
            </td>
            <td rowspan="4">
              <div style="width: 100%;max-width: 240px;height:auto;">
                <textarea id="bgTemp" name="bgTemp" rows="12" maxlength="500" style="display: none;color:red;width:100%;height:auto;border: 0;padding-top: 0" placeholder="请输入变更内容">${zppgd.bgTemp}</textarea>
                  <%--                  审批状态为通过时显示--%>
                <c:if test="${role.zpU eq gate.ord and zppgd.status eq 3}">
                  <input type="button" style="margin-left:80px;cursor:pointer" id="iybg" onclick="$('#bgTemp').show(200).focus();$(this).hide(200);$('#commitUpdate').show(200)" value="我要变更">
                  <input style="margin:auto;cursor: pointer;display: none" type="button" id="commitUpdate" value="变更提交"/>
                </c:if>
                <c:if test="${role.zpU eq gate.ord and zppgd.status eq 5}">
                  <script>
                    $(function() {
                      $('#bgTemp').show();
                    });
                  </script>
                </c:if>
                <c:if test="${not empty zppgd.bgTempJson}">
                  <span style="color: #007bff">变更日期：${zppgd.bgTempJson}</span>
                </c:if>
              </div>
            </td>
          </tr>
            <%-- 第13行--%>
          <tr>
            <td class="center">工具箱右</td>
            <td>
              <input type="text" id="gjxy" name="gjxy" value="${zppgd.gjxy}" class="hd">
            </td>
          </tr>
            <%-- 第14行--%>
          <tr>
            <td class="center">打车架号</td>
            <td>
              <select id="dvin" name="dvin" style="width: 50px">
                <option <c:if test="${zppgd.dvin eq '是'}">selected</c:if> value="是">是</option>
                <option <c:if test="${zppgd.dvin eq '否'}">selected</c:if> value="否">否</option>
              </select>
            </td>
          </tr>
            <%-- 第15行--%>
          <tr>
            <td class="center">棚杆吊架</td>
            <td>
              <select id="pgdj" name="pgdj" style="width: 50px">
                <option <c:if test="${zppgd.pgdj eq '是'}">selected</c:if> value="是">是</option>
                <option <c:if test="${zppgd.pgdj eq '否'}">selected</c:if> value="否">否</option>
              </select>
            </td>
          </tr>
      </table>
      </c:if>

      <table style="width: 100%;border: 1px black;border-collapse: collapse">
        <tr>
          <td style="width: 35%;padding-left: 3px">制单：${zppgd.createUser}</td>
          <td style="width: 33%">审核：${zppgd.shUser}</td>
          <td style="width: 32%">派工时间：<fmt:formatDate value="${zppgd.shDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
        </tr>
      </table>

<%--      审核时显示--%>
      <c:if test="${role.zpS eq 0 and (zppgd.status eq 1 or zppgd.status eq 4)}">
        <table style="width: 100%;border: 1px black;border-collapse: collapse;margin-top: 5px" class="table">
          <tr>
            <td width="30%">审核结果：
              <input type="radio" id="jg01" name="jg" value="同意">同意
              <input type="radio" id="jg02" name="jg" value="否决">否决
            </td>
            <td>
              <textarea id="spyj" name="spyj" style="width: 80%;color: blue" placeholder="审批意见不低于4个字。"></textarea>
            </td>
          </tr>
        </table>
      </c:if>
      <div style="width: 100%;text-align: center;margin-top: 5px;">
        <c:if test="${empty zppgd}">
          <input style="margin:auto;cursor: pointer" type="button" id="commit" value="提交${zppgd.id}-${zppgd.status}"/>
        </c:if>
        <c:if test="${role.zpS eq 0 && (zppgd.status eq 1 || zppgd.status eq 4)}">
          <input style="margin:auto;cursor: pointer" type="button" id="commitSh" value="审核"/>
        </c:if>
        <c:if test="${zppgd.createUser eq gate.name && zppgd.status eq 2}">
          <input style="margin:auto;cursor: pointer" type="button" id="commitUpdate" value="修改提交"/>
        </c:if>
        <c:if test="${zppgd.createUser eq gate.name && zppgd.status eq 5}">
          <input style="margin:auto;cursor: pointer" type="button" id="commitUpdate" value="变更提交"/>
        </c:if>
      </div>
      <c:if test="${not empty shLog}">
        <table style="width: 100%;border: 1px black;border-collapse: collapse;margin-top: 10px" class="table">
          <tr>
            <td align="center" width="8%">版本号</td>
            <td align="center" width="12%">审批人</td>
            <td align="center" width="25%">审批时间</td>
            <td align="center" width="10%">结果</td>
            <td align="center" width="45%">意见</td>
          </tr>
          <c:forEach items="${shLog}" var="log">
            <tr>
              <td align="center">${log.ver}</td>
              <td align="center">${log.spr}</td>
              <td align="center">${log.date}</td>
              <td align="center">${log.jg}</td>
              <td>${log.spyj}</td>
            </tr>
          </c:forEach>
        </table>
      </c:if>
      <div style="width: 100%;height:20px"></div>
    </div>
  </div>
  </div>

  <%--<input type="button" id="print" value="打印"></input>--%>
  <input type="hidden" id="yyId" name="yyId" value="${zppgd.yyId}">
  <input type="hidden" id="shLog" name="shLog">

</form>
</body>
</html>