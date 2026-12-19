package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdContractBg;

/**
 * 合同变更记录主表
 */
public interface SdContractBgMapperCustom {

  /**
   * 根据合同明细id和临时版本号查询
   * @param contractBg
   * @return
   */
  SdContractBg selectByConLIdAndVer(SdContractBg contractBg);
}