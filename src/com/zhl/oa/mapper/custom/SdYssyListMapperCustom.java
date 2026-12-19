package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdYssyList;

import java.util.List;

/**
 * 预收使用明细
 *
 * @author zhanglong
 * @date 2020/4/30 11:03
 */
public interface SdYssyListMapperCustom {

  /**
   * <pre>
   * description: 根据预收使用id查询使用明细
   * author: zhanglong
   * date: 2020/4/30 11:04
   * </pre>
   *
   * @param  yssyId
   * @return java.util.List<com.zhl.oa.model.SdYssyList>
   **/
  List<SdYssyList> selectByYssyId(Integer yssyId);

  /**
   * 根据id查询
   * @param yssyId
   * @return
   */
  SdYssyList selectByIdForUpdate(Integer yssyId);
}
