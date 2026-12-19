/**
 * 
 */
package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdContract;
import com.zhl.oa.model.SdContractCustom;
import com.zhl.oa.model.SdSalesCustom;
import com.zhl.oa.model.StockParams;
import org.apache.ibatis.annotations.Param;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

/**
 * SdContractMapperCustom
 * @author 张龙<br>
 *         2019-02-28
 */
public interface SdContractMapperCustom {

	/**
	 * 根据id查询合同主表
	 * @param id
	 * @return
	 */
	SdContractCustom seletByPk(int id);

	/**
	 * 验证合同号是否重复
	 * 
	 * @param contractNo
	 *          合同号
	 * @return >0：重复<br>
	 *         =0不重复
	 */
	int checkContractNo(String contractNo);

	/**
	 * 查询合同
	 * @param sdContractCustom 查询条件
	 * @return
	 */
	List<SdContractCustom> getPlanContract(SdContractCustom sdContractCustom);
	
	/**
	 * 跟据id修改合同状态
	 * @param contractCustom
	 * @return
	 */
	int updatePush(SdContractCustom contractCustom);
	
//	/**
//	 * 新增合同
//	 * @param contractCustom
//	 * @return
//	 */
//	int insert(SdContractCustom contractCustom);
	
	/**
	 * 根据合同id查询合同及车型
	 * @param id
	 * @return
	 */
	SdContractCustom selectContractById(Integer id);
	
	/**
	 * 根据合同号查询
	 * @param contractNo
	 * @return
	 */
	SdContractCustom selectByContractNo(String contractNo);
	
	/**
	 * <pre>
	 * 2019年4月8日 zhangl
	 * 	查询未入库的合同列表（截止到车厢装配）
	 * </pre>
	 * 
	 * @return
	 */
	List<SdContractCustom> selectUnKuinCont();
	
	/**
	 * <pre>
	 * 2019年4月14日 zhangl
	 * 	根据合同ids查询
	 * </pre>
	 * 
	 * @param contractIds
	 * @return
	 */
	List<SdContractCustom> selectByContractIds(List<String> contractIds);
	  
  /**
   * <pre>
   * 2019年5月23日 zhangl
   * 	根据销售区域和合同年月查询完成量
   * </pre>
   * 
   * @param sdContractCustom
   * @return 合同完成量
   */
  int selectMonthAreaConts(SdContractCustom sdContractCustom);
  
  /**
   * <pre>
   * 2019年6月8日 zhangl
   * 	根据销售区域和合同年月、是否样车、是否调车查询 下单量
   * </pre>
   * 
   * @param sdContractCustom
   * @return
   */
  int selectMonthAreaXdConts(SdContractCustom sdContractCustom);
  
  /**
   * <pre>
   * 2019年5月23日 zhangl
   * 	根据销售区域和合同年月查询提车量
   * </pre>
   * 
   * @param sdContractCustom
   * @return
   */
  int selectKuoutConts(SdContractCustom sdContractCustom);
  
  /**
   * <pre>
   * 2019年5月26日 zhangl
   * 	根据区域和销售年月查询样车数量
   * </pre>
   * 
   * @param sdContractCustom
   * @return
   */
  int selectYcCountByAreaYearMonth(SdContractCustom sdContractCustom);
  
  /**
   * <pre>
   * 2019年5月27日 zhangl
   * 	根据合同号查询需要调车的资料
   * </pre>
   * 
   * @param contractNo
   * @return
   */
  List<SdContractCustom> selectForTC(String contractNo);

  /**
   * <pre>
   * 2019年6月18日 zhangl
   * 	根据区域和销售年月查询下单的合同信息
   * </pre>
   * 
   * @param contractCustom
   * @return
   */
  List<SdContractCustom> selectByAreaDate(SdContractCustom contractCustom);
  
  /**
   * <pre>
   * 2019年6月19日 zhangl
   * 	根据区域和年月查询调车数量
   * </pre>
   * 
   * @param contractCustom
   * @return
   */
  int selectTcCount(SdContractCustom contractCustom);
  
  /**
   * <pre>
   * 2019年6月29日 zhangl
   * 	根据条件查询每个车辆的入库天数
   * </pre>
   * 
   * @param contractCustom
   * @return
   */
  List<SdContractCustom> selectStockList(SdContractCustom contractCustom);
  
