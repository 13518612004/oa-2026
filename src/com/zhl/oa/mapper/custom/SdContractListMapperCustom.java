package com.zhl.oa.mapper.custom;

import com.zhl.oa.mapper.SdContractListMapper;
import com.zhl.oa.model.SdContractList;
import com.zhl.oa.model.SdContractListCustom;
import com.zhl.oa.model.SdXpbz;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

/**
 * 合同明细Mapper.
 *
 * <pre>
 * 历史纪录：
 * 2019年8月5日 张龙
 * 	新建档案
 * </pre>
 *
 * @author <pre>
 * SD
 * 	张龙
 * PG
 * 	张龙
 * UT
 *
 * MA
 * </pre>
 * @version $Rev$
 * <p>
 * <p/> $Id$
 */
public interface SdContractListMapperCustom extends SdContractListMapper {

  /**
   * <pre>
   * 2019年8月7日 zhangl
   * 	获取系统中存在最大合同号
   * </pre>
   *
   * @param contHead
   * @return
   */
  String selectMaxNo(@Param("contHead") String contHead);

  /**
   * <pre>
   * 2019年8月7日 zhangl
   * 	获取系统中存在的最大流水号
   * </pre>
   *
   * @param serHead 区域id
   * @return
   */
  String selectMaxSerNo(@Param("serHead") String serHead);

  /**
   * <pre>
   * 2019年8月10日 zhangl
   * 	根据contract_list.id查询合同及投降数据
   * </pre>
   *
   * @param id
   * @return
   */
  SdContractListCustom selectContractSurrenderById(@Param("id") int id);

  /**
   * <pre>
   * 2019年8月10日 zhangl
   * 	根据contract_list.id查询合同信息
   * </pre>
   *
   * @param id
   * @return
   */
  SdContractListCustom selectContractById(@Param("id") int id);

  /**
   * <pre>
   * 2019年8月12日 zhangl
   * 	查询合同列表
   * </pre>
   *
   * @param param
   * @return
   */
//	List<SdContractListCustom> selectHtList(@Param("salesUid") String salesUid);
  List<SdContractListCustom> selectHtList(Map<String, Object> param);

  /**
   * <pre>
   * 2019年8月14日 zhangl
   * 	根据合同id查询明细id
   * </pre>
   *
   * @param hid
   * @return
   */
  List<SdContractListCustom> selectContractListIdByHid(@Param("hid") int hid);

  /**
   * <pre>
   * description: 根据合同主表id查询合同明细表
   * author: zhanglong
   * date: 2020/4/22 17:08
   * </pre>
   *
   * @param  contId
   * @return com.zhl.oa.model.SdContractList
   **/
  SdContractList selectContractListIdByContId(int contId);

  /**
   * <pre>
   * 2019年8月26日 zhangl
   * 	查询该合同明细的变更选配和变更其他选配
   * </pre>
   *
   * @param id
   * @return
   */
  List<SdContractListCustom> selectHtBg(@Param("id") int id);

  /**
   * <pre>
   * 2019年8月30日 zhangl
   * 	查询选配备注信息
   * </pre>
   *
   * @param id
   * @return
   */
  List<SdContractListCustom> selectXpBz(@Param("id") int id);

  /**
   * <pre>
   * 2020年12月6日 zhangl
   * 	查询选配备注信息
   * </pre>
   *
   * @param params
   * @return
   */
  List<SdContractListCustom> selectXpBzByParam(Map params);

  /**
   * <pre>
   * 2019年9月11日 zhangl
   * 	删除备注信息
   * </pre>
   *
   * @param sdXpbz
   */
  void deleteXpbz(SdXpbz sdXpbz);
  
  /**
   * <pre>
   * description: 查询需要调车的合同信息
   * author: zhanglong
   * date: 2020/4/16 11:23
   * </pre>
   * @param contractNo
   * @return com.zhl.oa.model.SdContractListCustom
   **/
  SdContractListCustom selectContForTc(String contractNo);
  
  /**
   * @Description 根据合同号查询数据生成派工单
   * @Param conListId
   * @Return
   * @Date 2020-11-29 14:59
   * @Author
   */
  Map<String, Object> selectForDispatch(Integer conListId);

  /**
   * 查询合同结算明细
   * @param sdContractListCustom
   * @return
   */
  SdContractListCustom selectJsDetail(SdContractListCustom sdContractListCustom);

  /**
   * 根据合同备注内容查询合同信息
   * @param sdContractListCustom
   * @return
   */
  List<Map<String, Object>> selectConRemarks(SdContractListCustom sdContractListCustom);


  /**
   * 根据合同号查询挂车样式
   * @param id
   * @return
   */
  String selectGcys(int id);

  /**
   * 根据主订单号即批量号查询合同明细列表
   * @param batchId
   * @return
   */
  List<SdContractListCustom> selectByBatchId(Integer batchId);

  /**
   * 查询出车日期后的日期占用产能
   * @param ccrq
   * @return
   */
  List<SdContractListCustom> selectRateByCcrq(String ccrq);

  /**
   * 查询未开票的合同信息
   * @param contId
   * @return
   */
  Map<String, Object> selectForInvoice(int contId);
}