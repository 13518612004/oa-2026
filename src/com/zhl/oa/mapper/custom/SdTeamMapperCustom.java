package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdTeam;

import java.util.List;

/**
 * 班组Mapper
 * @author 张龙<br>
 *         2019-03-11
 *
 */
public interface SdTeamMapperCustom {

	/**
	 * 查询所有班组
	 * 
	 * @return
	 */
	List<SdTeam> selectAll();

	/**
	 * 返回id， name
	 * @return
	 */
	List<SdTeam> selectTeams();

	/**
	 * 查询质检需要的班组
	 * @return
	 */
	List<SdTeam> selectTeamForZj();
}