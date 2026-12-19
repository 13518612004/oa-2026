package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdCarType;
import com.zhl.oa.model.SdCarTypeCustom;

import java.util.List;

/**
 * 车型
 * @author 张龙
 *
 */
public interface SdCarTypeMapperCustom {

    /**
     * 查询所有车型
     * @return List<SdCarType>
     */
    List<SdCarType> selectAll();


    /**
     * 根据车型id查询工序的工时
     * @param id
     * @return
     */
    List<SdCarTypeCustom> selectTypeMoney(int id);

}