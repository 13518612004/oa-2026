package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdPostSaleCustom;
import com.zhl.oa.model.SdPsBz;

import java.util.List;

public interface SdPsBzMapperCustom {

  /**
   * 查询维修备注列表
   * @param sdPostSaleCustom
   * @return
   */
  List<SdPsBz> selectList(SdPostSaleCustom sdPostSaleCustom);

  /**
   * 修改删除状态
   * @param sdPostSaleCustom
   * @return
   */
  int updateLastVer(SdPostSaleCustom sdPostSaleCustom);

  /**
   * 查询临时版本之前版本的数据
   * @param sdPostSaleCustom
   * @return
   */
  List<SdPsBz> selectPsBzByPsId(SdPostSaleCustom sdPostSaleCustom);
}