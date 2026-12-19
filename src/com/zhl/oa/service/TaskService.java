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
 * 车间生产。
 * 
 * @author 张龙
 *
 */
public interface TaskService {

	/**
	 * 查询所有车型
	 * 
	 * @return
	 * @throws Exception
	 */
	List<SdCarType> getAll() throws Exception;
	
	/**
	 * <pre>
	 * 2019年4月19日 zhangl
	 * 	根据类型编号查询数据
	 * </pre>
	 * 
	 * @param gate2
	 * @return
	 */
	List<Sortonehy> getSortByGate2(int gate2);

	/**
	 * 验证合同号是否重复
	 * 
	 * @param sdContract
	 * @return true:重复<br>
	 *         false:不重复
	 * @throws Exception
	 */
	boolean checkContractNo(SdContract sdContract) throws Exception;

	/**
	 * 向车间下计划
	 * 
	 * @param sdContractCustom
	 *          车型、合同号
	 * @return >0：成功<br>
	 *         =0：失败<br>
	 *         =-1合同号重复
	 * @throws Exception
	 */
	int createPlan(SdContractCustom sdContractCustom) throws Exception;

	/**
	 * 获取计划池中的合同信息
	 * @return
	 * @throws Exception
	 */
	List<SdContractCustom> getPlanContracts() throws Exception;
	
	/**
	 * 下派工单
	 * 
	 * @param contractCustom
	 * @return >0：成功<br>
	 *         =0：失败
	 * @throws Exception
	 */
	int createPush(SdContractCustom contractCustom) throws Exception;
	
	
	/**
	 * 获取已经派工的合同信息
	 * 
	 * @param sdContractCustom
	 * @return
	 * @throws Exception
	 */
	List<SdContractCustom> getPushContracts(SdContractCustom sdContractCustom) throws Exception;
	
	/**
	 * 查询所有班组
	 * @return
	 * @throws Exception
	 */
	List<SdTeam> getAllTeams();
	
	/**
	 * 根据班组查询对应的派工合同
	 * @param sdTaskCustom
	 * @return
	 * @throws Exception
	 */
	List<SdTaskCustom> getPushContractByTeam(SdTaskCustom sdTaskCustom) throws Exception;
	
	/**
	 * 生产登记
	 * @param sdTaskCustom
	 * @return
	 * @throws Exception
	 */
//	int createTask(SdTaskCustom sdTaskCustom) throws Exception;

	/**
	 * 生成登记
	 * @param sdTaskCustom
	 * @param details
	 * @return
	 */
	BaseResult createTask(SdTaskCustom sdTaskCustom, JSONArray details);

	/**
	 * 零工登记
	 * @param createUid
	 * @param details
	 * @return
	 */
	BaseResult createTaskLggs(Integer createUid, JSONArray details);

	/**
	 * 查询各班组工资
	 * @param recordMonth
	 * @return
	 */
	List<SdTaskCustom> selectSumMoney(String recordMonth) throws Exception;
	
	/**
	 * 根据条件查询班组生产明细
	 * @param sdTaskCustom
	 * @return
	 */
	List<SdTaskCustom> selectTaskDetails(SdTaskCustom sdTaskCustom) throws Exception;
	
	/**
	 * 根据合同id查询生产进度
	 * @param contractId
	 * @return
	 */
	Map<String, Object> getProgress(Integer contractId);
	
	/**
	 * 根据合同号查询生产进度
	 * @param contractNo
	 * @return
	 */
	Map<String, Object> getProgress(String contractNo);
	
	/**
	 * <pre>
	 * 2019年4月8日 张龙
	 * 	获取未入库合同列表
	 * </pre>
	 * 
	 * @return
	 */
	List<SdContractCustom> getUnKuinCont();
	
	/**
	 * <pre>
	 * 2019年4月12日 zhangl
	 * 	新增成品入库
	 * </pre>
	 * 
	 * @param contractCustom
	 * @return
	 */
	String createKuin(SdContractCustom contractCustom);
	
