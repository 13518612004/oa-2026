package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdZppgdCustom;
import org.apache.ibatis.annotations.Param;

public interface SdZppgdMapperCustom {

  /**
   * 查询最大派工编号
   * @param dbNoHeader
   * @return
   */
  String selectMaxDpNo(@Param("dbNoHeader") String dbNoHeader);

  /**
   * 根据合同id查询重复个数
   * @param contractId
   * @return
   */
  int selectCountByConId(@Param("contractId") int contractId);

  /**
   * 根据预约id查询派工单信息
   * @param yyId
   * @return
   */
  SdZppgdCustom selectByYyId(@Param("yyId") int yyId);
}
