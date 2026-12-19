
// ~ Package Declaration
// ==================================================

package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.zhl.oa.mapper.*;
import com.zhl.oa.mapper.custom.*;
import com.zhl.oa.model.*;
import com.zhl.oa.service.SalesService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;

import java.math.BigDecimal;
import java.util.*;

// ~ Comments
// ==================================================

/**
 * 销售.
 *
 * <pre>
 * 历史纪录：
 * 2019年5月21日 张龙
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
 *         </pre>
 * @version $Rev$
 * <p>
 * <p/>
 * $Id$
 */
public class SalesServiceImpl implements SalesService {

  // ~ Static Fields
  // ==================================================
  private SdSalesMapper sdSalesMapper;
  private SdSalesMapperCustom sdSalesMapperCustom;
  private SdContractMapperCustom sdContractMapperCustom;
  private SdContractMapper sdContractMapper;
  private SdTcMapper sdTcMapper;
  private SdTcMapperCustom sdTcMapperCustom;
  private SdSalesSalaryMapperCustom sdSalesSalaryMapperCustom;
  private SortonehyMapperCustom sortonehyMapperCustom;
  private SdSalesSalaryMapper sdSalesSalaryMapper;
  private SdSalesJsdetailMapper sdSalesJsdetailMapper;
  private SdSalesJsdetailMapperCustom sdSalesJsdetailMapperCustom;
  private SdSalerIncomeMapperCustom sdSalerIncomeMapperCustom;
  private SdSalerIncomeMapper sdSalerIncomeMapper;
  private SdSalesOplogMapper sdSalesOplogMapper;

  private String message = "";

  // ~ Fields
  // ==================================================

  // ~ Constructors
  // ==================================================

  // ~ Methods
  // ==================================================


  public SdSalesOplogMapper getSdSalesOplogMapper() {
    return sdSalesOplogMapper;
  }

  public void setSdSalesOplogMapper(SdSalesOplogMapper sdSalesOplogMapper) {
    this.sdSalesOplogMapper = sdSalesOplogMapper;
  }

  public SdSalerIncomeMapper getSdSalerIncomeMapper() {
    return sdSalerIncomeMapper;
  }

  public void setSdSalerIncomeMapper(SdSalerIncomeMapper sdSalerIncomeMapper) {
    this.sdSalerIncomeMapper = sdSalerIncomeMapper;
  }

  public SdSalerIncomeMapperCustom getSdSalerIncomeMapperCustom() {
    return sdSalerIncomeMapperCustom;
  }

  public void setSdSalerIncomeMapperCustom(SdSalerIncomeMapperCustom sdSalerIncomeMapperCustom) {
    this.sdSalerIncomeMapperCustom = sdSalerIncomeMapperCustom;
  }

  public SdSalesJsdetailMapperCustom getSdSalesJsdetailMapperCustom() {
    return sdSalesJsdetailMapperCustom;
  }

  public void setSdSalesJsdetailMapperCustom(SdSalesJsdetailMapperCustom sdSalesJsdetailMapperCustom) {
    this.sdSalesJsdetailMapperCustom = sdSalesJsdetailMapperCustom;
  }

  public SdSalesJsdetailMapper getSdSalesJsdetailMapper() {
    return sdSalesJsdetailMapper;
  }

  public void setSdSalesJsdetailMapper(SdSalesJsdetailMapper sdSalesJsdetailMapper) {
    this.sdSalesJsdetailMapper = sdSalesJsdetailMapper;
  }

  /**
   * @return 传回 sortonehyMapperCustom。
   */
  public SortonehyMapperCustom getSortonehyMapperCustom() {

    return sortonehyMapperCustom;
  }

  /**
   * @return 传回 sdSalesSalaryMapper。
   */
  public SdSalesSalaryMapper getSdSalesSalaryMapper() {

    return sdSalesSalaryMapper;
  }

  /**
   * @param sdSalesSalaryMapper 要设定的 sdSalesSalaryMapper。
   */
  public void setSdSalesSalaryMapper(SdSalesSalaryMapper sdSalesSalaryMapper) {

    this.sdSalesSalaryMapper = sdSalesSalaryMapper;
  }

  /**
   * @param sortonehyMapperCustom 要设定的 sortonehyMapperCustom。
   */
  public void setSortonehyMapperCustom(SortonehyMapperCustom sortonehyMapperCustom) {

    this.sortonehyMapperCustom = sortonehyMapperCustom;
  }

  /**
   * @return 传回 sdTcMapper。
   */
  public SdTcMapper getSdTcMapper() {

    return sdTcMapper;
  }

  /**
   * @return 传回 sdSalesSalaryMapperCustom。
   */
  public SdSalesSalaryMapperCustom getSdSalesSalaryMapperCustom() {

    return sdSalesSalaryMapperCustom;
  }

  /**
   * @param sdSalesSalaryMapperCustom 要设定的 sdSalesSalaryMapperCustom。
   */
  public void setSdSalesSalaryMapperCustom(SdSalesSalaryMapperCustom sdSalesSalaryMapperCustom) {

    this.sdSalesSalaryMapperCustom = sdSalesSalaryMapperCustom;
  }

  /**
   * @return 传回 sdSalesMapper。
   */
  public SdSalesMapper getSdSalesMapper() {

    return sdSalesMapper;
  }

  /**
   * @param sdSalesMapper 要设定的 sdSalesMapper。
   */
  public void setSdSalesMapper(SdSalesMapper sdSalesMapper) {

    this.sdSalesMapper = sdSalesMapper;
  }

  /**
   * @return 传回 sdTcMapperCustom。
   */
  public SdTcMapperCustom getSdTcMapperCustom() {

    return sdTcMapperCustom;
  }

  /**
   * @param sdTcMapperCustom 要设定的 sdTcMapperCustom。
   */
  public void setSdTcMapperCustom(SdTcMapperCustom sdTcMapperCustom) {

    this.sdTcMapperCustom = sdTcMapperCustom;
  }

  /**
   * @param sdTcMapper 要设定的 sdTcMapper。
   */
  public void setSdTcMapper(SdTcMapper sdTcMapper) {

    this.sdTcMapper = sdTcMapper;
  }

  /**
   * @return 传回 sdContractMapper。
   */
  public SdContractMapper getSdContractMapper() {

    return sdContractMapper;
  }

  /**
   * @param sdContractMapper 要设定的 sdContractMapper。
   */
  public void setSdContractMapper(SdContractMapper sdContractMapper) {

    this.sdContractMapper = sdContractMapper;
  }

  /**
   * @return 传回 sdSalesMapperCustom。
   */
  public SdSalesMapperCustom getSdSalesMapperCustom() {

    return sdSalesMapperCustom;
  }

  /**
   * @return 传回 sdContractMapperCustom。
   */
  public SdContractMapperCustom getSdContractMapperCustom() {

    return sdContractMapperCustom;
  }

  /**
   * @param sdContractMapperCustom 要设定的 sdContractMapperCustom。
   */
  public void setSdContractMapperCustom(SdContractMapperCustom sdContractMapperCustom) {

    this.sdContractMapperCustom = sdContractMapperCustom;
  }

  /**
   * @param sdSalesMapperCustom 要设定的 sdSalesMapperCustom。
   */
  public void setSdSalesMapperCustom(SdSalesMapperCustom sdSalesMapperCustom) {

    this.sdSalesMapperCustom = sdSalesMapperCustom;
  }

  /*
   * 2019年5月21日 zhangl
   *
   * @see com.zhl.oa.service.SalesService#createSalesTask(com.zhl.oa.model.SdSales)
   */
  public String createSalesTask(SdSales sdSales) {

    try {
      if (this.getSdSalesMapperCustom().checkExist(sdSales) == 0) {
        /* 删除市场系数 230402更新
        sdSales.setDel(CodeUtil.UN_DEL);
        String qy = "QY" + CodeUtil.POINT + sdSales.getYearMonth() + CodeUtil.POINT + sdSales.getArea();
        // 根据状态、合同年月获取新旧车系数值
        String quotiety = PropUtil.getString(qy);
        if (null == quotiety) {
          return PropUtil.getMsg("M018"); // 【市场】系数不存在，请联系系统管理员添加！
        }
        sdSales.setQuotiety(Double.valueOf(quotiety));*/

        // 新增提车率230402（0:否 1：是）
        sdSales.setRate(CodeUtil.ZERO);
        sdSales.setDel(CodeUtil.ONE);
        sdSales.setWcTotal(CodeUtil.D_ZERO);
        sdSales.setKuout(CodeUtil.D_ZERO);
        sdSales.setTotal(CodeUtil.D_ZERO);

        this.sdSalesMapper.insertSelective(sdSales);
        message = PropUtil.getMsg("M001");
      } else {
        message = PropUtil.getMsg("M014", sdSales.getYearMonth());
      }
    } catch (Exception e) {
      message = OaUtil.rollBack(e);
    }
    return message;
  }

