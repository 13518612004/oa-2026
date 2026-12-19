<%--
  Created by IntelliJ IDEA.
  User: zhl
  Date: 2022/4/11
  Time: 16:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=utf-8"
         pageEncoding="utf-8" %>

<style type="text/css">
  .cmz-table {
    width: 80%;border-spacing: 0;border-collapse: collapse
  }
  .cmz-table tr {
    height: 28px;
  }
  .cmz-table thead tr td {
    border: 1px solid #95B8E7;
    text-align: center;
    font-weight: bold;
    padding: 5px;
  }
  .cmz-table tbody tr td {
    border: 1px solid #95B8E7;
    text-align: center;
    padding: 1px;

  }
  #cmzDetail {
    text-align: left;
  }
</style>
<script type="javascript">

</script>
<div id="addPass" style="margin-left: 15px;margin-top: 15px;text-align: left">
  <div style="padding: 5px;">车头牌号：<input type="text" id="ctph" name="ctph" class="easyui-textbox cmz-t" style="width: 148px" required></div>
  <div style="padding: 5px">车尾牌号：<input type="text" id="cwph" name="cwph" class="easyui-textbox cmz-t" style="width: 148px" required></div>
  <div style="padding: 5px">购货单位：<input type="text" id="lkdw" name="lkdw" class="easyui-textbox cmz-t" style="width: 148px" required></div>
  <div style="padding: 5px">事由描述：<input type="text" id="syms" name="syms" class="easyui-textbox cmz-t" style="width: 300px" required></div>
  <div style="padding: 5px">交付方式：
    <input type="radio" name="jffs" value="自提" checked>自提
    <input type="radio" name="jffs" value="发运">发运
  </div>
  <div style="padding: 5px;text-align: center">
    <table id="cmzt" class="cmz-table">
      <thead>
        <tr>
          <td width="10%">序号</td>
          <td width="50%"><span style="color: red">*</span>名称</td>
          <td width="20%">单位</td>
          <td width="20%">数量</td>
        </tr>
      </thead>
      <tbody></tbody>
    </table>
    <div style="text-align: center">
      <a href="#" id="addCmz" class="easyui-linkbutton" data-options="iconCls:'icon-add'" onclick="addCmz()" style="height: 28px;margin-top: 10px;float: left">添加明细</a>
      <a href="#" id="saveCmz" class="easyui-linkbutton" data-options="iconCls:'icon-save'" onclick="saveCmz()" style="height: 28px;margin-top: 10px">保存出门证</a>
    </div>
  </div>
</div>
<div id="showPass" style="padding-bottom:10px;margin: auto;">
<style type="text/css">
  .pass-table {
    width: 90%;
    border-spacing: 0;
    border-collapse: collapse;
    margin: auto;
  }
  .pass-table tr {
    height: 28px;
  }
  .pass-table thead tr td {
    border: 1px solid #000;
    text-align: center;
    font-weight: bold;
    padding: 5px;
  }
  .pass-table tbody tr td {
    border: 1px solid #000;
    text-align: center;
    vertical-align: middle!important;
    padding: 1px;

  }
  #cmzDetail {
    text-align: left;
  }
</style>
  <div style="font-family: 微软雅黑">
    <div id="cmzDiv" style="display:none;font-size: 28px;font-weight: bold;text-align: center;margin-top: 20px">出门证</div>
    <div>
      <table id="showT" style="margin-top: 10px" class="pass-table"></table>
    </div>
  </div>
<%--
  合同号		结算状态
  车头牌号		车尾牌号
  来客单位		事由
  明细
  序号	名称	单位	数量
  1
  财务出纳签字
  客户签字
  门卫签字
--%>
</div>
<div style="text-align: center">
  <a href="#" id="cmzUpdate" class="easyui-linkbutton" data-options="iconCls:'icon-edit'"  title="修改" onclick="initUpdatePass()" style="margin-top: 10px;margin-right: 5px;display:none"></a>
  <a href="#" id="cmzPrt" class="easyui-linkbutton" data-options="iconCls:'icon-print'"  title="打印" onclick="printPass()" style="margin-top: 10px;margin-right: 5px;display: none"></a>
</div>

<%--行索引--%>
<input type="hidden" id="rowIndex" value="1">
<%--出门证id--%>
<input type="hidden" id="passOrd">
<input type="hidden" id="data">
