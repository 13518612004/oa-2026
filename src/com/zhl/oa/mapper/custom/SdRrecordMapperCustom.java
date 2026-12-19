package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdRrecordCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 返利备案查询
 * zhangl
 */
public interface SdRrecordMapperCustom {

  /**
   * 根据当前日期查询最大备案编号
   * @param rno
   * @return
   */
  String selectMaxRNo(@Param("rno") String rno);

  /**
   * 根据条件查询
   * @param sdRrecordCustom
   * @return
   */
  List<SdRrecordCustom> selectByParam(SdRrecordCustom sdRrecordCustom);

  /**
   * 查询最新审核通过的备案返利
   * @param id
   * @return
   */
  SdRrecordCustom selectMoney(@Param("id") Integer id);

  /**
   * 根据公司id查询数据是否重复
   * @param company
   * @return
   */
  int selectCountByCompany(@Param("company") int company);
}