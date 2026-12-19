package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdContractDispatchCustom;

/**
 * @Author ZhangLong
 * @Description 派工单自定义操作方法
 * @Date 2024/4/8 11:53
 * @Param
 * @return
 **/
public interface SdContractDispatchMapperCustom {

  /**
   * 根据id查询未删除的数据
   * @param id
   * @return
   */
  SdContractDispatchCustom selectByPrimaryKey(int id);

  /**
   * @Author ZhangLong
   * @Description 根据合同id查询派工内容
   * @Date 2024/4/10 10:05
   * @Param [contractId]
   * @return com.zhl.oa.model.SdContractDispatchCustom
   **/
  SdContractDispatchCustom selectByContractId(int contractId);


  /**
   * @Author ZhangLong
   * @Description 根据合同id查询派工单明细
   * @Date 2024/4/10 13:50
   * @Param [contractId]
   * @return com.zhl.oa.model.SdContractDispatchCustom
   **/
  SdContractDispatchCustom selectDispatcheByconId(int contractId);
}