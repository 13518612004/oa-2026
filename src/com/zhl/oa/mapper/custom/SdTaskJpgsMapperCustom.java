package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdTaskJpgsCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface SdTaskJpgsMapperCustom {

  List<SdTaskJpgsCustom> selectByProcessId(@Param("processId") Integer processId);

}