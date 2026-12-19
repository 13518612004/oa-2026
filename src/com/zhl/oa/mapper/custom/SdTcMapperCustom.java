package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdTc;
import com.zhl.oa.model.SdTcCustom;

/**
 *	 调车dao.
 * 
 * <pre>
 * 历史纪录：
 * 2019年5月30日 张龙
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
public interface SdTcMapperCustom {

    int insert(SdTc record);

    int insertSelective(SdTc record);

    SdTc selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(SdTc record);

    int updateByPrimaryKey(SdTc record);
    
    /**
     * <pre>
     * 2019年5月30日 zhangl
     * 	查询调出数量
     * </pre>
     * 
     * @param sdTc
     * @return
     */
    int selectCountTiaoOut(SdTc sdTc);
    
    /**
     * <pre>
     * 2019年5月30日 zhangl
     * 	查询调入数量
     * </pre>
     * 
     * @param sdTc
     * @return
     */
    int selectCountTiaoIn(SdTc sdTc);
    
    /**
     * <pre>
     * 2019年6月12日 zhangl
     * 	根据合同年月和区域查询调出的样车
     * </pre>
     * 
     * @param sdTc
     * @return
     */
    int selectCountYcTiaoIn(SdTc sdTc);

    /**
     * <pre>
     * description: 根据合同id查询调车记录
     * author: zhanglong
     * date: 2020/4/28 15:54
     * </pre>
     *
     * @param  contractId
     * @return com.zhl.oa.model.SdTcCustom
     **/
    SdTcCustom selectByContractId(Integer contractId);
}