  /*
   * 2019年5月22日 zhangl
   *
   * @see com.zhl.oa.service.SalesService#getSdSalesCustom(com.zhl.oa.model.SdSalesCustom)
   */
  public List<SdSalesCustom> getSdSalesCustom(SdSalesCustom sdSalesCustom) {
    sdSalesCustom.setDel(CodeUtil.ONE); // 20220209 add
    List<SdSalesCustom> salesList = this.sdSalesMapperCustom.selectSalesCustom(sdSalesCustom);

    for (SdSalesCustom sales : salesList) {

      SdContractCustom sdContractCustom = new SdContractCustom();
      sdContractCustom.setYearMonth(sales.getYearMonth()); // 销售年月
      sdContractCustom.setArea(sales.getArea()); // 销售区域
      sdContractCustom.setSalesStatus(null);
      sdContractCustom.setTcStatus(null);

      // 查询完成量（不包含单车） -- 含单车20210722update
      int contCount = this.getSdContractMapperCustom().selectMonthAreaConts(sdContractCustom);
      // 任务完成量
      sales.setContCount(contCount * 1.0);

      // 下单量
      sdContractCustom.setSalesStatus(CodeUtil.ZERO); // 已售（非样车）
      sdContractCustom.setTcStatus(CodeUtil.ZERO); // 未调车
      sdContractCustom.setContractNo(this.yearMonthToContractHead(sdContractCustom.getYearMonth())); // 20210722 add
      int xdCount = this.getSdContractMapperCustom().selectMonthAreaXdConts(sdContractCustom);
      sales.setXdCount(xdCount);
      // sales.setContDegree(NumUtil.double2(1.0 * contCount / sales.getTaskTotal())); // 任务完成率

      if (contCount > 0) {
        // 只查询已售的车提车数
        // sdContractCustom.setSalesStatus(CodeUtil.ZERO);
        sales.setKuoutCount(this.getSdContractMapperCustom().selectKuoutConts(sdContractCustom));
        // sales.setKuoutDegree(NumUtil.double2(1.0 * kuoutCount / contCount));
      }

      // 查询样车
      sdContractCustom.setSalesStatus(CodeUtil.ONE); // 样车
      sdContractCustom.setTcStatus(CodeUtil.ZERO); // 未调车
      // 计算合同年月
      sdContractCustom.setYearMonth(this.yearMonthToContractHead(sdContractCustom.getYearMonth()));

      // 未调车样车量
      int unTcCount = this.getSdContractMapperCustom().selectYcCountByAreaYearMonth(sdContractCustom);

      SdTc sdTc = new SdTc();
      sdTc.setOldArea(sdContractCustom.getArea());
      sdTc.setContractNo(this.yearMonthToContractHead(sdContractCustom.getYearMonth()));

      // 已经调出的样车数量
      // TODO:需要调整sql select count(*) from sd_tc t left join sd_contract c on c.contract_no = t.contract_no where
      // c.sales_status = 1 and t.contract_no like '%1910%' and old_area = 1139 and t.del = 1
//			int tcCount = this.getSdTcMapperCustom().selectCountYcTiaoIn(sdTc); // TODO
      sales.setYcCount(unTcCount); //  + tcCount

      sdTc.setNewArea(sales.getArea());
      sdTc.setNewYearMonth(sales.getYearMonth());
      sdTc.setOldArea(sales.getArea());
      sdTc.setOldYearMonth(sales.getYearMonth());
      // 调入数量
      sales.setTiaoInCount(this.getSdTcMapperCustom().selectCountTiaoIn(sdTc));
      // 调出数量
      sales.setTiaoOutCount(this.getSdTcMapperCustom().selectCountTiaoOut(sdTc));
    }

    return salesList;
  }

  /**
   * <pre>
   * 2019年6月12日 zhangl
   * 	将字符串转换2019-05转为1905
   * 		修改为：将字符串2019-05转换为201905
   * </pre>
   *
   * @param yearMonth
   * @return
   */
  private String yearMonthToContractHead(String yearMonth) {

//		return StringUtils.right(yearMonth, 5).replace("-", "");
    return yearMonth.replace("-", "");
  }

  /*
   * 2019年5月27日 zhangl
   *
   * @see com.zhl.oa.service.SalesService#getContractTC(java.lang.String)
   */
  public Map<String, Object> getContractTC(String contractNo) {

    List<SdContractCustom> list = getSdContractMapperCustom().selectForTC(contractNo);
    Map<String, Object> map = new HashMap<String, Object>();
    if (list.size() == 0) {
      // 该数据不存在！
      map.put("message", PropUtil.getMsg("M011", contractNo));
    } else {

      // 返回有库存的数据
      for (int i = 0; i < list.size(); i++) {
        SdContractCustom contractCustom2 = list.get(i);
        map.remove("message");

        // 已经调过的无法再次调车
        if (contractCustom2.getTcStatus() == CodeUtil.ONE) {
          // 【{0}】车辆已经调过，无法重复调车！
          map.put("message", PropUtil.getMsg("M015", contractNo));
          continue;
        }
        // 未入库的，直接返回数据
        else if (contractCustom2.getKuin() == CodeUtil.ZERO) {
          map.put("contractCustom", contractCustom2);
          continue;
        }
        // 已经入库的，
        else if (contractCustom2.getKuin() == CodeUtil.ONE) {
          // TODO:暂时开放提车也可以调车
          map.put("contractCustom", contractCustom2);
          continue;
//					if (contractCustom2.getNum2() > 0) {
//						map.put("contractCustom", contractCustom2);
//						continue;
//					}
//					else {
//						// 【{0}】车辆已经出库，无法调车！
//						map.put("message", PropUtil.getMsg("M016", contractNo));
//					}

// TODO:	暂时开放提车也可以调车
        }
      }
    }

    return map;
  }

  /*
   * 2019年5月28日 zhangl
   *
   * @see com.zhl.oa.service.SalesService#createTiaoche(com.zhl.oa.model.SdContractCustom)
   */
  public String createTiaoche(SdContractCustom contractCustom) {

    try {
      SdContract sdContract = this.getSdContractMapper().selectByPrimaryKey(contractCustom.getId());

      if (sdContract == null) {

        // 该数据不存在！
        this.message = PropUtil.getMsg("M011");
      } else {

        SdSales sdSales = new SdSales();
        sdSales.setArea(contractCustom.getArea());
        sdSales.setYearMonth(contractCustom.getYearMonth());

        // 验证要转入的区域和销售年月有任务计划数据
        if (this.getSdSalesMapperCustom().checkExist(sdSales) > 0) {

          // 新建调车
          SdTc tc = new SdTc();
          tc.setContractId(sdContract.getId());
          tc.setContractNo(sdContract.getContractNo());
          tc.setOldArea(sdContract.getArea());
          tc.setOldYearMonth(sdContract.getYearMonth());
          tc.setNewArea(contractCustom.getArea());
          tc.setNewYearMonth(contractCustom.getYearMonth());
          tc.setDel(CodeUtil.UN_DEL);
          tc.setRemark(contractCustom.getRemark());
          tc.setCreateUid(contractCustom.getUpdateUid());
          tc.setCreateDate(new Date());
          this.sdTcMapper.insertSelective(tc);

          // 修改合同生效年月和调车状态为“已调车”
          sdContract.setTcStatus(CodeUtil.ONE);
          sdContract.setArea(contractCustom.getArea());
          sdContract.setYearMonth(contractCustom.getYearMonth());
          sdContract.setUpdateDate(new Date());
          sdContract.setUpdateUid(contractCustom.getUpdateUid());
          this.sdContractMapper.updateByPrimaryKeySelective(sdContract);
          // 车辆调入【{0}】【{1}】成功！
          message = PropUtil.getMsg("M013", contractCustom.getAreaName(), contractCustom.getYearMonth());
        } else {
          // 【{0}】、【{1}】在销售任务中不存在！请添加销售任务！
          message = PropUtil.getMsg("M012", contractCustom.getAreaName(), contractCustom.getYearMonth());
        }
      }
    } catch (Exception e) {
      message = OaUtil.rollBack(e);
    }
    return message;
  }

  /*
   * 2019年6月16日 zhangl
   *
   * @see com.zhl.oa.service.SalesService#getSalesSalaries(java.lang.String)
   */
  public List<SdSalesSalaryCustom> getSalesSalaries(String yearMonth) {

    return this.sdSalesSalaryMapperCustom.selectByYearMonth(yearMonth);
  }

  /*
   * 2019年6月20日 zhangl
   *
   * @see com.zhl.oa.service.SalesService#createCalcSalesSalary(java.lang.String, int)
   */
  public String createCalcSalesSalary(String yearMonth, int userId) {

    // 查看该年月的销售提成是否核算
    if (this.sdSalesSalaryMapperCustom.selectCountCalc(yearMonth) > 0) {
      // 【{0}】该时间段提成已存在！
      return PropUtil.getMsg("M020", yearMonth);
    }

    Sortonehy sortone = new Sortonehy();
    sortone.setGate2(CodeUtil.XSDQ); // 销售区域标识
    sortone.setColor(CodeUtil.Y); // 核算提成区域标识
    List<Sortonehy> sortList = this.getSortonehyMapperCustom().selectByParam(sortone);
    LogUtil.debug("内销区域个数>>>" + sortList.size());

    try {

      // 查询内销销售区域
      for (Sortonehy sortonehy : sortList) {

        SdSalesCustom sales = new SdSalesCustom();
        sales.setArea(sortonehy.getOrd()); // 销售区域id
        sales.setUpDegree(CodeUtil.ONE_HUNDRED); // 结算率上限（100）
        sales.setDownDegree(CodeUtil.MINUS_ONE); // 结算率下限（-1）
        sales.setDel(CodeUtil.UN_DEL); // 未删除
        sales.setEndYearMonth(yearMonth); // 截止结算年月

        // 查询销售区域中未核算完成的数据
        List<SdSalesCustom> salesList = this.sdSalesMapperCustom.selectSalesCustom(sales);

        SdSalesSalary salary = new SdSalesSalary();
        salary.setMoney(new BigDecimal(0));

        // 计算该区域某个销售年月提成
//        this.calcSalary(salesList, salary, userId, sales.getEndYearMonth());

        // 结算总提成
        LogUtil.debug("结算总提成>>>" + salary.getMoney());

        // 核算提成>0时，修改数据库内容
        /*
         * if (salary.getMoney().compareTo(new BigDecimal(0)) == 1) {
         *
         * // 结算年月 salary.setYearMonth(sales.getEndYearMonth()); salary.setDel(CodeUtil.UN_DEL);
         * salary.setCreateUid(userId); salary.setCreateDate(new Date());
         * salary.setMoney(this.getIntegerDecimal(salary.getMoney().doubleValue()));
         *
         * this.getSdSalesSalaryMapper().insertSelective(salary); }
         */
      }
      // 截止到【{0}】的销售提成核算成功！
      message = PropUtil.getMsg("M019", yearMonth);
    } catch (Exception e) {
      message = OaUtil.rollBack(e);
    }
    return message;
  }

