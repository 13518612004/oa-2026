package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdSalesJsdetailCustom;

import java.util.List;

public interface SdSalesJsdetailMapperCustom {

    /**
     * 查询结算明细
     * @param salesJsdetailCustom
     * @return
     */
    List<SdSalesJsdetailCustom> selectJsMDetails(SdSalesJsdetailCustom salesJsdetailCustom);

    /**
     * 查询季度结算明细
     * @param salesJsdetailCustom
     * @return
     */
    List<SdSalesJsdetailCustom> selectJsQDetails(SdSalesJsdetailCustom salesJsdetailCustom);
}