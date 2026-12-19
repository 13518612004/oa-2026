package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.PageModel;
import com.zhl.oa.model.Product;
import com.zhl.oa.model.ProductCustom;

import java.util.List;

public interface ProductMapperCustom {
    
    /**
     * 查询当前类别产品的最大编号
     * @param menuId 分类序号
     * @return
     */
	String selectMaxProductOrder(int menuId);
	
	/**
	 * 新增产品
	 * @param productCustom
	 * @return
	 */
	int insertSelective(ProductCustom productCustom);
	
	/**
	 * 查询该产品是否存在
	 * @param product
	 * @return >0：存在<br>=0不存在
	 */
	int countProduct(Product product);

	/**
	 * 根据条件查询物料信息
	 * @param productCustom
	 * @return
	 */
	List<ProductCustom> selectByParams(ProductCustom productCustom);

	/**
	 * 根据条件查询物料count
	 * @param productCustom
	 * @return
	 */
	PageModel selectByParamsPage(ProductCustom productCustom);

	/**
	 * 查询物料总库存
	 * @param ord
	 * @return
	 */
	List<ProductCustom> selectKuSumById(int ord);

	/**
	 * 根据物料编号查询最近入库成本
	 * @param order1
	 * @return
	 */
	ProductCustom selectPriceByOrder1(String order1);
}