package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.KuoutCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

public interface KuoutMapperCustom {

    /**
     * 查询当日最大出库编号
     * @param ckbh
     * @return
     */
    String selectMaxCkbh(@Param("ckbh") String ckbh);

    /**
     * 查询出库主表
     * @param kuoutCustom
     * @return
     */
    List<KuoutCustom> selectKuoutList(KuoutCustom kuoutCustom);

    /**
     * 查询出库申请明细表
     * @param ord
     * @return
     */
    List<KuoutCustom> selectKuoutSqDetails(Integer ord);

    /**
     * 根据ord查询库存
     * @param ord
     * @return
     */
    List<Map> selectSumKuByOrd(Integer ord);
}