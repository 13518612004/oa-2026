
// ~ Package Declaration
// ==================================================

package com.zhl.oa.mapper.custom;

import java.util.List;

import com.zhl.oa.model.SdSpDetail;

// ~ Comments
// ==================================================

/**
 * 审批明细.
 * 
 * <pre>
 * 历史纪录：
 * 2019年9月20日 张龙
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
public interface SdSpDetailMapperCustom {

	// ~ Static Fields
	// ==================================================

	// ~ Fields
	// ==================================================

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================

	/**
	 * <pre>
	 * 2019年9月20日 zhangl
	 * 	查询审批记录
	 * </pre>
	 * 
	 * @param ord 审批对象的id
	 * @return
	 */
	List<SdSpDetail> selectByOrd(Integer ord);
}
