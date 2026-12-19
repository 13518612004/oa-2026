package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdShpgdCustom;

public interface SdShpgdMapperCustom {
    /**
     * 根据修理主表id查询派工信息
     * @param postId
     * @return
     */
    SdShpgdCustom selectByPostId(int postId);

    /**
     * 查询派工单明细
     * @param postId
     * @return
     */
    SdShpgdCustom selectPgdByPostId(int postId);
    SdShpgdCustom selectPgdById(int id);
}