package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdSurrenderCustom;

public interface SdSurrenderMapperCustom {

  /**
   * 根据合同id查询是否存在数据
   * @param contractId
   * @return
   */
  SdSurrenderCustom selectByContractId(int contractId);

  /**
   * 根据投降id查询
   * @param id
   * @return
   */
  SdSurrenderCustom selectById(int id);


}