  /**
   * <pre>
   * 2019年7月14日 zhangl
   * 	获取整数提成
   * </pre>
   *
   * @param money
   * @return
   */
  private BigDecimal getIntegerDecimal(double money) {

    BigDecimal bigDecimal = new BigDecimal(money);
    double integer = bigDecimal.setScale(0, BigDecimal.ROUND_HALF_UP).doubleValue();
    return new BigDecimal(integer);
  }
  // TODO:MAIN
//	public static void main(String[] args) {
//
//		BigDecimal b = new BigDecimal(13484.599999999999636);
//		double a = b.setScale(0, BigDecimal.ROUND_HALF_UP).doubleValue();
//		System.out.println(b.toBigInteger());
//		System.out.println(a);
//		
//		double d = 0.0;
//		for (int i = 50; i<=63;i++) {
//			double c = i/50.0;
//			System.out.println("第"+ i +"--"+c);
//			d += c;
//		}
//		double f = 63.3/ 50;
//		 d += f;
//		System.out.println(f);
//		System.out.println("总计："+d);
//	}

  /**
   * <pre>
   * 2019年6月20日 zhangl
   * 	计算该区域某个销售年月提成
   * </pre>
   *
   * @param salesList
   * @param salary
   * @param userId
   * @param endYearMonth
   * @return
   */
//  private void calcSalary(List<SdSalesCustom> salesList, SdSalesSalary salary, int userId, String endYearMonth) {
//
//    // 循环谋个区域、年月提成
//    for (SdSalesCustom sales1 : salesList) {
//
//      LogUtil.debug(sales1.getAreaName() + "--" + sales1.getYearMonth());
//      LogUtil.debug("sales1 id >>" + sales1.getId());
//
//      SdContractCustom qContractCustom = new SdContractCustom();
//      qContractCustom.setArea(sales1.getArea()); // 销售区域
//      qContractCustom.setYearMonth(sales1.getYearMonth()); // 销售年月
//      qContractCustom.setNotD(SdContractCustom.NOT_D); // 不包含单车
//
//      // 查询下单的合同信息(不包含单车)
//      List<SdContractCustom> totalConList = this.getSdContractMapperCustom().selectByAreaDate(qContractCustom);
//
//      // 合同下单量
//      int contTotal = totalConList.size();
//
//      // 如果完成总量大于0，则查询出库数量
//      if (contTotal > 0) {
//
//        // 截止到选择年月的固定某一天
//        qContractCustom.setCalcDate(this.getLastCalcDate(endYearMonth));
//
//        // 出库量
//        int kuoutCont = this.getSdContractMapperCustom().selectKuoutConts(qContractCustom);
//
//        // 提车率
//        float tcRate = (float) (kuoutCont * 1.0 / contTotal * 100);
//
//        // 提车率大于等于85%时，开始核算
//        if (tcRate >= 85) {
//
//          // 有效合同折算量
//          double calcTotal = this.getCalcTotal(totalConList);
//
//          // 实际完成率(实际折算量/任务量)
//          double R = calcTotal / sales1.getTaskTotal() * 100;
//
//          // 初始结算提成
//          double money = 0.0;
//
//          // 核算系数
//          double rate = this.getRate(R);
//
//          // 第一次核算
//          if ((sales1.getDegree() == 0) && (tcRate != 100)) {
//
//            sales1.setCalcTotal1(calcTotal); // 计算量
//            sales1.setContTotal1(contTotal); // 完成量
//            sales1.setRate1(rate); // 核算系数
//
//            // 完成率低于60%不合算（结算率为-1）
//            if (rate == 0.0) {
//
//              sales1.setDegree((double) -1); // 负数为不结算
//              sales1.setMoney1(new BigDecimal(0)); // 核算提成为0
//              sales1.setJs1Uid(userId);
//              sales1.setJs1Date(new Date());
//
//              this.getSdSalesMapper().updateByPrimaryKeySelective(sales1);
//              LogUtil.debug("第一次核算，完成率低于60%!!!");
//            }
//
//            // 完成率高于60%合算
//            else {
//              /**
//               * 核算提成： 1、rate=1.0及以下的按照系数核算 2、rate=2.0时，超出1.0的单台核算
//               */
//              // 折算量*系数
//              BigDecimal calcRateCount = this.calcRateCount(rate, sales1.getTaskTotal(), calcTotal);
//
//              money = this.calcMoney(calcRateCount.doubleValue(), sales1.getQuotiety()) * PropUtil.getDouble("TC.BL"); // 提成比例;85%;
//              LogUtil.debug("结算提成》》" + money);
//
//              sales1.setCalcRateCount1(calcRateCount.doubleValue()); // 折算量*计算率
//              sales1.setMoney1(this.getIntegerDecimal(money)); // 销售提成
//              sales1.setKuout1(kuoutCont); // 提车量
//              sales1.setDegree(PropUtil.getDouble("TC.BL") * 100); // 第一次结算85%
//              sales1.setJs1Uid(userId);
//              sales1.setJs1Date(new Date());
//
//              LogUtil.debug("getId >>" + sales1.getId());
//              LogUtil.debug("getArea >>" + sales1.getArea());
//              LogUtil.debug("getYearMonth >>" + sales1.getYearMonth());
//              LogUtil.debug("getTaskTotal >>" + sales1.getTaskTotal());
//              LogUtil.debug("getContTotal1 >>" + sales1.getContTotal1());
//              LogUtil.debug("getCalcTotal1 >>" + sales1.getCalcTotal1());
//              LogUtil.debug("getRate1 >>" + sales1.getRate1());
//              LogUtil.debug("getMoney1 >>" + sales1.getMoney1());
//              LogUtil.debug("getCalcRateCount1 >>" + sales1.getCalcRateCount1());
//              LogUtil.debug("getKuout1 >>" + sales1.getKuout1());
//              LogUtil.debug("getContTotal2 >>" + sales1.getContTotal2());
//              LogUtil.debug("getCalcTotal2 >>" + sales1.getCalcTotal2());
//              LogUtil.debug("getRate2 >>" + sales1.getRate2());
//              LogUtil.debug("getMoney2 >>" + sales1.getMoney2());
//              LogUtil.debug("getCalcRateCount2 >>" + sales1.getCalcRateCount2());
//              LogUtil.debug("getKuout2 >>" + sales1.getKuout2());
//              LogUtil.debug("getDegree >>" + sales1.getDegree());
//
//              // 修改数据
//              this.getSdSalesMapper().updateByPrimaryKeySelective(sales1);
//              LogUtil.debug("第一次核算，完成率大于60%!!!");
//
//              /*
//               * 准备销售提成表资料 SdSalesSalary salesSalary = new SdSalesSalary(); salesSalary.setArea(sales1.getArea()); // 区域
//               * salesSalary.setMoney(sales1.getMoney1()); // 提成 salesSalary.setYearMonth(sales1.getYearMonth()); //
//               * 销售年月 salesSalary.setCalcDate(qContractCustom.getCalcDate()); // 核算日期
//               * salesSalary.setDel(CodeUtil.UN_DEL); salesSalary.setCreateUid(userId); salesSalary.setCreateDate(new
//               * Date());
//               *
//               * 新增销售提成表 this.getSdSalesSalaryMapper().insertSelective(salesSalary);
//               */
//
//              // 新增销售提成表
//              this.insertSalesSalary(sales1, qContractCustom.getCalcDate(), userId);
//            }
//          }
//
//          // 提车率为100时才核算；有可能第一次核算提车率就为100
//          else if (tcRate == 100.0) {
//
//            // 完成率低于60%不合算
//            if (rate == 0.0) {
//
//              sales1.setDegree((double) -1); // 负数为不结算
//              sales1.setJs1Uid(userId);
//              sales1.setJs1Date(new Date());
//              this.getSdSalesMapper().updateByPrimaryKeySelective(sales1);
//              LogUtil.debug("第一次核算，完成率低于60%!!!");
//            } else {
//
//              BigDecimal calcRateCount = this.calcRateCount(rate, sales1.getTaskTotal(), calcTotal);
//              money = this.calcMoney(calcRateCount.doubleValue(), sales1.getQuotiety()); // 提成比例;100%;
//
//              // 如果第一次核算提车率就完成100%
//              if (sales1.getDegree() == 0) {
//
//                sales1.setContTotal1(contTotal); // 完成量
//                sales1.setCalcTotal1(calcTotal); // 计算量
//                sales1.setCalcRateCount1(calcRateCount.doubleValue()); // 折算量*计算率
//                sales1.setRate1(rate); // 核算系数
//                sales1.setMoney1(new BigDecimal(money)); // 结算提成
//                sales1.setKuout1(kuoutCont); // 提车量
//                sales1.setJs1Uid(userId);
//                sales1.setJs1Date(new Date());
//
//                // 新增销售提成表
//                this.insertSalesSalary(sales1, qContractCustom.getCalcDate(), userId);
//              }
//              // 如果第二次核算
//              else if (sales1.getDegree() > 0) {
//
//                // 本次结算提成=总提成-原来结算提成
//                money = ((new BigDecimal(money)).subtract(sales1.getMoney1())).doubleValue();
//                LogUtil.debug("上次核算提成为：" + sales1.getMoney1());
//
//                sales1.setContTotal2(contTotal); // 完成量
//                sales1.setCalcTotal2(calcTotal); // 计算量
//                sales1.setCalcRateCount2(calcRateCount.doubleValue()); // 折算量*计算率
//                sales1.setRate2(rate); // 核算系数
//                sales1.setMoney2(new BigDecimal(money)); // 结算提成
//                sales1.setKuout2(kuoutCont); // 提车量
//                sales1.setJs2Uid(userId);
//                sales1.setJs2Date(new Date());
//
//                // 准备销售提成表资料（本次核算金额都从money1中取值，所以将money2赋值个money1）
//                sales1.setMoney1(sales1.getMoney2());
//
//                // 新增销售提成表
//                this.insertSalesSalary(sales1, qContractCustom.getCalcDate(), userId);
//
//                // 由于是第二次核算所以清除money1
//                sales1.setMoney1(null);
//              }
//
//              // 结算百分比
//              sales1.setDegree(CodeUtil.ONE_HUNDRED * 1.0);
//
//              // 修改数据
//              this.getSdSalesMapper().updateByPrimaryKeySelective(sales1);
//            }
//          }
//
//          // 上次提成总额
//          LogUtil.debug("上次提成总额>>" + salary.getMoney());
//
//          // 结算提成总和
//          salary.setMoney(salary.getMoney().add(new BigDecimal(money)));
//
//          // 本次计算完成的总额
//          LogUtil.debug("本次计算完成的总额>>" + salary.getMoney());
//        }
//      }
//    }
//  }

