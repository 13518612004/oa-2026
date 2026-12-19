package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdPsLog;

import java.util.*;

public interface SdPsLogMapperCustom {

  /**
   * 查询审批记录
   * @param record
   * @return
   */
  List<SdPsLog> selectByPs(SdPsLog record);
}