package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdQualityDetail;
import com.zhl.oa.model.SdQualityDetailCustom;
import com.zhl.oa.model.SdQualityModelCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface SdQualityDetailMapperCustom {

  /**
   * 跟合同和质检id查看已存在的质检数据
    * @param qualityDetail
   * @return
   */
  SdQualityDetail selectByContractAndQuality(SdQualityDetail qualityDetail);

  /**
   * 查询已经质检数据（含暂存和非暂存）
   * @param qualityModelCustom
   * @return
   */
  List<SdQualityDetail> selectZcQuality(SdQualityModelCustom qualityModelCustom);

  /**
   * 根据合同号查询质检进度
   * @param contractId
   * @return
   */
  int selectQualityJd(@Param("contractId") int contractId);

  /**
   * 查询合同质检完成的项目
   * @param contractId
   * @return
   */
  List<SdQualityDetailCustom> selectComplete(@Param("contractId") int contractId);

  /**
   * 查询合同对应的终检明细
   * @param id
   * @return
   */
  List<SdQualityDetailCustom> selectFinalQuality(@Param("id") int id);

  /**
   * 查询考核明细
   * @param qdId
   * @return
   */
  List<SdQualityDetailCustom> selectFinalKhMoney(@Param("qdId") int qdId);

  /**
   * 查询班组月度不合格数和完成车辆数
   * @param sdQualityDetailCustom
   * @return
   */
  List<Integer> selectTeamZjMonthly(SdQualityDetailCustom sdQualityDetailCustom);

  /**
   * 查询各工序（班组）扣款
   * @param sdQualityDetailCustom
   * @return
   */
  List<SdQualityDetailCustom> selectTeamKhMoney(SdQualityDetailCustom sdQualityDetailCustom);

  /**
   *
   * @param sdQualityDetailCustom
   * @return
   */
  List<SdQualityDetailCustom> selectTeamBhgDetail(SdQualityDetailCustom sdQualityDetailCustom);


}