package com.zhl.oa.mapper;

import com.zhl.oa.model.Product;

public interface ProductMapper {
    int insert(Product record);

    int insertSelective(Product record);
}