/**
 * 
 */
package com.zhl.oa.service;

import com.alibaba.fastjson.JSONArray;
import com.zhl.oa.model.*;
import com.zhl.oa.utils.BaseResult;

import java.util.List;
import java.util.Map;

/**
 * 仓库service
 * @author zhangl
 * @date 20211216
 */
public interface DepotService {

	/**
	 * 根据条件查询物料信息
	 * @param productCustom
	 * @return
	 */
	Map queryPtByParams(ProductCustom productCustom);

  /**
   * 查询物料总库存
   * @param ord
   * @return
   */
  List<ProductCustom> queryKuSumById(int ord);

	/**
	 * 新建出库申请
	 * @param kuoutCustom
	 * @return
	 */
  BaseResult createKuout(KuoutCustom kuoutCustom);

	/**
	 * 查询出库主表
	 * @param kuoutCustom
	 * @return
	 */
	List<KuoutCustom> queryKuoutList(KuoutCustom kuoutCustom);

	/**
	 * 查询出库和申请明细
	 * @param kuoutCustom
	 * @return
	 */
	Map<String, Object> queryKuoutSqDetail(KuoutCustom kuoutCustom);

  /**
   * 初始化出库审批
   * @param kuoutCustom
   * @return
   */
  Map<String, Object> queryKuoutForSp(KuoutCustom kuoutCustom);

  /**
   * 审批出库（出库）
   * @param kuoutCustom
   * @return
   */
  BaseResult createSpKuout(KuoutCustom kuoutCustom);

	/**
	 * 查询出库类别
	 * @return
	 */
  List<Sortonehy> queryOutType();

	/**
	 * 查询出库明细（成本）
	 * @param kuoutlist2Custom
	 * @return
	 */
  Map<String, Object> queryKuoutDetail(Kuoutlist2Custom kuoutlist2Custom);

	/**
	 * 导出出库明细（成本）
	 * @param kuoutlist2Custom
	 * @return
	 */
	JSONArray queryKuoutDetailDownload(Kuoutlist2Custom kuoutlist2Custom);

	/**
	 * 根据物料ord查询库存信息
	 * @param ord
	 * @return
	 */
	List<KuCustom> queryKuInfo(Integer ord);

	void createKuoutInfoForTest(Integer kuoutId, Integer cateid, Integer lldw, Integer lltype);

}
