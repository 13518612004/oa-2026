package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.InvoiceApplyCustom;

import java.util.List;

public interface InvoiceApplyMapperCustom {

  /**
   * 查询卡票申请明细
   * @param id
   * @return
   */
  InvoiceApplyCustom selectInvoiceById(int id);

  /**
   * 根据id查询
   * @param id
   * @return
   */
  InvoiceApplyCustom select4Update(int id);

  /**
   * 查询申请开票列表
   * @param invoiceApply
   * @return
   */
  List<InvoiceApplyCustom> selectInvoiceList(InvoiceApplyCustom invoiceApply);

  /**
   * 查询审批不过的开票申请
   * @param invoiceApply
   * @return
   */
  InvoiceApplyCustom selectForChange(InvoiceApplyCustom invoiceApply);

  /**
   * 查询待我审批数量
   * @param checkUses
   * @return
   */
  Integer selectMyDsCount(String checkUses);
}