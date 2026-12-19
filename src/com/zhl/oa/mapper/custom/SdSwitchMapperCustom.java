package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdSwitchCustom;

import java.util.List;

/**
 * <pre>
 * description: 调车MapperCustom
 * author: zhanglong
 * date: 2020/4/19 16:00 
 * </pre>
 *
 **/
public interface SdSwitchMapperCustom {

  /**
   * <pre>
   * description: 查询调车列表
   * author: zhanglong
   * date: 2020/4/25 17:00
   * </pre>
   *
   * @param  sdSwitchCustom
   * @return java.util.List<com.zhl.oa.model.SdSwitchCustom>
   **/
  List<SdSwitchCustom> selectSwitchList(SdSwitchCustom sdSwitchCustom);

  /**
   * <pre>
   * description: 根据id查询调车明细
   * author: zhanglong
   * date: 2020/4/26 11:01
   * </pre>
   *
   * @param  id
   * @return com.zhl.oa.model.SdSwitchCustom
   **/
  SdSwitchCustom selectSwitchDetail(Integer id);

  /**
   * <pre>
   * description: 根据条件查询调车明细
   * author: zhanglong
   * date: 2020/5/12 11:14
   * </pre>
   *
   * @param  switchCustom
   * @return java.util.List<com.zhl.oa.model.SdSwitchCustom>
   **/
  List<SdSwitchCustom> selectByParams(SdSwitchCustom switchCustom);

  /**
   * <pre>
   * description: 查询调车记录
   * author: zhanglong
   * date: 2020/5/25 9:02
   * </pre>
   *
   * @param  contractId
   * @return java.util.List<com.zhl.oa.model.SdSwitchCustom>
   **/
  List<SdSwitchCustom>selectSwitchLog(Integer contractId);
}
