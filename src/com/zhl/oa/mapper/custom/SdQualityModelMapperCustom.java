package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdQualityModelCustom;

import java.util.List;

public interface SdQualityModelMapperCustom {

  /**
   * 根据工序id查询质检项目
   * @param qualityModelCustom
   * @return
   */
  List<SdQualityModelCustom> selectQualityModelByProcessIds(SdQualityModelCustom qualityModelCustom);

  /**
   * 查询终检项目
   * @return
   */
  List<SdQualityModelCustom> selectFinal();

}