package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdContractDisSpCustom;

import java.util.List;

public interface SdContractDisSpMapperCustom {

    /**
     * 查询派工审批结果
     * @param id
     * @return
     */
    List<SdContractDisSpCustom> selectByDispId(Integer id);
}