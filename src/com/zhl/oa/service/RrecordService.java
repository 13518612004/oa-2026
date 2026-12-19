package com.zhl.oa.service;

import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.*;
import com.zhl.oa.utils.BaseResult;

import java.util.List;
import java.util.Map;

/**
 * @ProjectName: oa
 * @Package: com.zhl.oa.service
 * @ClassName: RrecordService
 * @Author: zhl
 * @Description:返利备案相关.
 * @Date: 2021-03-30 10:14
 */
public interface RrecordService {

  /**
   * 新增返利备案
   * @param rrecordCustom
   * @return
   */
  BaseResult createRrecord(SdRrecordCustom rrecordCustom);

  /**
   * 20210428
   * 修改返利备案
   * @param rrecordCustom
   * @return
   */
  BaseResult updateRrecord(SdRrecordCustom rrecordCustom);

  /**
   * 根据条件查询返利列表
   * @param sdRrecordCustom
   * @return
   */
  List<SdRrecordCustom> getRrecordByParam(SdRrecordCustom sdRrecordCustom);

  /**
   * 根据条件查询返利明细
   * @param sdRrecordCustom
   * @return
   */
  SdRrecordCustom queryBADetail(SdRrecordCustom sdRrecordCustom);

  /**
   * 20210423
   * 跟条件查询当前审批人
   * @param sdSpListCustom
   * @return
   */
  SdSpListCustom getCurrentAudits(SdSpListCustom sdSpListCustom);

  /**
   * 20210425
   * 新增备案审批
   * @param rrecordCustom
   * @param spLogCustom
   * @param sdSpList
   * @return
   */
  BaseResult createBaSP(SdRrecordCustom rrecordCustom, SdSpLogCustom spLogCustom, SdSpList sdSpList);

  /**
   * 20210426
   * 根据备案id查询审批记录
   * @param funId
   * @return
   */
  List<SdSpLogCustom> getSpLogByFunId(Integer funId);

  /**
   * 根据条件查询备案的公司和返利金额
   * @param json
   * @return
   */
  Map<String, Integer> getBAMoney(JSONObject json);
}
