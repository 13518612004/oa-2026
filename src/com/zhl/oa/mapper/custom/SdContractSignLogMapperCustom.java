package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdContractSignLogCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface SdContractSignLogMapperCustom {

  /**
   * 查询E签宝流程签署状态
   * @return
   */
  List<SdContractSignLogCustom> selectQuerySignStatus();

  /**
   * 查询签署列表
   * @param conListId
   * @return
   */
  List<SdContractSignLogCustom> selectByConListId(@Param("conListId") int conListId);


  /**
   *  根据合同明细Id跟新签署记录
   * @param sdContractSignLogCustom
   */
  int updateSdContractSignLogByContListId(SdContractSignLogCustom sdContractSignLogCustom);
}