	/**
	 * <pre>
	 * 2019年10月27日 zhangl
	 * 	查询审核通过待下计划的合同
	 * </pre>
	 * @param list
	 * @return
	 */
	List<SdContractCustom> selectContractsToPlan(@Param("list") List list); // @Param("list") List list
	
	/**
	 * <pre>
	 * 2019年10月28日 zhangl
	 * 	新版下计划
	 * </pre>
	 * 
	 * @param contractCustom
	 * @return
	 */
	int createNewPlan(SdContractCustom contractCustom);
	
	/**
	 * <pre>
	 * 2019年10月28日 zhangl
	 * 	查询需要下派工的合同
	 * </pre>
	 * 
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectContToPush(SdContractCustom contractCustom);
	
	/**
	 * <pre>
	 * 2019年10月30日 zhangl
	 * 	查询该对应车型的最大生产号
	 * </pre>
	 * 
	 * @param contId
	 * @return
	 */
	String selectMaxProdNo(int contId);
	
	/**
	 * <pre>
	 * 2019年11月28日 zhangl
	 * 	查询区域库存明细
	 * </pre>
	 * 
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectAreaKc(SdContractCustom contractCustom);
	
	/**
	 * <pre>
	 * 2019年12月6日 zhangl
	 * 	查询库存信息（手机）
	 * </pre>
	 * 
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectKucun(SdContractCustom contractCustom);

	/**
	 * 查看共享库存（手机）
	 * @param contractCustom
	 * @return List<SdContractCustom>
	 */
	List<SdContractCustom> selectGxkc(SdContractCustom contractCustom);

	/**
	 * 查询投降列表
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectSurrenderByParams(SdContractCustom contractCustom);

	/**
	 * 根据条件查询相应车辆配置
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectPzxx(SdContractCustom contractCustom);

	/**
	 * 根据合同号查询需要提车的信息
	 * @param contractNo
	 * @return
	 */
	List<Map<String, Object>> selectForTiche(@Param("contractNo") String contractNo);

	/**
	 * 根据条件查询待审批数量
	 *
	 * @param params
	 * @return
	 */
	Integer selectSpCount(Map<String, Integer> params);

	/**
	 * <pre>
	 * description: 根据合同号查询待结算合同
	 * author: zhanglong
	 * date: 2020/4/30 16:15
	 * </pre>
	 *
	 * @param  contractNo
	 * @return com.zhl.oa.model.SdContractCustom
	 **/
	SdContractCustom selectForIncome(String contractNo);

	/**
	 * <pre>
	 * description: 根据条件查询库存数据
	 * author: zhanglong
	 * date: 2020/7/24 12:01
	 * </pre>
	 *
	 * @param  stockParams 查询条件
	 * @return java.util.List<com.zhl.oa.model.StockParams>
	 **/
	List<StockParams> selectStockByParams(StockParams stockParams);

	/**
	 * 根据日期区间查询提车明细
	 * @param params
	 * @return
	 */
	List<Map> selectTicheList(Map params);

	/**
	 * 根据合同号查询出库的下盘件信息
	 * @param contractNo
	 * @return
	 */
	List<Map> selectXPJ(String contractNo);

	/**
	 * 下单明细：根据区域和完成年月查询
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectXiaDan(SdContractCustom contractCustom);

	/**
	 * 调入明细：根据区域和完成年月查询
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectTiaoRu(SdContractCustom contractCustom);

	/**
	 * 调出：根据区域和完成年月查询
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectTiaoChu(SdContractCustom contractCustom);

	/**
	 * 样车：根据区域和完成年月查询
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectYangChe(SdContractCustom contractCustom);

	/**
	 * 查询车辆信息贴信息
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectClxx(SdContractCustom contractCustom);

	/**
	 * 车辆信息贴状态改为删除2
	 * @param contractCustom
	 * @return
	 */
	int batchUpdateXxt(SdContractCustom contractCustom);

	/**
	 * 根据合同号或车架号或生产号查询车辆信息
	 * @param vp
	 * @return
	 */
	List<Map<String, Object>> selectVP(String vp);

	/**
	 * 查询已结算完成的合同用于开出门证
	 * @return List<SdContractCustom>
	 */
	List<SdContractCustom> selectForCMZ();

	/**
	 * 根据合同号列表查询合同
	 * @param contractNos
	 * @return
	 */
	List<SdContract> selectByConNos(List contractNos);

