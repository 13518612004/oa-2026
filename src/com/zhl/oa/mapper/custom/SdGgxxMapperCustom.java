package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdGgxx;
import com.zhl.oa.model.SdGgxxCustom;

import java.util.List;

public interface SdGgxxMapperCustom {

	int deleteByPrimaryKey(Integer id);

  SdGgxx selectByPrimaryKey(Integer id);

	/**
	 * <pre>
	 * 2019年9月21日 zhangl
	 * 	根据合同明细id查询公告信息
	 * </pre>
	 * 
	 * @param contListId
	 * @return
	 */
	SdGgxxCustom selectByContListId(Integer contListId);

	/**
	 * 查询待审公告
	 * @param sdGgxxCustom
	 * @return
	 */
	List<SdGgxxCustom> selectDSList(SdGgxxCustom sdGgxxCustom);

	/**
	 * 查询待审公告
	 * @param sdGgxxCustom
	 * @return
	 */
	List<SdGgxxCustom> selectDSDetail(SdGgxxCustom sdGgxxCustom);
}