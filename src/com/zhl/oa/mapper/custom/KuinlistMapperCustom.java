package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.Kuinlist;

import java.util.List;
import java.util.Map;

/**
 * 入库列表。
 *
 * <pre>
 * 历史纪录：
 * 2019年4月14日 张龙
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
public interface KuinlistMapperCustom {

  /**
   * <pre>
   * 2019年4月14日 zhangl
   * 	新增入库列表
   * </pre>
   *
   * @param record
   * @return
   */
  int insert(Kuinlist record);

  /**
   * <pre>
   * 2019年4月17日 zhangl
   * 	根据序列号查询是否有重复的数据
   * </pre>
   *
   * @param xlh
   * @return
   */
  int selectCountByXlh(String xlh);

  /**
   * 根据初始成本价查询，每种车型对应的数据
   *
   * @param params
   * @return
   */
  List<Map<String, Object>> selectByInitCost(Map<String, String> params);

  /**
   * 根据车型编号、入库方式、备注信息，查询该车型入库成本
   * @param params
   * @return
   */
  Map<String, Object> selectPriceByParam(Map<String, Object> params);

  /**
   * 批量执行修改入库成本
   *
   * @param list
   * @return
   */
  int batchUpdate(List<Map<String, Object>> list);

  /**
   * 批量执行修改合同入库成本
   * @param list
   * @return
   */
  int batchUpdateCost(List<Map<String, Object>> list);

  /**
   * 根据id查询（未删除的）
   * @param ord
   * @return
   */
  Kuinlist selectByPk(Integer ord);

}