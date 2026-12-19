package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdPostSaleCustom;

import java.util.List;

public interface SdPostSaleMapperCustom {

  /**
   * 查询最大编号
   * @param psHead
   * @return
   */
  String selectMaxPsNo(String psHead);

  /**
   * 根据条件查询修理列表
   * @param sdPostSaleCustom
   * @return
   */
  List<SdPostSaleCustom> selectXL(SdPostSaleCustom sdPostSaleCustom);

  /**
   * 查询修理明细
   * @param sdPostSaleCustom
   * @return
   */
  SdPostSaleCustom selectXLDetail(SdPostSaleCustom sdPostSaleCustom);

  /**
   * 根据id查询
   * @param id
   * @return
   */
  SdPostSaleCustom selectById(int id);

  /**
   * 根据合同号查询维修信息
   * @param contractNo
   * @return
   */
  List<SdPostSaleCustom> selectByContractNo(String contractNo);
}