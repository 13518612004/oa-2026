package com.zhl.oa.service;

import com.zhl.oa.model.Kuoutlist2Custom;
import com.zhl.oa.model.SdContractCustom;

public interface SalesBiService {

  /**
   * 查询月度销售看板数据
   * @param contractCustom
   * @return
   */
  String queryMonthly(SdContractCustom contractCustom);

  /**
   * 查询月度提车
   * @param kuoutlist2Custom
   * @return
   */
  String queryTcMonthly(Kuoutlist2Custom kuoutlist2Custom);

  /**
   * 查询质检月度数据
   * @param kuoutlist2Custom
   * @return
   */
  String queryZjMonthly(Kuoutlist2Custom kuoutlist2Custom);

}
