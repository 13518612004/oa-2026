package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdPass;
import com.zhl.oa.model.SdPassCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface SdPassMapperCustom {

  SdPass selectByPrimaryKey(Integer ord);

  /**
   * 查询当前最大编号
    * @param yearMonth
   * @return
   */
  String selectMaxNo(String yearMonth);

  /**
   * 根据合同查询当前版本号
   * @param conNo
   * @return
   */
  Integer selectMaxVer(String conNo);

  /**
   * 根据合同号查询
   * @param contractNo
   * @return
   */
  List<SdPass> selectByNo(String contractNo);

  /**
   * 根据合同号列表查询
   * @param sdPassCustom
   * @return
   */
  List<SdPass> selectByconNos(SdPassCustom sdPassCustom);

  /**
   * 根据合同号查询未出库数量
   * @param contNos
   * @return
   */
  int selectCountKuForUpdate(@Param("contNos") List contNos);



}