  /**
   * <pre>
   * 2019年7月15日 zhangl
   * 	新增销售提成表
   * </pre>
   *
   * @param sales
   * @param calcDate
   * @param userId
   */
  private void insertSalesSalary(SdSalesCustom sales, String calcDate, int userId) {

    // 准备销售提成表资料
    SdSalesSalary salesSalary = new SdSalesSalary();
    salesSalary.setArea(sales.getArea()); // 区域
    salesSalary.setMoney(sales.getMoney1()); // 提成
    salesSalary.setYearMonth(sales.getYearMonth()); // 销售年月
    salesSalary.setCalcDate(calcDate); // 核算日期
    salesSalary.setDel(CodeUtil.UN_DEL);
    salesSalary.setCreateUid(userId);
    salesSalary.setCreateDate(new Date());

    // 新增销售提成表
    this.getSdSalesSalaryMapper().insertSelective(salesSalary);
  }

  /**
   * <pre>
   * 2019年6月24日 zhangl
   * 	获取该年月+读取的天（yyyy-MM-dd）
   * </pre>
   *
   * @param yearMonth
   * @return
   */
  private String getLastCalcDate(String yearMonth) {

    String[] strs = yearMonth.split("-");
    Calendar calendar = Calendar.getInstance();

    calendar.set(Calendar.YEAR, Integer.valueOf(strs[0])); // 传入年份
    calendar.set(Calendar.MONTH, Integer.valueOf(strs[1]) - 1); // 传入月份
    calendar.set(Calendar.DAY_OF_MONTH, PropUtil.getInt("CALC.DAY")); // 配置信息中的月份中的第几天

    return DateUtil.formatDate(calendar.getTime());
  }

  /**
   * <pre>
   * 2019年6月23日 zhangl
   * 	计算销售提成
   * </pre>
   *
   * @param calcRateCount 折算量*折算系数
   * @param quotiety      市场系数
   * @return
   */
  private double calcMoney(double calcRateCount, double quotiety) {

    return Math
            .round(calcRateCount // 折算量*折算系数
                    * quotiety // 市场系数
                    * PropUtil.getInt("XS.DT")); // 单台提成

  }

  /**
   * <pre>
   * 2019年6月23日 zhangl
   * 	折算量*系数
   * </pre>
   *
   * @param rate      计算率
   * @param taskTotal 任务量
   * @param calcTotal 折算量
   * @return
   */
  private BigDecimal calcRateCount(double rate, int taskTotal, double calcTotal) {

    double calcRateCount = 0;

    /**
     * 核算提成： 1、rate=1.0及以下的按照系数核算 2、rate=2.0时，超出1.0的做单台核算
     */
    if (rate <= 1.0) {

      calcRateCount = calcTotal * rate; // 核算系数
    } else if (rate == 2.0) {

      calcRateCount = this.getSumCalc(calcTotal, taskTotal);
    }

    return this.getOneDecimal(calcRateCount);
  }

  /**
   * <pre>
   * 2019年6月19日 zhangl
   * 	计算折算量超过任务量的总计算数
   * 	每超出一台计算一次，不足一台的按实际数计算
   * </pre>
   *
   * @param calcTotal 折算量
   * @param taskTotal 任务量
   * @return
   */
  private double getSumCalc(double calcTotal, int taskTotal) {

    double sumCalc = taskTotal;
    int calc = taskTotal;

    while (calc < calcTotal) {
      calc++;
      double a = ((calc > calcTotal) ? calcTotal : calc) / taskTotal;
      LogUtil.debug("a>>" + a);
      sumCalc += ((a > 2) ? 2 : a);
    }
    LogUtil.debug("超任务核算：" + sumCalc);
    return sumCalc;
  }

  /**
   * <pre>
   * 2019年6月19日 zhangl
   *
   * 通过实际完成率R来获取核算系数
   * 	1、R<60%,不做核算
   * 	2、60%<=R<80%,系数为0.6
   *  3、80%<=R<100%，系数为0.8
   *  4、R=100%，系数为1
   *  5、R>100%，超出部分每超出一台单独核算，但最大系数为2
   *
   * </pre>
   *
   * @param R
   * @return
   */
  private double getRate(double R) {

    double rate = 0.0;
    if (R >= 60 && R < 80) {
      rate = 0.6;
    } else if (R >= 80 && R < 100) {
      rate = 0.8;
    } else if (R == 100) {
      rate = 1;
    } else if (R > 100) {
      rate = 2; // 作为>1的标识
    }
    return rate;
  }

  /**
   * <pre>
   * 2019年6月18日 zhangl
   * 	计算实际完成量（折算）
   * </pre>
   *
   * @param totalConList
   * @return
   */
  private double getCalcTotal(List<SdContractCustom> totalConList) {

    double calcCont = 0.0;
    for (SdContractCustom contract : totalConList) {

      LogUtil.debug("合同号:" + contract.getContractNo());
      LogUtil.debug("getTransNum:" + contract.getTransNum());
      LogUtil.debug("getSalesTypeNum:" + contract.getSalesTypeNum());

      // 新旧系数*零售/团购/转介绍
      calcCont += contract.getTransNum() * contract.getSalesTypeNum();
      LogUtil
              .debug("contract.getTransNum() >>"
                      + contract.getTransNum()
                      + "contract.getSalesTypeNum() >>"
                      + contract.getSalesTypeNum());
      LogUtil.debug("核算数量递增 >>" + calcCont);
    }
    LogUtil.debug("原始核算量：>>" + calcCont);

    BigDecimal bd = new BigDecimal(calcCont);
    // TODO:需要清除
    calcCont = bd.setScale(1, BigDecimal.ROUND_HALF_UP).doubleValue();
    LogUtil.debug("转换完后核算量：>>" + calcCont);
    return bd.setScale(1, BigDecimal.ROUND_HALF_UP).doubleValue();
  }

  /**
   * <pre>
   * 2019年6月20日 zhangl
   * 	获取一位小数的(BigDecimal)
   * </pre>
   *
   * @param money
   * @return
   */
  private BigDecimal getOneDecimal(double money) {

    BigDecimal bd = new BigDecimal(money);
    return bd.setScale(1, BigDecimal.ROUND_HALF_UP);
  }

