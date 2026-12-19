package com.zhl.oa.mapper;

import com.zhl.oa.model.InvoiceApplySp;

public interface InvoiceApplySpMapper {
    int deleteByPrimaryKey(Integer id);

    int insert(InvoiceApplySp record);

    int insertSelective(InvoiceApplySp record);

    InvoiceApplySp selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(InvoiceApplySp record);

    int updateByPrimaryKey(InvoiceApplySp record);
}