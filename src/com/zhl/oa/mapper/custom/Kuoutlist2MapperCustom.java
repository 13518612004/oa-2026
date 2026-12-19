package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.Kuoutlist2Custom;
import com.zhl.oa.model.PageModel;

import java.util.List;
import java.util.Map;

public interface Kuoutlist2MapperCustom {

  /**
   * 查询出库明细
   * @param kuoutlist2Custom
   * @return
   */
  List<Map<String, Object>> selectKuoutDetail(Kuoutlist2Custom kuoutlist2Custom);

  /**
   * 查询出库明细分页
   * @param kuoutlist2Custom
   * @return
   */
  PageModel selectKuoutDetailPageModel(Kuoutlist2Custom kuoutlist2Custom);

  /**
   * 根据合同号查询出库信息
   * @param xlh
   * @return
   */
  List<Kuoutlist2Custom> selectKuoutByXlh(String xlh);

  /**
   * 查询日提车
   * @param kuoutlist2Custom
   * @return
   */
  List<Kuoutlist2Custom> selectDaylyTc(Kuoutlist2Custom kuoutlist2Custom);

  /**
   * 月度提车车型
   * @param kuoutlist2Custom
   * @return
   */
  List<Kuoutlist2Custom> selectTcType(Kuoutlist2Custom kuoutlist2Custom);

  /**
   * 查询日提车车型
   * @param kuoutlist2Custom
   * @return
   */
  List<Kuoutlist2Custom> selectTcDaily(Kuoutlist2Custom kuoutlist2Custom);

  /**
   *
   * @param kuoutlist2Custom
   * @return
   */
  List<Kuoutlist2Custom> selectTcDailyArea(Kuoutlist2Custom kuoutlist2Custom);

  /**
   * 查询月度区域提车
   * @param kuoutlist2Custom
   * @return
   */
  List<Kuoutlist2Custom> selectTcMonthlyArea(Kuoutlist2Custom kuoutlist2Custom);

  /**
   * 查询库存车型
   * @param kuoutlist2Custom
   * @return
   */
  List<Kuoutlist2Custom> selectKuType(Kuoutlist2Custom kuoutlist2Custom);
}
