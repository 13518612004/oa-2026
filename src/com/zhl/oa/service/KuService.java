package com.zhl.oa.service;

import com.zhl.oa.model.KuCustom;

/**
 * 库存相关功能
 */
public interface KuService {

  /**
   * 查询呆滞物料
   * @param kuCustom
   * @return
   */
  String queryDullKu(KuCustom kuCustom);

  /**
   * 查询物料成本
   * @return
   */
  String queryKuCb();
}
