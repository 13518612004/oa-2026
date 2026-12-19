package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.Ku;
import com.zhl.oa.model.KuCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface KuMapperCustom {

	int insert(Ku record);

	/**
	 * 根据物料id查询大于0的库存
	 * @param ord
	 * @return
	 */
	List<Ku> selectByPid(Integer ord);

	/**
	 * 根据产品id查询各仓库的库存数据
	 * @param ord
	 * @return
	 */
	List<KuCustom> selectByPord(Integer ord);

	/**
	 * 根据合同号（序列号）查询成品库合同
	 * @param xlh
	 * @return
	 */
	List<Ku> selectByXlh(String xlh);

	/**
	 * 根据入库明细id查询库存
	 * @param kuinlistId
	 * @return
	 */
	Ku selectByKuinlist(Integer kuinlistId);

	/**
	 * 查询30天及以上呆滞物料
	 * @param kuCustom
	 * @return
	 */
	List<KuCustom> selectKl(KuCustom kuCustom);

	/**
	 * 查询库存成本
	 * @return
	 */
	List<KuCustom> selectKcCb();

  /**
   * 查询最后出库日期和天数
   * @param id
   * @return
   */
	KuCustom selectLastOutDay(@Param("id") int id);

}