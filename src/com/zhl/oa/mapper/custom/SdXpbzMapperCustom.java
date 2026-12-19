package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdXpbz;

import java.util.List;

public interface SdXpbzMapperCustom {

  /**
   * 根据合同明细id和版本号查询选配明细列表
   * @param sdXpbz
   * @return
   */
  List<SdXpbz> selectByContListAndVersion(SdXpbz sdXpbz);


  /**
   * 根据合同明细id查询选配信息
   * @param contractId
   * @return
   */
  List<SdXpbz> selectByContListId(Integer contractId);


}