  /*
   * 2019年6月23日 zhangl
   *
   * @see com.zhl.oa.service.SalesService#getSalesDetail(SdSalesCustom)
   */
  public Map<String, Object> getSalesDetail(SdSalesCustom salesCustom) {

    Map<String, Object> map = new HashMap<String, Object>();
    LogUtil.debug("sql>>>>>>>>>>>>>-" + salesCustom.getCalcDate() + "-");
    salesCustom.setCalcDate(this.getCalcSql(salesCustom.getCalcDate()));

    LogUtil.debug("sql>>>>>>>>>>>>>" + salesCustom.getCalcDate());

    List<SdSalesCustom> selectCalcDetail = this.getSdSalesMapperCustom().selectCalcDetail(salesCustom);

    List<Map<String, Object>> listDetail = new ArrayList<Map<String, Object>>();

    BigDecimal totalMoney = new BigDecimal(0);

    for (SdSalesCustom sales : selectCalcDetail) {

      Map<String, Object> salesMap = new HashMap<String, Object>();

      if (sales.getDegree() == 85) {

        salesMap.put("contTotal", sales.getContTotal1()); // 完成量
        salesMap.put("calcTotal", sales.getCalcTotal1()); // 折标数
        salesMap.put("kuout", sales.getKuout1()); // 提车量
        salesMap.put("money", sales.getMoney1()); // 本期提成
        salesMap.put("clacDate", sales.getJs1Date()); // 核算日期
      } else if (sales.getDegree() == 100) {

        salesMap.put("contTotal", sales.getContTotal2()); // 完成量
        salesMap.put("calcTotal", sales.getCalcTotal2()); // 折标数
        salesMap.put("kuout", sales.getKuout2()); // 提车量
        salesMap.put("money", sales.getMoney2()); // 本期提成
        salesMap.put("lastMoney", sales.getMoney1()); // 上期提成
        salesMap.put("clacDate", sales.getJs2Date()); // 核算日期
      }

      salesMap.put("taskTotal", sales.getTaskTotal()); // 任务量
      salesMap.put("areaName", sales.getAreaName()); // 销售区域
      salesMap.put("quotiety", sales.getQuotiety()); // 市场系数
      salesMap.put("yearMonth", sales.getYearMonth()); // 销售年月
      salesMap.put("degree", sales.getDegree()); // 核算比例
      // 完成率
      salesMap
              .put("compRate",
                      this.getOneDecimal(((Double) salesMap.get("calcTotal")) / ((int) salesMap.get("taskTotal") * 1.0) * 100));

      LogUtil.debug("compRate>>>>" + salesMap.get("compRate"));
      LogUtil.debug("compRate>>>>" + ((Double) salesMap.get("calcTotal")) / ((int) salesMap.get("taskTotal") * 1.0));

      listDetail.add(salesMap);

      LogUtil.debug("clacDate >>>" + salesMap.get("clacDate"));
      LogUtil.debug("degree >>>" + salesMap.get("degree"));

      totalMoney = totalMoney.add((BigDecimal) salesMap.get("money"));
    }

    map.put("listDetail", listDetail);
    map.put("totalMoney", totalMoney);

    return map;
  }

  /**
   * <pre>
   * 2019年6月25日 zhangl
   * 	根据核算日期(sql中传参不识别)
   * </pre>
   *
   * @param calcDate
   * @return
   */
  private String getCalcSql(String calcDate) {

    return "(convert(nvarchar(100), js1_date, 23) = '"
            + calcDate
            + "' OR convert(nvarchar(100), js2_date, 23) = '"
            + calcDate
            + "')";
  }

  /*
   * 2019年6月29日 zhangl
   *
   * @see com.zhl.oa.service.SalesService#getStocks(com.zhl.oa.model.SdContractCustom)
   */
  public Map<String, Object> getStocks(SdContractCustom contractCustom) {

    // 查询销售区域
//		List<Sortonehy> areas = this.getSortonehyMapperCustom().selectByGate2(CodeUtil.SORT_DQ);
    List<Sortonehy> areas = this.getSortonehyMapperCustom().selectAreaForKucun();
    Map<String, Object> stockMap = new HashMap<String, Object>();

    List<Map<String, Object>> listMap = new ArrayList<Map<String, Object>>();
    // 总计
    int sumTotal = 0;

    // 用于echart
//    ArrayList<String> areaList = new ArrayList<String>();
    JSONArray areaList = new JSONArray();
    JSONArray sumList = new JSONArray();
    JSONArray pieList = new JSONArray();
//    ArrayList<Integer> sumList = new ArrayList<Integer>();
//    List<Map<String, Object>> pieList = new ArrayList<Map<String, Object>>();


    for (Sortonehy area : areas) {

      // 根据销售区域查询不同时间段内的库存数
      contractCustom.setArea(area.getOrd());
      List<SdContractCustom> stockList = this.getSdContractMapperCustom().selectStockList(contractCustom);
      int stockSize = stockList.size();

      if (stockSize > 0) {

        // 用于echart
        areaList.add(area.getSort1());
        sumList.add(stockSize);

        Map<String, Object> map = new HashMap<String, Object>();

        // ≤7天
        int stock1 = 0;
        // 8-20天
        int stock2 = 0;
        // 21-30天
        int stock3 = 0;
        // 31-60天
        int stock4 = 0;
        // 60天以上
        int stock5 = 0;

        for (SdContractCustom conCustom : stockList) {

          if (conCustom.getDayCount() <= 7) {
            stock1++;
          } else if (conCustom.getDayCount() >= 8 && conCustom.getDayCount() <= 20) {
            stock2++;
          } else if (conCustom.getDayCount() >= 21 && conCustom.getDayCount() <= 30) {
            stock3++;
          } else if (conCustom.getDayCount() >= 31 && conCustom.getDayCount() <= 60) {
            stock4++;
          } else if (conCustom.getDayCount() > 60) {
            stock5++;
          }
        }

        map.put("area", area.getOrd());
        map.put("areaName", area.getSort1());
        map.put("stock1", stock1);
        map.put("stock2", stock2);
        map.put("stock3", stock3);
        map.put("stock4", stock4);
        map.put("stock5", stock5);
        map.put("sumStock", stockSize);
        listMap.add(map);

        sumTotal += stockSize;

        Map<String, Object> data = new HashMap<String, Object>();
        data.put("value", stockSize);
        data.put("name", area.getSort1());
        pieList.add(data);
      }
    }

    stockMap.put("sumTotal", sumTotal);
    stockMap.put("listMap", listMap);

    stockMap.put("areaList", areaList);
//    stockMap.put("sumList", JSONArray.fromObject(sumList).toString());
//    stockMap.put("pieList", JSONArray.fromObject(pieList).toString());
    stockMap.put("sumList", sumList);
    stockMap.put("pieList", pieList);

    System.out.println(stockMap.get("areaList"));
    System.out.println(stockMap.get("sumList"));

    return stockMap;
  }

  /*
   * 2019年11月29日 zhangl
   *
   * @see com.zhl.oa.service.SalesService#getAreaKc(com.zhl.oa.model.SdContractCustom)
   */
  @Override
  public List<SdContractCustom> getAreaKc(SdContractCustom contractCustom) {

    return this.getSdContractMapperCustom().selectAreaKc(contractCustom);
  }

  /**
   * <pre>
   * description: 根据条件查询库存数据
   * author: zhanglong
   * date: 2020/7/24 12:01
   * </pre>
   *
   * @param stockParams 查询条件
   * @return java.util.List<com.zhl.oa.model.StockParams>
   **/
  @Override
  public List<StockParams> getStockByParams(StockParams stockParams) {
    return this.sdContractMapperCustom.selectStockByParams(stockParams);
  }

  /**
   * 查询区域销售数据明细
   * 2021-07-22 add
   *
   * @param sdContractCustom
   * @return Map
   */
  @Override
  public Map<String, Object> querySalesDetail(SdContractCustom sdContractCustom) {

    // 将年月字符串2019-05转换为201905
    sdContractCustom.setContractNo(this.yearMonthToContractHead(sdContractCustom.getYearMonth()));

    Map<String, Object> map = new HashMap<>();
    // 调入量明细
    map.put("listTiaoRu", this.getSdContractMapperCustom().selectTiaoRu(sdContractCustom));
    // 下单量明细
    map.put("listXiaDan", this.getSdContractMapperCustom().selectXiaDan(sdContractCustom));
    // 样车明细
    map.put("listYangChe", this.getSdContractMapperCustom().selectYangChe(sdContractCustom));
    // 调出明细
    map.put("listTiaoChu", this.getSdContractMapperCustom().selectTiaoChu(sdContractCustom));

    return map;
  }

