package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdTcyyCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface SdTcyyMapperCustom {

  SdTcyyCustom selectById(@Param("id") int id);

  SdTcyyCustom selectByContractId(@Param("contractId") int contractId);

  /**
   * 查询预约列表
   * @return
   */
  List<SdTcyyCustom> selectAllYY(SdTcyyCustom sdTcyyCustom);
}