	/**
	 * 下盘件完成
	 * @param params
	 * @return
	 */
	List<Map<String, Object>> selectXpjWc(Map<String, Object> params);

  /**
   * 根据合同号查询提车数据
   * @param contractNos
   * @return
   */
  List<Map<String, Object>> selectTcWc(List contractNos);

	/**
	 * 查询区域完成排名（销售风云榜）
	 * @param contractCustom
	 * @return
	 */
	List<SdContractCustom> selectXsfyb(SdContractCustom contractCustom);

	/**
	 * 查询销售完成率
	 * @param contractCustom
	 * @return
	 */
	BigDecimal selectCompRate(SdContractCustom contractCustom);

  /**
   * 查询每年各月份销售量
   * @param contractCustom
   * @return
   */
  List<SdContractCustom> selectYearlyComp(SdContractCustom contractCustom);

  /**
   * 查询月度车型数量
   * @param contractCustom
   * @return
   */
  List<SdContractCustom> selectMonthlyTtype(SdContractCustom contractCustom);

  /**
   * 查询战区排名
   * @param contractCustom
   * @return
   */
  List<SdContractCustom> selectZqpm(SdContractCustom contractCustom);

  /**
   * 查询上月新国标数量
   * @param contractCustom
   * @return
   */
  double selectLastXgb(SdContractCustom contractCustom);

	/**
	 * 查询新下单和调车数量
	 * @param contractCustom
	 * @return
	 */
  List<Double> selectXxTcCount(SdContractCustom contractCustom);

	/**
	 * 查询销售日报
	 * @param days yyyyMMdd
	 * @param today yyyy-MM-dd
	 * @return
	 */
  List<SdContractCustom> selectContDays(@Param("days") String days, @Param("today") String today);

  /**
   * 查询月度完成量和任务量
   * @param yearMonth
   * @return
   */
  List<Integer> selectTaskAndComplete(String yearMonth);

	/**
	 * 查询当月合同数
	 * @param yearMonth
	 * @return
	 */
	List<SdContractCustom> selectMonthCons(String yearMonth);

	/**
	 * 查询月度和年度销售额
	 * @param sdContractCustom
	 * @return
	 */
	List<SdContractCustom> selectSalesTotal(SdContractCustom sdContractCustom);

	/**
	 * 查询所有库存
	 * @return
	 */
	List<SdContractCustom> selectAllKucun();

	/**
	 * 查询出库待结算合同
	 * @param salesCustom
	 * @return
	 */
	List<SdContractCustom> selectForJsTiche(SdSalesCustom salesCustom);

	/**
	 * 查询出库待结算合同按季度、半年、全年
	 * @param salesCustom
	 * @return
	 */
	List<SdContractCustom> selectForJsQuarter(SdSalesCustom salesCustom);

	/**
	 * 查询出车日期当天已折算的车辆数
	 * @param ccrq 出车日期
	 * @return
	 */
	Integer selectContDayCount(String ccrq);

	/**
	 * 查询合同对应
	 * @param contractId
	 * @return
	 */
	int selectContRate(int contractId);

	/**
	 * 根据入库日期区间查看合同号
	 * @param sdContractCustom
	 * @return
	 */
	List<SdContractCustom> selectKuinByDate(Map<String, String> sdContractCustom);

	/**
	 * 根据批量合同id查询批量单子合同
	 * @param batchId
	 * @return
	 */
	List<SdContract> selectChildrenByBatchId(int batchId);

	/**
	 * 根据；批量单号查询批量合同号
	 * @param batchId
	 * @return
	 */
	List<String> selectContractNoByBatchId(int batchId);

	/**
	 * 根据合同id查询包含的子合同
	 * @param batchId
	 * @return
	 */
	List<SdContractCustom> selectBatchContract(int batchId);

	List<Map> selectContractBgList();

	List<Map> selectSpList(Map<String, Object> map);

	/**
	 * 查询合同结算和开票信息
	 * @param contractCustom
	 * @return
	 */
	List<Map> selectContractJsKp(SdContractCustom contractCustom);

	/**
	 * 根据id查询（锁行）
	 * @param id
	 * @return
	 */
	SdContractCustom selectByIdForUpdate(int id);

	/**
	 * 查询转账人名下公户金额
	 * @param contractId
	 * @return
	 */
	BigDecimal selectGhMoney(int contractId);
}
