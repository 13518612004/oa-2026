
// ~ Package Declaration
// ==================================================

package com.zhl.oa.service.impl;

import java.util.Date;

import org.springframework.beans.BeanUtils;

import com.zhl.oa.mapper.SdContractListMapper;
import com.zhl.oa.model.SdContractList;
import com.zhl.oa.model.SdContractListCustom;
import com.zhl.oa.utils.CodeUtil;
import com.zhl.oa.utils.DateUtil;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.OaUtil;

// ~ Comments
// ==================================================

/**
 * TODO: 填入Class说明.
 * 
 * <pre>
 * 历史纪录：
 * 2019年9月11日 张龙
 * 	新建档案
 * </pre>
 * 
 * @author 
 * <pre>
 * SD
 * 	张龙
 * PG
 *	张龙
 * UT
 *
 * MA
 * </pre>
 * @version $Rev$
 *
 * <p/> $Id$
 *
 */
public class TempService {

	// ~ Static Fields
	// ==================================================

	// ~ Fields
	// ==================================================
	
	private SdContractListMapper sdContractListMapper;
	

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================

	/*
	 * 2019年8月19日 zhangl
	 * 
	 * @see com.zhl.oa.service.ContractService#updateContractList(com.zhl.oa.model.SdContractListCustom)
	 */
	public int updateContractList(SdContractListCustom contractListCustom) {

		// 修改前的合同明细
		SdContractList contractList = this.getSdContractListMapper().selectByPrimaryKey(contractListCustom.getId());

		int code = 0;

		try {
			if (null != contractList) {

				// 修改
				if (contractListCustom.getFlag() == 1) {

					// 合同日期
					contractListCustom.setHtrq(DateUtil.parseDate(contractListCustom.getHtrqStr()));
					// 出车日期
					contractListCustom.setCcrq(DateUtil.parseDate(contractListCustom.getCcrqStr()));
					// 修改审批状态为:正在审批中
					contractListCustom.setStatus(CodeUtil.ZERO);

					// 修改
					this.getSdContractListMapper().updateByPrimaryKeySelective(contractListCustom);
					code = contractList.getId();
				}
				// 变更
				else if (contractListCustom.getFlag() == 2) {

					SdContractList newContractList = new SdContractList();
					// 复制Bean
					BeanUtils.copyProperties(contractListCustom, newContractList);

					LogUtil.debug("新合同日期Str:" + contractListCustom.getHtrqStr());
					LogUtil.debug("新出车日期Str:" + contractListCustom.getHtrqStr());

					// 合同日期
					newContractList.setHtrq(DateUtil.parseDate(contractListCustom.getHtrqStr()));
					// 出车日期
					newContractList.setCcrq(DateUtil.parseDate(contractListCustom.getCcrqStr()));
					LogUtil.debug("新合同日期:" + newContractList.getHtrq());
					LogUtil.debug("新出车日期:" + newContractList.getHtrq());

					// 审批状态为正在审核中
					newContractList.setStatus(CodeUtil.ZERO);
					// 版本号+1
					newContractList.setVersion(contractList.getVersion() + 1);
					// id设为null
					newContractList.setId(null);
					// 固定不变项
					newContractList.setContractId(contractList.getContractId());
					newContractList.setSerNum(contractList.getSerNum());
					newContractList.setCompany(contractList.getCompany());
					newContractList.setPerson(contractList.getPerson());
					newContractList.setSalesUid(contractList.getSalesUid());
					newContractList.setArea(contractList.getArea());

					// 日期、人员
					newContractList.setUpdateDate(new Date());
					newContractList.setUpdateUid(contractListCustom.getUpdateUid());
					newContractList.setCreateDate(new Date());
					newContractList.setCreateUid(contractListCustom.getUpdateUid());

					LogUtil.debug("原合同明细：" + contractList.toString());
					LogUtil.debug("新合同明细：" + newContractList.toString());

					// this.getSdContractListMapper().updateByPrimaryKeySelective(contractList);
					LogUtil.debug("审批状态：" + contractListCustom.getStatus());
					this.getSdContractListMapper().insertSelective(newContractList);
					code = newContractList.getId();
				}
				
				
			}
			else {
				// 该数据不存在！
				// message = PropUtil.getMsg("M011");
				code = -1;
			}
		}
		catch (Exception e) {
			OaUtil.rollBack(e);
		}
		return code;
	}


	
	/**
	 * @return 传回 sdContractListMapper。
	 */
	public SdContractListMapper getSdContractListMapper() {
	
		return sdContractListMapper;
	}


	
	/**
	 * @param sdContractListMapper 要设定的 sdContractListMapper。
	 */
	public void setSdContractListMapper(SdContractListMapper sdContractListMapper) {
	
		this.sdContractListMapper = sdContractListMapper;
	}
}
