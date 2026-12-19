package com.zhl.oa.service;

import com.zhl.oa.model.SdQualityDetailCustom;
import com.zhl.oa.model.SdQualityModelCustom;
import com.zhl.oa.utils.BaseResult;

/**
 * 质检模块
 */
public interface QualityService {

  /**
   * 根据工序id查询质检项目
   * @param qualityModelCustom
   * @return
   */
  String queryQalityModel(SdQualityModelCustom qualityModelCustom);


  /**
   * 新增质检明细
   * @param qualityDetailCustom
   * @return
   */
  BaseResult createQuality(SdQualityDetailCustom qualityDetailCustom);

  /**
   * 查询终检待检项目
   * @param qualityModelCustom
   * @return
   */
  String queryQualityModelForFinal(SdQualityModelCustom qualityModelCustom);

  /**
   * 新增终检质检明细
   * @param qualityDetailCustom
   * @return
   */
  BaseResult createFinalQuality(SdQualityDetailCustom qualityDetailCustom);

}