	/**
	 * <pre>
	 * 2019年4月24日 zhangl
	 * 	查询装轴选项
	 * </pre>
	 * 
	 * @param trans 新旧标识
	 * @return
	 */
	List<SdZhou> getZhou(int trans);
	
	/**
	 * <pre>
	 * 2019年10月27日 zhangl
	 * 	查询审核通过待下计划的合同
	 * </pre>
	 * @param uid 登录者id
	 * @return
	 */
	List<SdContractCustom> getContractsToPlan(Integer uid);
	
	/**
	 * <pre>
	 * 2019年10月28日 zhangl
	 * 	新版下计划
	 * </pre>
	 * 
	 * @param contractCustom
	 * @return
	 */
	String createNewPlan(SdContractCustom contractCustom);

	/**
	 * 修改终检贴打印次数
	 * @param contractCustom
	 * @return
	 */
	boolean updateZjtPrintCount(SdContractCustom contractCustom);

	/**
	 * 新增打印车辆信息表
	 * @param sdContractCustom
	 * @return
	 */
	BaseResult createXxt(SdContractCustom sdContractCustom);

	/**
	 * 查询信息帖列表转byte数组
	 * @param sdContractCustom
	 * @return
	 */
	byte[] queryXxtToBytes(SdContractCustom sdContractCustom);

	/**
	 * 查询填写工序月报的工序名称
	 * @return
	 */
  String queryForMcost();

  /**
   * 新增每月报产
   * @param mcostCustom
   * @return
   */
  String createMcost(SdMcostCustom mcostCustom);

	/**
	 * 生成单台车的平均成本
	 * @param mcostCustom
	 * @return
	 */
  BaseResult updateMcost(SdMcostCustom mcostCustom);

	/**
	 * 生成单台成本报表
	 * @param mcostCustom
	 * @return
	 */
  String queryMcost (SdMcostCustom mcostCustom);

	/**
	 * 查询工序月报明细
	 * @param year
	 * @return
	 */
  String queryProcessNum(String year);

	/**
	 * 补充入库成本
	 * @param contractNo
	 * @return
	 */
  BaseResult createRkMCost(String contractNo);

	/**
	 * 查询提车预约列表
	 * @param tcyyCustom
	 * @return
	 */
	List<SdTcyyCustom> queryTcyy(SdTcyyCustom tcyyCustom);

	/**
	 * 生成装配派工单
	 * @param zppgd
	 * @return
	 */
	BaseResult createZppgd(SdZppgd zppgd);

	/**
	 * @Description 根据合同号查询数据生成派工单
	 * @Param conListId
	 * @Return
	 * @Date 2020-11-29 14:59
	 * @Author
	 */
	Map<String, Object> getDispatch(Integer conListId);

	/**
	 * 查询装配派工单
	 * @param yyId
	 * @return
	 */
	SdZppgdCustom queryZppgd(int yyId);

	/**
	 * 查询装配派工明细
	 * @param yyId
	 * @return
	 */
	SdZppgdCustom queryZppgdForSU(int yyId);

	/**
	 * 装配派工单审核
	 * @param zppgdCustom
	 * @return
	 */
	BaseResult updateZppgdSH(SdZppgdCustom zppgdCustom);

	/**
	 * 装配派工单修改
	 * @param zppgdCustom
	 * @return
	 */
	BaseResult updateZppgd(SdZppgdCustom zppgdCustom);

	/**
	 * 查询加配工时标准表
	 * @param processId
	 * @return
	 */
	List<SdTaskJpgsCustom> queryTaskJpgs(Integer processId);

	/**
	 * 根据条件查询班组工时明细
	 * @param taskCustom
	 * @return
	 */
  Map<String, Object> queryTaskGsDetails(SdTaskCustom taskCustom);

	/**
	 * 查询所有车辆类型
	 * @return
	 */
	List<SdCarType> getAllCarTypes();

	/**
	 * 根据车型id查询工时费
	 * @param tid
	 * @return
	 */
	List<SdCarTypeCustom> queryUnitPayByTpyeId(int tid);

	/**
	 * 新增上装重量
	 * @param contractCustom
	 * @return
	 */
	BaseResult createUpperWeight(SdContractCustom contractCustom);
}
