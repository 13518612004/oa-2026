package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.InvoiceApplySpCustom;

import java.util.List;

public interface InvoiceApplySpMapperCustom {

  /**
   * 查询审批记录
   *
   * @param invoiceApplySpCustom
   * @return
   */
  List<InvoiceApplySpCustom> selectSpList(InvoiceApplySpCustom invoiceApplySpCustom);


  /**
   * 查询上次审批记录
   *
   * @param invoiceApplySpCustom
   * @return
   */
  InvoiceApplySpCustom selectLastSp(InvoiceApplySpCustom invoiceApplySpCustom);
}
