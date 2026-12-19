package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdDataFile;

import java.util.List;

public interface SdDataFileMapperCustom {

  /**
   * 根据年月查询是否有生成的数据
   * @param sdDataFile
   * @return
   */
  List<SdDataFile> selectByYearMoth(SdDataFile sdDataFile);
}