package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdPostSaleCustom;
import com.zhl.oa.model.SdPsList;

import java.util.List;


public interface SdPsListMapperCustom {

  /**
   * 查询维修列表
   * @param sdPostSaleCustom
   * @return
   */
  List<SdPsList> selectList(SdPostSaleCustom sdPostSaleCustom);

  /**
   * 修改删除状态
   * @param sdPostSaleCustom
   * @return
   */
  void updateLastVer(SdPostSaleCustom sdPostSaleCustom);

  /**
   * 查询临时版本之前版本的数据
   * @param sdPostSaleCustom
   * @return
   */
  List<SdPsList> selectPsListByPsId(SdPostSaleCustom sdPostSaleCustom);
}