  @Override
  public String queryAllStock(SdContractCustom contractCustom) {
    List<SdContractCustom> sdContractCustoms = this.sdContractMapperCustom.selectAllKucun();
//
//    // 合计数据
//    int hj0 = 0, hj1 = 0, hj2 = 0, hj3 = 0, hj4 = 0, hj5 = 0, hj6 = 0, hj7 = 0, hj8 = 0, hj9 = 0, hj10 = 0;
//    // 业务订单
//    int yw0 = 0, yw1 = 0, yw2 = 0, yw3 = 0, yw4 = 0, yw5 = 0, yw6 = 0, yw7 = 0, yw8 = 0, yw9 = 0, yw10 = 0;
//    // 投降dd
//    int tx0 = 0, tx1 = 0, tx2 = 0, tx3 = 0, tx4 = 0, tx5 = 0, tx6 = 0, tx7 = 0, tx8 = 0, tx9 = 0, tx10 = 0;
//    // 公司库存
//    int gs0 = 0, gs1 = 0, gs2 = 0, gs3 = 0, gs4 = 0, gs5 = 0, gs6 = 0, gs7 = 0, gs8 = 0, gs9 = 0, gs10 = 0;

    List<Map<String, Integer>> data = new ArrayList<>();

    for (int i = 0; i < 11; i++) {
      Map<String, Integer> map = new HashMap<>();
      map.put("hj", 0);
      map.put("yw", 0);
      map.put("tx", 0);
      map.put("gs", 0);
      data.add(map);
    }

    for (SdContractCustom contract : sdContractCustoms) {

      // 7天内
      if (contract.getKl() <= 7) {
        Map<String, Integer> map = data.get(0);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
      // 7-15天
      else if (contract.getKl() > 7 && contract.getKl() <= 15) {
        Map<String, Integer> map = data.get(1);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
      // 15-30天
      // 15-45天 240401 update
      else if (contract.getKl() > 15 && contract.getKl() <= 45) {
        Map<String, Integer> map = data.get(2);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
      // 1-2个月
      else if (contract.getKl() > 46 && contract.getKl() <= 60) {
        Map<String, Integer> map = data.get(3);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
      // 2-3个月
      else if (contract.getKl() > 60 && contract.getKl() <= 90) {
        Map<String, Integer> map = data.get(4);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
      // 3-6个月
      else if (contract.getKl() > 90 && contract.getKl() <= 180) {
        Map<String, Integer> map = data.get(5);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
      // 6-12个月
      else if (contract.getKl() > 180 && contract.getKl() <= 360) {
        Map<String, Integer> map = data.get(6);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
      // 1-1.5年
      else if (contract.getKl() > 360 && contract.getKl() <= 540) {
        Map<String, Integer> map = data.get(7);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
      // 1.5-2年
      else if (contract.getKl() > 540 && contract.getKl() <= 720) {
        Map<String, Integer> map = data.get(8);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
      // 2-2.5年
      else if (contract.getKl() > 720 && contract.getKl() <= 900) {
        Map<String, Integer> map = data.get(9);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
      // 2.5年以上
      else if (contract.getKl() > 900) {
        Map<String, Integer> map = data.get(10);
        this.kulingType(map, contract.getArea(), contract.getGiveup());
      }
    }

//    LogUtil.debug("库存明细：" + JSON.toJSONString(sdContractCustoms));
//    LogUtil.debug("库存数量：" + sdContractCustoms.size());
    LogUtil.debug("分类数据：" + JSON.toJSONString(data));
    LogUtil.debug("分类数据加密：" + OaBs.encode(JSON.toJSONString(data)));


    List<Integer> hjList = new ArrayList<>();
    List<Integer> ywList = new ArrayList<>();
    List<Integer> txList = new ArrayList<>();
    List<Integer> gsList = new ArrayList<>();

    for (Map<String, Integer> map : data
    ) {
      hjList.add(map.get("hj"));
      ywList.add(map.get("yw"));
      txList.add(map.get("tx"));
      gsList.add(map.get("gs"));
    }

    Map<String, Object> mapData = new HashMap<>();
    mapData.put("hjList", hjList);
    mapData.put("ywList", ywList);
    mapData.put("txList", txList);
    mapData.put("gsList", gsList);
    mapData.put("total", sdContractCustoms.size());

    LogUtil.debug("分类数据2：" + mapData);
    LogUtil.debug("分类数据2加密：" + OaBs.encode(JSON.toJSONString(mapData)));
    return OaBs.encode(JSON.toJSONString(mapData));
  }

  /**
   * 库龄分类
   *
   * @param area
   * @param giveUp
   */
  private void kulingType(Map<String, Integer> map, int area, int giveUp) {
    map.put("hj", map.get("hj") + 1);
    // 公司库存
    if (area == 1166) {
      map.put("gs", map.get("gs") + 1);
    } else {
      // 判断投降
      if (giveUp == CodeUtil.THREE) {
        map.put("tx", map.get("tx") + 1);
      } else {
        map.put("yw", map.get("yw") + 1);
      }
    }
  }

  /**
   * 新核算提成
   * 2304
   *
   * @param salesCustom
   * @return
   */
  @Override
  public BaseResult createCalcSalesSalary(SdSalesCustom salesCustom) {
// TODO: 计算提成
    BaseResult br = new BaseResult();
    try {

      // 1.1、判断是否存在核算记录
      if (this.sdSalesOplogMapper.selectByYearMonth(salesCustom.getYearMonth()) > 0) {
        br.setMsg("本月提成已存在，请勿重复核算");
        br.setStatus(false);
        return br;
      }
      else {
        // 1、新增提成计算操作记录
        SdSalesOplog oplog = new SdSalesOplog();
        oplog.setYearMonth(salesCustom.getYearMonth());
        oplog.setCreateUid(salesCustom.getJsUid());
        oplog.setCreateDate(new Date());
        this.sdSalesOplogMapper.insertSelective(oplog);
      }

      // 1.2: 查询合同月份截止到上个月且提车日期截止到当月9日的销售数据

      // 获取上个月的月份
      Calendar c = Calendar.getInstance();
      c.set(Calendar.MONTH, c.get(Calendar.MONTH) - 1);
//      salesCustom.setLastYearMonth(DateUtil.formatYearMonth(c.getTime()));
      salesCustom.setLastYearMonth("2023-06");

      // 截止提车日期
      Calendar c2 = Calendar.getInstance();
      c2.set(Calendar.DAY_OF_MONTH, 9);
      String jztcDate = DateUtil.formatDate(c2.getTime());
      // 上月月份
      int lastMonth = c2.get(Calendar.MONTH);
      LogUtil.debug("上月月份：" + lastMonth);

      // 0-0：查询时间范围内未完全提车的销售任务
      List<SdSalesCustom> sdSalesUnComplete = this.sdSalesMapperCustom.selectTcUnComplete(salesCustom);
      for (SdSalesCustom sales : sdSalesUnComplete
      ) {
        // 0-1：查询完成量和提车量
        List<Double> contCounts = this.sdSalesMapperCustom.selectWcAndTc(sales);
        // 完成量
        double total = (contCounts.get(0) != null) ? contCounts.get(0) : 0.0;
        // 提车量
        double kuout = (contCounts.get(1) != null) ? contCounts.get(1) : 0.0;

        sales.setWcTotal(total);
        sales.setKuout(kuout);

        // 若提车完毕，更新完成数量
        if (total == kuout) {
          sales.setTotal(total);
          sales.setRate(CodeUtil.ONE);
          sales.setLastDate(new Date());
        }
        this.sdSalesMapper.updateByPrimaryKey(sales);
        LogUtil.debug(JSON.toJSONString(sales));
        LogUtil.debug("任务：" + total + "-完成：" + kuout + "-提车完成：" + (total == kuout));
      }

      // 扫描并更新季度结算状态
      List<SdSalerIncomeCustom> sdSalerIncomeCustoms = this.sdSalerIncomeMapperCustom.selectQuarterDjs();
      LogUtil.debug("季度数据：" + JSON.toJSONString(sdSalerIncomeCustoms));

      // 遍历更新季度是否满足核算状态
      for (SdSalerIncomeCustom income : sdSalerIncomeCustoms
      ) {
        LogUtil.debug(income.getArea() + "-" + income.getYear() + "-" + income.getType());

        SdSalesCustom sdSales = new SdSalesCustom();
        sdSales.setYear(income.getYear() + "");
        sdSales.setArea(income.getArea());
        sdSales.setQuarter(income.getType());
        sdSales.setJsUid(salesCustom.getJsUid());
        // 查询季度内可结算的月份数、提车完成月份数和季度结算提成
        HashMap tcCount = this.sdSalesMapperCustom.selectQuarterTcInfo(sdSales);
        LogUtil.debug("查询季度内可结算的月份数、提车完成月份数和季度结算提成" + JSON.toJSONString(tcCount));
        if (tcCount.get("num") != null && tcCount.get("rate") != null) {
          // 季度内可结算的月份数
          Integer num = Integer.valueOf(tcCount.get("num").toString());
          // 季度内提车完成月份数
          Integer rate = Integer.valueOf(tcCount.get("rate").toString());
          // 若相同则进行核算提成
          if (num.equals(rate)) {
            LogUtil.debug("已核算提成：" + tcCount.get("money").toString());
            // 更新月度销售任务为季度核算，月度核算为零
            this.calcUnJsSales(sdSales);

            // 待结算
            income.setStatus(CodeUtil.TWO);
            // 月度已经核算金额
            income.setLincome(MathUtil.getBigDecimal(tcCount.get("money")));
            income.setWcTotal(MathUtil.getDoubleOne(tcCount.get("wcTotal")));
            income.setTaskTotal(MathUtil.getInteger(tcCount.get("taskTotal")));

            income.setUpdateUid(salesCustom.getJsUid());
            income.setUpdateDate(new Date());
            this.sdSalerIncomeMapper.updateByPrimaryKey(income);
          }
        }
      }

      // 查询并核算季度提成
      List<SdSalerIncomeCustom> salerIncomeList = this.sdSalerIncomeMapperCustom.selectForJs();
      for (SdSalerIncomeCustom income : salerIncomeList
      ) {
        LogUtil.debug("进入季度核算。。。");
        SdSalesCustom sdSalesCustom = new SdSalesCustom();
        sdSalesCustom.setArea(income.getArea());
        sdSalesCustom.setYearMonths(this.calcYearMonths(income.getYear() + "", income.getType()));
        List<SdContractCustom> tcDhsList = this.sdContractMapperCustom.selectForJsQuarter(sdSalesCustom);
        // 查询季度销售数据
        HashMap quarterMap = this.sdSalesMapperCustom.selectQuarterTask(sdSalesCustom);

        LogUtil.debug("季度待核算提车明细：" + JSON.toJSONString(tcDhsList));
        // 核算季度提成
        Map<String, Object> incomeMap = this.calcQuarterIncome(tcDhsList, quarterMap, income.getType(), income);
        // 核算完成
        income.setStatus(CodeUtil.THREE);
        income.setJsTotal(MathUtil.getDoubleOne(incomeMap.get("jsTotal")));
        income.setCincome(MathUtil.getBigDecimal(incomeMap.get("cincome")));
        income.setIncome(income.getCincome().subtract(income.getLincome()));
        income.setJsUid(salesCustom.getJsUid());
        income.setJsDate(new Date());
        this.sdSalerIncomeMapper.updateByPrimaryKeySelective(income);
      }
      // 核算季度提成结束

      // TODO:计算月度提成

      // 1、查询2023年开始截止到上个月的销售明细
      List<SdSalesCustom> sdSalesList = this.sdSalesMapperCustom.selectTaskDetails(salesCustom);
      LogUtil.debug("上年月：" + salesCustom.getLastYearMonth());
      String log = "";
      String bz = "";
      for (SdSalesCustom sales : sdSalesList) {
        LogUtil.debug("遍历销售数据：" + JSON.toJSONString(sales));
        // 完成量
        double total = sales.getWcTotal();
        // 提车量
        double kuout = sales.getKuout();

        // 1.1 更新未结算提成的数据
        if (null == sales.getJsMoney()) {
          // 提车截止日期
          sales.setJztcDate(jztcDate);

          // 结算标准量的提成，按出库先后顺序计算
          List<SdContractCustom> contractList = this.sdContractMapperCustom.selectForJsTiche(sales);

          // 完成和提车相同时，更新为提车完成
          if (total == kuout) {
            sales.setTotal(total);
            // 提车完成
            sales.setRate(CodeUtil.ONE);
            sales.setLastDate(new Date());
          }

          // 1、完成量和提车量不小于标准量的核算标准量的，计算标准量提成
          if (total >= sales.getStandard() && kuout >= sales.getStandard()) {

            Map<String, Object> tcData = this.calcMonthlyTc(contractList, sales.getStandard(), 1.0);
            String tc = tcData.get("money").toString();
            // 结算台数（单车半台）
            sales.setJsCount(Float.valueOf(tcData.get("count").toString()) * 1.0);
            // 结算比例
            BigDecimal tcb = new BigDecimal(sales.getJsCount() / total * 100);
            sales.setJsRate(Double.valueOf(tcData.get("avRate").toString()));
            // 结算金额
            sales.setJsMoney(MathUtil.getBigDecimalZero(tc));
            // 结算日期
            sales.setJsDate(new Date());
            // 结算人
            sales.setJsUid(salesCustom.getJsUid());

            LogUtil.debug("完成提成：" + sales.getAreaName() + sales.getYearMonth() + tc + '-' + JSON.toJSONString(contractList));
            bz = sales.getAreaName() + "\t标准：\t" + sales.getStandard() + "\t" + sales.getYearMonth() + "\t完成：\t" + total + "\t提车：\t" + kuout + "\t提成：\t" + tc + "\n";
            log += bz;
            this.sdSalesMapper.updateByPrimaryKey(sales);
          }

          // 2、完成量不小于标准量，但提车量未达到标准量的，不计算提成
          else if (total >= sales.getStandard() && kuout < sales.getStandard()) {
            sales.setSysbz("提车未达标");
            this.sdSalesMapper.updateByPrimaryKey(sales);
            log += sales.getAreaName() + "\t标准：\t" + sales.getStandard() + "\t" + sales.getYearMonth() + "\t完成：\t" + total + "\t提车：\t" + kuout + "\t提成：\t提车未达标\n";
          }

          // 3、完成量不大于标准量，且完成量不小于标准量[60%, 80%)的，且提车率为100%的计算完成量的提成
          else if (total >= (sales.getStandard() * 0.6) && total == kuout) {
            Map<String, Object> tcData = new HashMap<>();

            if (total < sales.getStandard() * 0.8) {
              tcData = this.calcMonthlyTc(contractList, contractList.size(), 0.6);
            } else {
              tcData = this.calcMonthlyTc(contractList, contractList.size(), 0.8);
            }

            String tc = tcData.get("money").toString();

            // 结算台数（实际台数）
            sales.setJsCount(Float.valueOf(tcData.get("count").toString()) * 1.0);
            // 结算比例
            BigDecimal tcb = new BigDecimal(sales.getJsCount() / total * 100);
            sales.setJsRate(Double.valueOf(tcData.get("avRate").toString()));
            // 结算金额
            sales.setJsMoney(MathUtil.getBigDecimalZero(tc));
            // 结算日期
            sales.setJsDate(new Date());
            // 结算人
            sales.setJsUid(salesCustom.getJsUid());

            LogUtil.debug("完成60提成：" + tc + '-' + JSON.toJSONString(contractList));
            bz = sales.getAreaName() + "\t标准：\t" + sales.getStandard() + "\t" + sales.getYearMonth() + "\t完成：\t" + total + "\t提车：\t" + kuout + "\t提成：\t" + tc + "\n";
            log += bz;
            this.sdSalesMapper.updateByPrimaryKey(sales);
          }

          // 5、完成量低于标准量60%的不计算提成,提车完成。更新结算信息
          else if (total < sales.getStandard() * 0.6 && total == kuout) {
            LogUtil.debug("完成不够不结算提成");
            // 完成量
            sales.setWcTotal(total);
            // 结算台数
            sales.setJsCount(CodeUtil.D_ZERO);
            // 结算比例
            sales.setJsRate(CodeUtil.D_ZERO);
            // 结算提成
            sales.setJsMoney(CodeUtil.B_ZERO);
            // 结算日期
            sales.setJsDate(new Date());
            // 结算人
            sales.setJsUid(salesCustom.getJsUid());
            // 最终完成量
            sales.setTotal(total);
            // 提车完成
            sales.setRate(CodeUtil.ONE);
            // 提车完成月
            sales.setLastDate(new Date());
            bz = sales.getAreaName() + "\t标准：\t" + sales.getStandard() + "\t" + sales.getYearMonth() + "\t完成：\t" + total + "\t提车：\t" + kuout + "\t提成：\t完成未达标\n";
            log += bz;
            sales.setSysbz("完成未达标");
            this.sdSalesMapper.updateByPrimaryKey(sales);
          } else {
            sales.setSysbz("未达标");
            this.sdSalesMapper.updateByPrimaryKey(sales);
            log += sales.getAreaName() + "\t标准：\t" + sales.getStandard() + "\t" + sales.getYearMonth() + "\t完成：\t" + total + "\t提车：\t" + kuout + "\t提成：\t未达标\n";
          }
        }
        // 完成量=提车量，及提车率100%（可能完成量为0）
        if (total == kuout && sales.getRate() != 1) {
          SdSales sdSales = this.sdSalesMapperCustom.selectById(sales.getId());
          sales.setTotal(total);
          // 提车完成
          sales.setRate(CodeUtil.ONE);
          sales.setLastDate(new Date());
          this.sdSalesMapper.updateByPrimaryKey(sales);
          LogUtil.debug("更新提车完成");
        }
      }

      LogUtil.debug("结算信息:\n" + log);
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }

    Map<String, Object> data = new HashMap<>();
    data.put("yearMonth", salesCustom.getYearMonth());
    br.setData(data);

    return br;
  }

  /**
   * 核算季度提成
   *
   * @param tcDhsList  待核算合同
   * @param quarterMap 季度完成数据
   * @param type       季度分类
   * @param income     季度提成数据
   * @return 当前季度提成，核算数量
   */
  private Map<String, Object> calcQuarterIncome(List<SdContractCustom> tcDhsList, HashMap quarterMap, int type, SdSalerIncomeCustom income) {

    // 基础任务量
    Double standard = MathUtil.getDouble(quarterMap.get("standard"));
    // 目标任务量
    Double taskTotal = MathUtil.getDouble(quarterMap.get("taskTotal"));
    // 完成量（折标）
    Double wcTotal = MathUtil.getDouble(quarterMap.get("wcTotal"));
    // 月份数
    Double months = MathUtil.getDouble(quarterMap.get("months"));

    // 结算数量
    double jsTotal = 0;
    // 总提成
    double totalMoney = CodeUtil.D_ZERO;
    // 单台系数
    int dtRate = 0;

    for (SdContractCustom contract : tcDhsList
    ) {
      jsTotal += contract.getTransNum();
      // 核算标准任务提成，
      if (jsTotal <= standard) {
        // 单台系数
        dtRate = PropUtil.getInt("xs.salary.standard");
      }
      // 核算标准任务至目标任务之间的提成
      else if (jsTotal > standard && jsTotal <= taskTotal) {
        // 单台系数：旧车3月份后的单台上限为标准车提成
        dtRate = (contract.getTrans() == 1 && contract.getYearMonth().compareTo("2023-03") > 0) ? PropUtil.getInt("xs.salary.standard") : PropUtil.getInt("xs.salary.target");
      }
      // 超出部分则停止
      else {
        jsTotal -= contract.getTransNum();
        break;
      }

      double tc = contract.getTransNum() * contract.getPriceNum() * dtRate;
      totalMoney += tc;

      SdSalesJsdetail salesJsdetail = new SdSalesJsdetail();
      salesJsdetail.setArea(contract.getArea());
      salesJsdetail.setYearMonth(contract.getYearMonth());
      // 类型：季度、半年、全年
      salesJsdetail.setType(type);
      salesJsdetail.setContractNo(contract.getContractNo());
      // 台数折标
      salesJsdetail.setTnum(contract.getTransNum());
      // 提成折标
      salesJsdetail.setMnum(contract.getPriceNum());
      // 单台提成
      salesJsdetail.setDtMoney(new BigDecimal(tc));
      salesJsdetail.setOutDate(contract.getCkDate());
      salesJsdetail.setJsDate(new Date());
      salesJsdetail.setDel(CodeUtil.ONE);
      LogUtil.debug("结算明细67："+JSON.toJSONString(salesJsdetail));
      this.sdSalesJsdetailMapper.insertSelective(salesJsdetail);
    }

    Map<String, Object> incomeMap = new HashMap<>();
    incomeMap.put("cincome", totalMoney);
    incomeMap.put("jsTotal", jsTotal);
    return incomeMap;
  }

  /**
   * 符合结算季度提成的月份，直接计算季度，月度更新为零
   *
   * @param sdSales
   */
  private void calcUnJsSales(SdSalesCustom sdSales) {

    List<SdSalesCustom> sdSalesCustoms = this.sdSalesMapperCustom.selectUnJsInfo(sdSales);

    // 将结算提成调整为零，更新结算日期
    for (SdSalesCustom sales : sdSalesCustoms
    ) {
      sales.setJsMoney(CodeUtil.B_ZERO);
      sales.setJsDate(new Date());
      sales.setJsUid(sdSales.getJsUid());
      sales.setSysbz("月度不核算，直接核算上级。");
      this.sdSalesMapper.updateByPrimaryKey(sales);
    }
  }

  /**
   * 根据年和季度、半年、全年获取对应的年月
   *
   * @param year
   * @param type
   * @return
   */
  private List<String> calcYearMonths(String year, int type) {
    // 开始月份
    int start = 0;
    // 结束月份
    int end = 0;

    switch (type) {
      case 1:
        start = 1;
        end = 3;
        break;
      case 2:
        start = 4;
        end = 6;
        break;
      case 3:
        start = 7;
        end = 9;
        break;
      case 4:
        start = 10;
        end = 12;
        break;
      case 5:
        start = 1;
        end = 6;
        break;
      case 6:
        start = 7;
        end = 12;
        break;
      case 7:
        start = 1;
        end = 12;
        break;
    }
    List<String> yearMonths = new ArrayList<>();
    for (int i = start; i <= end; i++) {
      String m = StringUtils.leftPad(i + "", 2, "0");
      yearMonths.add(year + "-" + m);
    }
    LogUtil.debug(JSON.toJSONString(yearMonths));
    return yearMonths;
  }

  /**
   * 根据月计算季度列表
   *
   * @param lastMonth
   * @return
   */
  private List<String> calcQuarter(int lastMonth) {
    int a = lastMonth / 3;
    int q = 0;
    switch (a) {
      case 1:
        q = 1;
        break;
      case 2:
        q = 2;
        break;
      case 3:
        q = 3;
        break;
      default:
        q = 4;
    }

    List<String> qs = new ArrayList<>();
    for (int i = 1; i <= q; i++) {
      qs.add(i + "");
    }
    LogUtil.debug("季度list：" + JSON.toJSONString(qs));
    return qs;
  }

  /**
   * 计算月度提成
   * 20230401
   *
   * @param contList 月度提车数据
   * @param max      计算台数（单车半台）
   * @param rate     结算系数
   * @return
   */
  private Map<String, Object> calcMonthlyTc(List<SdContractCustom> contList, double max, double rate) {

    // 总提成
    double totalMoney = CodeUtil.D_ZERO;
    // 单台提成
    int dt = PropUtil.getInt("xs.salary.standard");
    // 折算数量
    float count = 0;
    // 实际数量
    int rcount = 0;
    // 系数总和
    float sumRate = 0;
    // 计算提成，单台提成=结算系数*单台系数*价格系数*单台标准提成
    for (int i = 0; i < contList.size(); i++) {
      SdContractCustom contract = contList.get(i);

      // 若超标，则停止
      if ((count + contract.getTransNum()) > max) {
        break;
      }
      rcount++;
      count += contract.getTransNum();
      sumRate += contract.getPriceNum();
      double tc = rate * contract.getTransNum() * contract.getPriceNum() * dt;
      totalMoney += tc;

      SdSalesJsdetail salesJsdetail = new SdSalesJsdetail();
      salesJsdetail.setArea(contract.getArea());
      salesJsdetail.setYearMonth(contract.getYearMonth());
      // 类型：月度
      salesJsdetail.setType(CodeUtil.ZERO);
      salesJsdetail.setContractNo(contract.getContractNo());
      // 台数折标
      salesJsdetail.setTnum(contract.getTransNum());
      // 提成折标
      salesJsdetail.setMnum(contract.getPriceNum());
      // 单台提成
      salesJsdetail.setDtMoney(new BigDecimal(tc).setScale(BigDecimal.ROUND_HALF_UP, 0));
      salesJsdetail.setOutDate(contract.getCkDate());
      salesJsdetail.setJsDate(new Date());
      salesJsdetail.setDel(CodeUtil.ONE);
      this.sdSalesJsdetailMapper.insertSelective(salesJsdetail);
    }

    // 计算平均系数
    double avRate = 0;
    if (contList.size() > 0) {
      avRate = new BigDecimal(sumRate / rcount).setScale(2, BigDecimal.ROUND_HALF_UP).doubleValue();
    }

    Map<String, Object> data = new HashMap<>();
    data.put("money", new BigDecimal(totalMoney).setScale(BigDecimal.ROUND_HALF_UP, 0));
    data.put("count", count);
    data.put("avRate", avRate);

    return data;
  }


  /**
   * 查询结算明细
   *
   * @param salesJsdetailCustom
   * @return
   */
  @Override
  public Map<String, Object> querySalesJsDetails(SdSalesJsdetailCustom salesJsdetailCustom) {

    Map<String, Object> data = new HashMap<>();
    SdSalesCustom salesCustom = new SdSalesCustom();
    salesCustom.setYearMonth(salesJsdetailCustom.getYearMonth());
    List<SdSalesCustom> salesJs = this.sdSalesMapperCustom.selectMonthlyJs(salesCustom);
    LogUtil.debug("结算主表：" + JSON.toJSONString(salesJs));

//    salesJsdetailCustom.setType(0);
//    salesJsdetailCustom.setYearMonth(salesJsdetailCustom.getYearMonth());
//    List<SdSalesJsdetailCustom> salesJsdetail = this.sdSalesJsdetailMapperCustom.selectJsDetails(salesJsdetailCustom);
//    LogUtil.debug("结算明细：" + JSON.toJSONString(salesJsdetail));
    data.put("jsMain", salesJs);
//    data.put("jsDetail", salesJsdetail);
    return data;
  }

  /**
   * 查询当前月份是否存在结算操作记录
   * @param yearMonth
   * @return
   */
  @Override
  public boolean isNoSalesOpLog(String yearMonth) {
    return (this.sdSalesOplogMapper.selectByYearMonth(yearMonth) <= 0);
  }

  /**
   * 查询季度提成
   * @param salesJsdetailCustom
   * @return
   */
  @Override
  public List<SdSalerIncomeCustom> querySalesJsQ(SdSalesJsdetailCustom salesJsdetailCustom) {
    return this.sdSalerIncomeMapperCustom.selectJsQ(salesJsdetailCustom.getYearMonth());
  }

  /**
   * 提成结算明细
   * @param sdSalesJsdetail
   * @return
   */
  @Override
  public List<SdSalesJsdetailCustom> queryJsQDetail(SdSalesJsdetailCustom sdSalesJsdetail) {
    return sdSalesJsdetail.getType() == 0 ?
            this.sdSalesJsdetailMapperCustom.selectJsMDetails(sdSalesJsdetail)
            : this.sdSalesJsdetailMapperCustom.selectJsQDetails(sdSalesJsdetail);
  }

  public static void main(String[] args) {

//    calcYearMonths(2023+"", 1);
//    calcYearMonths(2023+"", 2);
//    calcYearMonths(2023+"", 3);
//    calcYearMonths(2023+"", 4);
//    calcYearMonths(2023+"", 5);
//    calcYearMonths(2023+"", 6);
//    calcYearMonths(2023+"", 7);

 /*   for (int i = 1 ; i < 13; i++) {
      int a = (i-1) / 3;
      switch (a) {
        case 0 :
          System.out.println("一季度");
          break;
        case 1 :
          System.out.println("二季度");
          break;
        case 2 :
          System.out.println("三季度");
          break;
        default:
          System.out.println("四季度");
      }
    }*/


    /*Calendar c = Calendar.getInstance();
    c.set(Calendar.MONTH, c.get(Calendar.MONTH) - 1);
    System.out.println(DateUtil.formatYearMonth(c.getTime()));


    Calendar c22 = Calendar.getInstance();
    c22.set(Calendar.DAY_OF_MONTH, 9);
    String jztcDate = DateUtil.formatDate(c22.getTime());
    System.out.println(jztcDate);

//		SalesServiceImpl s = new SalesServiceImpl();
//		s.getSumCalc(63.3, 50);

    System.out.println(StringUtils.right("2019-10", 5).replace("-", ""));
    System.out.println("2019-10".replace("-", ""));

//    Calendar c = Calendar.getInstance();
//    c.set(Calendar.MONTH, c.get(Calendar.MONTH) - 1);
//    System.out.println(DateUtil.formatYearMonth(c.getTime()));


    Calendar c2 = Calendar.getInstance();
    c2.set(Calendar.DAY_OF_MONTH, 9);
    System.out.println((DateUtil.formatDate(c2.getTime())));*/
  }
}
