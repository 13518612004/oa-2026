package com.zhl.oa.mapper;

import com.zhl.oa.model.SdSalesOplog;

public interface SdSalesOplogMapper {

    /**
     * 根据结算年月查询
     * @param yearMonth
     * @return
     */
    int selectByYearMonth(String yearMonth);

    int deleteByPrimaryKey(Integer id);

    int insert(SdSalesOplog record);

    int insertSelective(SdSalesOplog record);

    SdSalesOplog selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdSalesOplog record);

    int updateByPrimaryKey(SdSalesOplog record);
}