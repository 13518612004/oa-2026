package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdYsCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 预收
 *
 * @author zhanglong
 * @date 2020/3/15 16:13
 */
public interface SdYsMapperCustom {

  /**
   * 根据日期文本(yyyyMMdd)查询当天最大编号
   *
   * @param date
   * @return
   */
  String selectMaxNo(String date);

  /**
   * 根据id查询预收明细
   *
   * @param id
   * @return
   */
  SdYsCustom selectById(int id);

  /**
   * 根据id查询
   * @param id
   * @return
   */
  SdYsCustom selectById4Udpate(int id);

  /**
   * 根据条件查询预收列表
   *
   * @param ysCustom
   * @return
   */
  List<SdYsCustom> selectYsList(SdYsCustom ysCustom);

  /**
   * 根据客户id查询定金和尾款
   *
   * @param companyId
   * @return
   */
  List<SdYsCustom> selectCompanyYs(int companyId);

  /**
   * <pre>
   * description: 根据合同id查询定金
   * author: zhanglong
   * date: 2020/6/15 11:39
   * </pre>
   *
   * @param  contractId
   * @return java.util.List<com.zhl.oa.model.SdYsCustom>
   **/
  List<SdYsCustom> selectHtDj(int contractId);

  /**
   * 根据条件查询预收明细
   * 20201026
   * @param sdYsCustom
   * @return
   */
  List<SdYsCustom> selectListByParams(SdYsCustom sdYsCustom);

  /**
   * 跟条件查询预收使用明细
   * @param sdYsCustom
   * @return
   */
  List<SdYsCustom> selectYsDetail(SdYsCustom sdYsCustom);

  /**
   * 查询未记账预收
   * @return
   */
  List<SdYsCustom> selectForJz();

  /**
   * 查询待记账数量
   * @param sdYsCustom
   * @return
   */
  int selectCountForJz(SdYsCustom sdYsCustom);

  /**
   * 批量记账
   * @param sdYsCustom
   * @return
   */
  int updateJzs(SdYsCustom sdYsCustom);

  /**
   * 根据定金ID查询使用该定价的合同定金使用明细
   * @param id
   * @return
   */
  List<SdYsCustom> selectHtDjDetail(@Param("id") Integer id);

  /**
   * 根据合同号查询客户下的可用余额
   * @param contractNo
   * @return
   */
  List<SdYsCustom> selectkyMoneyByContNo(String contractNo);

  /**
   * 根据地查询
   * @param id
   * @return
   */
  SdYsCustom selectForUpdate(Integer id);
}
