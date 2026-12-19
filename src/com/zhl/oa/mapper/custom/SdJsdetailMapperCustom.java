package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdJsdetail;
import com.zhl.oa.model.SdJsdetailCustom;

import java.util.List;
import java.util.Map;

public interface SdJsdetailMapperCustom {

  /**
   * 根据合同id查询结算数据
   *
   * @param sdJsdetail
   * @return
   */
  List<SdJsdetail> selectByContractId(SdJsdetail sdJsdetail);

  /**
   * 查询结算明细
   *
   * @param contractNo
   * @return
   */
  SdJsdetailCustom selectJsDetail(String contractNo);

  /**
   * 查询结算时款项使用明细
   * @param contractId
   * @return
   */
  List<Map<String, Object>> selectJsMoneyDetail(int contractId);

  /**
   * 查看开票和实收金额
   * @param contractId
   * @return
   */
  Map<String, Object> selectKpSsMoney(int contractId);

  /**
   * 根据合同id查询
   * @param contractId
   * @return
   */
//  SdJsdetail selectByContractId(int contractId);

  /**
   * 根据合同id查询
   * @param contractId
   * @return
   */
  SdJsdetail selectByContractId4Update(int contractId);

  /**
   * 根据id查询
   * @param contractId
   * @return
   */
  SdJsdetail selectById4Update(int contractId);
}