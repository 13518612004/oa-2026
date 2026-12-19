package com.zhl.oa.mapper;

import com.zhl.oa.model.InvoiceApply;

public interface InvoiceApplyMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(InvoiceApply record);

    int insertSelective(InvoiceApply record);

    InvoiceApply selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(InvoiceApply record);

    int updateByPrimaryKey(InvoiceApply record);
}