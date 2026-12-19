/**
 * 
 */
package com.zhl.oa.service;

import com.zhl.oa.model.Product;
import com.zhl.oa.model.ProductCustom;
import com.zhl.oa.model.Sortonehy;

import java.util.List;

/**
 * 产品service
 * @author zhangl
 *
 */
public interface ProductService {

	/**
	 * 新增产品
	 * @param productCustom
	 * @return =1:新增成功<br>=0新增失败
	 */
	int createProduct(ProductCustom productCustom);
	
	/**
	 * 验证产品名称和型号是否有重复
	 * @param product
	 * @return true有重复<br>false没重复
	 */
	boolean checkProduct(Product product);

	/**
	 * 获取当前分组最大可用编号
	 * @param menuId
	 */
	String getMaxOrder(int menuId);
	
	/**
	 * 获取单位列表
	 * @return
	 */
	List<Sortonehy> getUnits();

	/**
	 * 根据条件查询物料信息
	 * @param productCustom
	 * @return
	 */
	List<ProductCustom> queryPtByParams(ProductCustom productCustom);
}
