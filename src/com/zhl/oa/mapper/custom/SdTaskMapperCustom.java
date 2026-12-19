package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdTask;
import com.zhl.oa.model.SdTaskCustom;

import java.util.List;

public interface SdTaskMapperCustom {

	/**
	 * 根据班组查询
	 * 
	 * @param sdTaskCustom
	 * @return
	 */
	List<SdTaskCustom> selectByTeam(SdTaskCustom sdTaskCustom);

	/**
	 * 根据班组查询(装轴组、工具箱制作、工具箱安装)
	 * @param sdTaskCustom
	 * @return
	 */
	List<SdTaskCustom> selectByTeamAfterKuin(SdTaskCustom sdTaskCustom);


	/**
	 * 根据条件查询
	 * 
	 * @param sdTask
	 * @return
	 */
	List<SdTask> selectBySelective(SdTask sdTask);

	/**
	 * 查询各班组工资
	 * 
	 * @param recordMonth
	 * @return
	 */
	List<SdTaskCustom> selectSumMoney(String recordMonth);

	/**
	 * 根据条件查询班组生产明细
	 * 
	 * @param taskCustom
	 * @return
	 */
	List<SdTaskCustom> selectTaskDetails(SdTaskCustom taskCustom);

	/**
	 * 根据条件查询班组工时明细
	 * @param taskCustom
	 * @return
	 */
	List<SdTaskCustom> selectTaskGsDetails(SdTaskCustom taskCustom);

	/**
	 * <pre>
	 * 2019年4月27日 zhangl
	 * 	新增
	 * </pre>
	 * 
	 * @param sdTask
	 * @return
	 */
	int insert(SdTask sdTask);

  /**
   * 查询装配和工具箱安装登记
   * @param taskCustom
   * @return
   */
	List<SdTask> selectZhuangpei(SdTaskCustom taskCustom);
}