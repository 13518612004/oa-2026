package com.zhl.oa.mapper.custom;

import com.zhl.oa.mapper.SdSpListMapper;
import com.zhl.oa.model.SdSpListCustom;

import java.util.List;
import java.util.Map;

/**
 * 审批顺序.
 * 
 * <pre>
 * 历史纪录：
 * 2019年9月19日 张龙
 * 	新建档案
 * </pre>
 * 
 * @author
 * 
 *         <pre>
 * SD
 * 	张龙
 * PG
 *	张龙
 * UT
 *
 * MA
 *         </pre>
 * 
 * @version $Rev$
 *
 *          <p/>
 *          $Id$
 *
 */
public interface SdSpListMapperCustom extends SdSpListMapper {

	/**
	 * <pre>
	 * 2019年9月19日 zhangl
	 * 	查询下级审批人
	 * </pre>
	 * 
	 * @param param
	 * @return
	 */
	List<SdSpListCustom> selectSpUsers(Map<String, String> param);

	/**
	 * 20210423
	 * 查询当前审批，获取下级审批id
	 * @param sdSpListCustom
	 * @return
	 */
	SdSpListCustom selectCurrentSp(SdSpListCustom sdSpListCustom);

	/**
	 * 根据审批编号查询审批流程
	 * @param spId
	 * @return
	 */
	List<SdSpListCustom> selectSpModel(int spId);

	/**
	 * 根据审批id和ord查询审批信息
	 * @param sdSpListCustom
	 * @return
	 */
	SdSpListCustom selectBySpAndOrd(SdSpListCustom sdSpListCustom);
}