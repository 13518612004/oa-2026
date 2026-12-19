package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson2.JSONArray;
import com.alibaba.fastjson2.JSONObject;
import com.zhl.oa.mapper.custom.*;
import com.zhl.oa.model.Kuoutlist2Custom;
import com.zhl.oa.model.SdContractCustom;
import com.zhl.oa.model.SdQualityDetailCustom;
import com.zhl.oa.model.SdTeam;
import com.zhl.oa.service.SalesBiService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;

import java.math.BigDecimal;
import java.text.DecimalFormat;
import java.util.*;

public class SalesBiServiceImpl implements SalesBiService {

  private SdContractMapperCustom sdContractMapperCustom;
  private SdSalesMapperCustom sdSalesMapperCustom;
  private Kuoutlist2MapperCustom kuoutlist2MapperCustom;
  private SdTeamMapperCustom sdTeamMapperCustom;
  private SdQualityDetailMapperCustom sdQualityDetailMapperCustom;

  public SdQualityDetailMapperCustom getSdQualityDetailMapperCustom() {
    return sdQualityDetailMapperCustom;
  }

  public void setSdQualityDetailMapperCustom(SdQualityDetailMapperCustom sdQualityDetailMapperCustom) {
    this.sdQualityDetailMapperCustom = sdQualityDetailMapperCustom;
  }

  public SdTeamMapperCustom getSdTeamMapperCustom() {
    return sdTeamMapperCustom;
  }

  public void setSdTeamMapperCustom(SdTeamMapperCustom sdTeamMapperCustom) {
    this.sdTeamMapperCustom = sdTeamMapperCustom;
  }

  public Kuoutlist2MapperCustom getKuoutlist2MapperCustom() {
    return kuoutlist2MapperCustom;
  }

  public void setKuoutlist2MapperCustom(Kuoutlist2MapperCustom kuoutlist2MapperCustom) {
    this.kuoutlist2MapperCustom = kuoutlist2MapperCustom;
  }

  public SdSalesMapperCustom getSdSalesMapperCustom() {
    return sdSalesMapperCustom;
  }

  public void setSdSalesMapperCustom(SdSalesMapperCustom sdSalesMapperCustom) {
    this.sdSalesMapperCustom = sdSalesMapperCustom;
  }

  public SdContractMapperCustom getSdContractMapperCustom() {
    return sdContractMapperCustom;
  }

  public void setSdContractMapperCustom(SdContractMapperCustom sdContractMapperCustom) {
    this.sdContractMapperCustom = sdContractMapperCustom;
  }

  /**
   * 查询月度销售看板数据
   * @param contractCustom
   * @return
   */
  @Override
  public String queryMonthly(SdContractCustom contractCustom) {
    // 查询年月
    String queryYearMonth = contractCustom.getYearMonth();
    String year = StringUtils.substring(contractCustom.getYearMonth(), 0, 4);
    LogUtil.debug("查询年月："+year);
    Map<String, Object> data = new HashMap<>();

    // 查询月度任务量
    Double monthlyTask = this.sdSalesMapperCustom.selectMonthlyTask(queryYearMonth);
    LogUtil.debug("任务数量："+ monthlyTask);
    // 没有任务数据不显示数据
    data.put("m01d", monthlyTask);

    if (null != monthlyTask) {

      // 查询销售风云榜（折标）
      List<SdContractCustom> monthlyComps = this.sdContractMapperCustom.selectXsfyb(contractCustom);
      BigDecimal m11d = this.sdContractMapperCustom.selectCompRate(contractCustom);
      ArrayList<String> m12n = new ArrayList<>();
      ArrayList<String> m12d = new ArrayList<>();
      int ord = monthlyComps.size() + 1;
      // 月度总销量（折标)
      double monthlyTotal = 0;
      for (SdContractCustom contract : monthlyComps
      ) {
        ord -= 1;

        m12n.add(StringUtils.leftPad(ord + "", 2, "0") + ' ' + ((contract.getAreaName().contains("A") || contract.getAreaName().contains("B")) ? (contract.getAreaName() + ' ') : contract.getAreaName()));
        m12d.add(contract.getComp().toString());
        monthlyTotal += Double.valueOf(contract.getComp());
      }

      data.put("m11d", m11d);
      data.put("m12n", m12n);
      data.put("m12d", m12d);
      data.put("m21t", monthlyTotal);

      // 新下单和调车（折标）
      List xdTc = this.sdContractMapperCustom.selectXxTcCount(contractCustom);
      LogUtil.debug("完成数：" + xdTc.size());
      LogUtil.debug("完成数据：" + JSON.toJSONString(xdTc));
      if (xdTc.size() > 0) {
        data.put("m11xd", xdTc.get(0));
        data.put("m11tc", xdTc.get(1));
      }

      // 产品分析
      // 产品类型
//    String[] m21n = StringUtils.split(OaBs.bzDecode(PropUtil.getString("bi.cpfx")), ",");
   /* String[] m21n = StringUtils.split("新国标,老国标,低平板,平板,骨架,侧翻,单车", ",");
    ArrayList m21d = new ArrayList();
    // 车型分析
    ArrayList m33d = new ArrayList();
    // 新国标数量
    double xgbCount = 0;
    // 当月总数
    double monthlyCount = 0;
    List<SdContractCustom> monthlyTtypes = this.sdContractMapperCustom.selectMonthlyTtype(contractCustom);
    // 遍历车型和数量
    for (String type: m21n) {
      boolean flag = true;
      for (SdContractCustom cont: monthlyTtypes) {
        if (type.equals(cont.getTypeName())) {
          // 车型分析数据
          Map map = new HashMap();
          map.put("name", type);
          map.put("value", cont.getTotal());
          m33d.add(map);

          // 产品分析
          m21d.add(cont.getTotal());

          if (type.equals("新国标")) {
            xgbCount = Double.valueOf(cont.getTotal());
          }
          monthlyCount += Double.valueOf(cont.getTotal());

          flag = false;
          break;
        }
      }
      if (flag) {
        m21d.add("");
      }
    }*/

      // 新下单
      double xxd = 0.0;
      // 调带户
      double tdh = 0.0;
      // 调新车
      double txc = 0.0;
      String[] m21n = StringUtils.split("带户车,新国标,上装车,厢式车,侧翻自卸,低平板,平板车,骨架车,单车", ",");
      // 类型数量
      ArrayList<String> m21d = new ArrayList<>();
      for (int i = 0; i < m21n.length; i++) {
        m21d.add("0");
      }
      // 年月字符
      String ymStr = contractCustom.getYearMonth().replace("-", "");
      LogUtil.debug("年月字符:" + ymStr);
      List<SdContractCustom> conLists = this.sdContractMapperCustom.selectMonthCons(contractCustom.getYearMonth());
      for (SdContractCustom contract : conLists
      ) {
        for (int i = 0; i < m21n.length; i++) {

          // 获取合同前六位
          String con = contract.getContractNo().contains("D") ? contract.getContractNo().substring(1, 7) : contract.getContractNo().substring(0, 6);

          // 判断是否为带户车
          if (i == 0) {
            // 上户车状态为1
            if ((null != contract.getSh()) && contract.getSh() == CodeUtil.ONE) {
              m21d.set(i, (Integer.valueOf(m21d.get(i)) + 1) + "");
              // 调带户
              tdh++;
              // 结束遍历
              break;
            }
          }
          // 上装车
          else if (i == 2) {
            // 判断是老国标车且为维修置换
            if (contract.getPtype().equals("老国标") && contract.getTrans() == CodeUtil.ONE) {
              m21d.set(i, (Integer.valueOf(m21d.get(i)) + 1) + "");
              // 计算新下单
              if (ymStr.equals(con)) {
                xxd++;
              }
              // 计算新调车
              else {
                txc++;
              }
            } else {
              LogUtil.debug("不是上装车，是老国标1");
            }
          }
          // 老国标230915add
          /*else if (i == 3) {
            // 判断是老国标车且为维修置换
            if (contract.getPtype().equals("老国标") && contract.getTrans() == CodeUtil.ZERO) {
              m21d.set(i, (Integer.valueOf(m21d.get(i)) + 1) + "");
              // 计算新下单
              if (ymStr.equals(con)) {
                xxd++;
              }
              // 计算新调车
              else {
                txc++;
              }
            } else {
              LogUtil.debug("是老国标");
            }
          }*/
          // 正常车型
          else {
            if (contract.getPtype().equals(m21n[i])) {
              m21d.set(i, (Integer.valueOf(m21d.get(i)) + 1) + "");
              // 计算新下单
              if (ymStr.equals(con)) {
                xxd++;
              }
              // 计算新调车
              else {
                txc++;
              }
            }
          }

          LogUtil.debug("类型：" + m21n[i]);
        }
      }

      // 将0变更为空
      for (int i = 0; i < m21d.size(); i++) {
        if (m21d.get(i).equals("0")) {
          m21d.set(i, "");
        }
      }

      // 新下单
      data.put("m11xd", xxd);
      // 调带户
      data.put("m11td", tdh);
      // 调新车
      data.put("m11tx", txc);

      data.put("m21n", m21n);
      data.put("m21d", m21d);

      System.out.println("产品分析：" + JSON.toJSONString(data));
      System.out.println("产品分析：" + xxd);
      System.out.println("产品分析：" + tdh);
      System.out.println("产品分析：" + txc);

      // 战区完成占比（折标）
      List<SdContractCustom> zqpmList = this.sdContractMapperCustom.selectZqpm(contractCustom);
      // 战区名称
      ArrayList m32n = new ArrayList();
      // 战区销量
      ArrayList m32d = new ArrayList();
      // 战区人均战力
      ArrayList<BigDecimal> m31d = new ArrayList<>();
      for (SdContractCustom contract : zqpmList
      ) {
        m32n.add(contract.getAreaName());
        LogUtil.debug("战区人数：" + contract.getAreaName() + "." + queryYearMonth + "--" + PropUtil.getString(contract.getAreaName() + "." + queryYearMonth));
        m32d.add(contract.getComp());
        // 战区人数
        String person = PropUtil.getString(contract.getAreaName() + "." + queryYearMonth);
        BigDecimal personCount = StringUtils.isNotEmpty(person) ? new BigDecimal(person) : new BigDecimal(1);
        m31d.add(new BigDecimal(contract.getComp()).divide(personCount, 1, BigDecimal.ROUND_HALF_UP));
      }

      ArrayList<String> m31n = (ArrayList<String>) m32n.clone();

      // 战区销量从小到大排序
      for (int i = 0; i < m31d.size(); i++) {
        for (int j = i + 1; j < m31d.size(); j++) {
          BigDecimal x = null;
          System.out.println(m31d.get(j - 1).compareTo(m31d.get(j)));
          if (m31d.get(j).compareTo(m31d.get(i)) < 0) {
            x = m31d.get(i);
            m31d.set(i, m31d.get(j));
            m31d.set(j, x);//交换数据
            String bx = String.valueOf(m31n.get(i));
            m31n.set(i, m31n.get(j).toString());
            m31n.set(j, bx);
          }
        }
      }

      data.put("m32n", m32n);
      data.put("m32d", m32d);
      data.put("m31d", m31d);
      data.put("m31n", m31n);


      // 年月改为年
      contractCustom.setYearMonth(StringUtils.left(contractCustom.getYearMonth(), 4));
      // 查询年度月完成量（不折）
      List<SdContractCustom> yearlyComp = this.sdContractMapperCustom.selectYearlyComp(contractCustom);
      ArrayList<String> m23n = new ArrayList<>();
      ArrayList<String> m23d = new ArrayList<>();
      // 折标年度销量
      double yearlyTotal = 0;
      // 实际月度销量
      double monthlyTotalReal = 0;
      // 查询月份
      String queryMonth = queryYearMonth.split("-")[1];
      LogUtil.debug("查询月份：" + queryMonth);
      for (SdContractCustom contract : yearlyComp
      ) {
        m23n.add(Integer.valueOf(contract.getYearMonth()) + "月");
        m23d.add(contract.getTotal());
        yearlyTotal += Double.valueOf(contract.getTotal());
        // 获取实际月度销量
//      LogUtil.debug("比对:"+queryMonth.equals(contract.getYearMonth()));
//      LogUtil.debug(String.format("查询月%s vs 遍历月%s, 比对结果%s, 数量%f", queryMonth, contract.getYearMonth(), queryMonth.equals(contract.getYearMonth()), Double.valueOf(contract.getTotal())));

        if (queryMonth.equals(contract.getYearMonth())) {
          monthlyTotalReal = Double.valueOf(contract.getTotal());
          // 截止到查询月
          break;
        }
      }

      LogUtil.debug("实际月度销量:" + monthlyTotalReal);
      data.put("m23n", m23n);
      data.put("m23d", m23d);
      data.put("m224d", monthlyTotalReal);
      data.put("m225d", yearlyTotal);

      // 获取当月第几天
      int day = getDayOfMonth(queryYearMonth);
      DecimalFormat df = new DecimalFormat("###0.0");
      // 日均订单
      String monthTate = df.format(monthlyTotalReal * 1.0 / day);
      data.put("m223d", monthTate);
      // 计算人均战力
      String personRate = df.format(monthlyTotalReal * 1.0 / PropUtil.getInt("bi.person." + queryYearMonth));
      data.put("m222d", personRate);
      data.put("m221d", PropUtil.getString("bi.person." + queryYearMonth));

      // 查询月度和年度销售额
      LogUtil.debug("销售年月：" + contractCustom.getYearMonth());
      contractCustom.setYearMonth(queryYearMonth);
      contractCustom.setYear(year);
      List<SdContractCustom> salesList = this.sdContractMapperCustom.selectSalesTotal(contractCustom);
      LogUtil.debug("返回值：" + JSON.toJSONString(salesList));
      LogUtil.debug("返回值：" + salesList.get(0));

      // 月度销售额
      BigDecimal monthSales = (salesList.get(0) == null) ? new BigDecimal("0") : salesList.get(0).getCjj().subtract(salesList.get(0).getKhflm()).subtract(salesList.get(0).getGrflm());
      // 年度销售额
      BigDecimal yearSales = (salesList.get(1) == null) ? new BigDecimal("0") : salesList.get(1).getCjj().subtract(salesList.get(1).getKhflm()).subtract(salesList.get(1).getGrflm());

      // 月度：百万元，两位小数
      data.put("monthSales", monthSales.divide(new BigDecimal(1000000)).setScale(2, BigDecimal.ROUND_HALF_UP).doubleValue());
      // 年度：亿元，两位小数
      data.put("yearSales", yearSales.divide(new BigDecimal(100000000)).setScale(2, BigDecimal.ROUND_HALF_UP).doubleValue());

    }
    LogUtil.debug(JSON.toJSONString(data));
    return OaBs.encode(JSON.toJSONString(data));
  }

  /**
   * 返回月份第几天。
   *  <p>1、若传入的月份不等于当前月份，则返回传入月份的最大天数；</p>
   *  <p>2、反之，返回当月实际第几天；</p>
   * @param yearMonth 查询年月
   * @return
   */
  private int getDayOfMonth(String yearMonth) {
    // 查询年
    int year = Integer.valueOf(yearMonth.split("-")[0]);
    // 查询月
    int month = Integer.valueOf(yearMonth.split("-")[1]);

    Calendar c = Calendar.getInstance();
    LogUtil.debug(c.get(Calendar.YEAR));
    LogUtil.debug(c.get(Calendar.MONTH));
    if (c.get(Calendar.YEAR) == year && (c.get(Calendar.MONTH) == (month - 1))) {
      // 返回当月第几天
      return c.get(Calendar.DAY_OF_MONTH);
    }
    else {
      // 返回查询月最大值
      c.set(Calendar.YEAR, year);
      c.set(Calendar.MONTH, month-1);
      return c.getActualMaximum(Calendar.DAY_OF_MONTH);
    }
  }

  /**
   * 查询上个月
   * @param yearMonth
   * @return
   */
  private String getLastMonth(String yearMonth) {
    // 查询年
    int year = Integer.valueOf(yearMonth.split("-")[0]);
    // 查询月
    int month = Integer.valueOf(yearMonth.split("-")[1]);

    Calendar c = Calendar.getInstance();
    c.set(Calendar.YEAR, year);
    c.set(Calendar.MONTH, month-2);
    return DateUtil.formatYearMonth(c.getTime());
  }


  /**
   * 查询月度提车
   * @param kuoutlist2Custom
   * @return
   */
  @Override
  public String queryTcMonthly(Kuoutlist2Custom kuoutlist2Custom) {

    String[] yearMonthDay = kuoutlist2Custom.getYearMonth().split("-");

    Calendar cal = Calendar.getInstance();
    //设置年份
    cal.set(Calendar.YEAR, Integer.valueOf(yearMonthDay[0]));
    //设置月份
    cal.set(Calendar.MONTH, Integer.valueOf(yearMonthDay[1]) -1);
    // 设置天
    cal.set(Calendar.DATE, Integer.valueOf(yearMonthDay[2]));
    // 今天日期
    kuoutlist2Custom.setToday(DateUtil.formatDate(cal.getTime()));
    //获取某月最小天数
    int firstDay = cal.getActualMinimum(Calendar.DAY_OF_MONTH);
    //设置日历中月份的最小天数
    cal.set(Calendar.DAY_OF_MONTH, firstDay);
    kuoutlist2Custom.setDateBegin(DateUtil.formatDate(cal.getTime()));
    int endDay = cal.getActualMaximum(Calendar.DAY_OF_MONTH);
    //设置日历中月份的最小天数
    cal.set(Calendar.DAY_OF_MONTH, endDay);
    kuoutlist2Custom.setDateEnd(DateUtil.formatDate(cal.getTime()));
//
//    Date date = DateUtil.parseDate(kuoutlist2Custom.getYearMonth()+"-01");
//    Calendar c = Calendar.set

    JSONObject data = new JSONObject();

    System.out.println("年月："+kuoutlist2Custom.getYearMonth()+"-"+kuoutlist2Custom.getDateBegin()+"-"+kuoutlist2Custom.getDateEnd());
    // 1、获取月度日提车明细
    List<Kuoutlist2Custom> daylyTcList = this.kuoutlist2MapperCustom.selectDaylyTc(kuoutlist2Custom);
    JSONObject tcDayly = new JSONObject();
    JSONArray days = new JSONArray();
    JSONArray total = new JSONArray();
    for (Kuoutlist2Custom kuout : daylyTcList
      ) {
      days.add(kuout.getDayly());
      total.add(kuout.getTotal());
    }
    tcDayly.put("days", days);
    tcDayly.put("total", total);
    data.put("tcDayly", tcDayly);


    // 1、月度提车车型
    List<Kuoutlist2Custom> TcTypeList = this.kuoutlist2MapperCustom.selectTcType(kuoutlist2Custom);
    JSONArray tcPtype = new JSONArray();

    // 月度提车总数 20250226 add
    int monthTotal = 0;
    for (Kuoutlist2Custom kuout : TcTypeList
         ) {
      JSONObject type = new JSONObject();
      type.put("name", kuout.getPtype());
      type.put("value", kuout.getTotal());
      tcPtype.add(type);
      monthTotal += kuout.getTotal();
    }
    data.put("tcPtype", tcPtype);
    data.put("monthTotal", monthTotal);


    // 2、日提车数据
    List<Kuoutlist2Custom> tcDailyist = this.kuoutlist2MapperCustom.selectTcDaily(kuoutlist2Custom);
    JSONObject daily = new JSONObject();
    JSONArray dailyName = new JSONArray();
    JSONArray dayTotle = new JSONArray();
    int todayTotal = 0;
    for (Kuoutlist2Custom kuout : tcDailyist
    ) {
      dailyName.add(kuout.getPtype());
      dayTotle.add(kuout.getTotal());
      todayTotal += kuout.getTotal();
    }
    daily.put("dailyName", dailyName);
    daily.put("total", dayTotle);
    data.put("daily", daily);
    data.put("todayTotal", todayTotal);

    // 3、日提区域车数据
    List<Kuoutlist2Custom> tcDailyAreaList = this.kuoutlist2MapperCustom.selectTcDailyArea(kuoutlist2Custom);
    JSONObject dailyArea = new JSONObject();
    JSONArray areaName = new JSONArray();
    JSONArray dailyTotle = new JSONArray();
    for (Kuoutlist2Custom kuout : tcDailyAreaList
         ) {
      areaName.add(kuout.getAreaName());
      dailyTotle.add(kuout.getTotal());
    }

    dailyArea.put("area", areaName);
    dailyArea.put("total", dailyTotle);
    data.put("dailyArea", dailyArea);

    List<Kuoutlist2Custom> tcMonthlyAreaList = this.kuoutlist2MapperCustom.selectTcMonthlyArea(kuoutlist2Custom);
    JSONObject monthlyArea = new JSONObject();
    JSONArray monthlyAreaName = new JSONArray();
    JSONArray monthlyTotle = new JSONArray();
    for (Kuoutlist2Custom kuout : tcMonthlyAreaList
    ) {
      monthlyAreaName.add(kuout.getAreaName());
      monthlyTotle.add(kuout.getTotal());
    }

    monthlyArea.put("area", monthlyAreaName);
    monthlyArea.put("total", monthlyTotle);
    data.put("monthlyArea", monthlyArea);

    List<Kuoutlist2Custom> kuTypeList = this.kuoutlist2MapperCustom.selectKuType(kuoutlist2Custom);
    JSONObject kuType = new JSONObject();
    JSONArray kuTypeName = new JSONArray();
    JSONArray kuTypeTotle = new JSONArray();
    for (Kuoutlist2Custom kuout : kuTypeList
    ) {
      kuTypeName.add(kuout.getPtype());
      kuTypeTotle.add(kuout.getTotal());
    }

    kuType.put("type", kuTypeName);
    kuType.put("total", kuTypeTotle);
    data.put("kuType", kuType);

    System.out.println("提车数据："+JSONObject.toJSONString(data));
    return OaBs.encode(JSON.toJSONString(data));
  }

  /**
   * 查询质检月度数据
   * @param kuoutlist2Custom
   * @return
   */
  @Override
  public String queryZjMonthly(Kuoutlist2Custom kuoutlist2Custom) {
    // 获取查询月份的第一天和最后一天日期
    String[] yearMonthDay = kuoutlist2Custom.getYearMonth().split("-");

    Calendar cal = Calendar.getInstance();
    //设置年份
    cal.set(Calendar.YEAR, Integer.valueOf(yearMonthDay[0]));
    //设置月份
    cal.set(Calendar.MONTH, Integer.valueOf(yearMonthDay[1]) -1);
    // 设置天
    cal.set(Calendar.DATE, 1);

    //获取某月最小天数
    int firstDay = cal.getActualMinimum(Calendar.DAY_OF_MONTH);
    //设置日历中月份的最小天数
    cal.set(Calendar.DAY_OF_MONTH, firstDay);
    String beginDate = DateUtil.formatDate(cal.getTime());

    int endDay = cal.getActualMaximum(Calendar.DAY_OF_MONTH);
    //设置日历中月份的最大天数
    cal.set(Calendar.DAY_OF_MONTH, endDay);
    String endDate = DateUtil.formatDate(cal.getTime());

    // 总数据
    JSONObject data = new JSONObject();

    // 班组名称
    JSONArray teams = new JSONArray();
    // 班组合格率
    JSONArray teamsHgl = new JSONArray();
    // 班组完成数
    JSONArray teamsCount = new JSONArray();
    // 合格率之和
    BigDecimal teamHglSum = new BigDecimal(0);
    // 质检台数（截止到车厢装配）
    int qualityCount = 0;


    SdQualityDetailCustom qualityDetail = new SdQualityDetailCustom();

    qualityDetail.setBeginDate(beginDate);
    qualityDetail.setEndDate(endDate);

    // 1、查询质检需要的班组信息
    List<SdTeam> sdTeams = sdTeamMapperCustom.selectTeamForZj();
    for (SdTeam team : sdTeams
         ) {
      // 班组名称
      teams.add(team.getName());

      // 班组
      qualityDetail.setId(team.getId());
      List<Integer> qualityList = this.sdQualityDetailMapperCustom.selectTeamZjMonthly(qualityDetail);
      BigDecimal ss = (qualityList.size() == 2 && qualityList.get(1) > 0) ? new BigDecimal((qualityList.get(1) - qualityList.get(0)) * 1.0 / qualityList.get(1)*100) : new BigDecimal(0);
      LogUtil.debug(team.getName()+":"+JSONObject.toJSONString(qualityList)+" 合格率："+ss.setScale(2, BigDecimal.ROUND_HALF_UP));
      // 班组合格率
      teamsHgl.add(ss.setScale(2, BigDecimal.ROUND_HALF_UP));

      teamHglSum = teamHglSum.add(ss.setScale(2, BigDecimal.ROUND_HALF_UP));

      // 班组完成数
      teamsCount.add((qualityList.size() == 2) ? qualityList.get(1) : 0);

      // 车厢装配台数
      if (team.getId().equals(10)) {
        qualityCount = (qualityList.size() == 2) ? qualityList.get(1) : 0;
      }
    }

    data.put("teams", teams);
    data.put("teamsHgl", teamsHgl);
    data.put("teamsCount", teamsCount);
    data.put("qualityCount", qualityCount);
    data.put("teamsHglTotal", teamHglSum.divide(new BigDecimal(sdTeams.size())).setScale(2, BigDecimal.ROUND_HALF_UP));

    LogUtil.debug("合格率总数："+teamHglSum);

    // 2、查询各班组月度合格率
    // 3、合算月度总合格率

    List<SdQualityDetailCustom> teamKhMoneys = this.sdQualityDetailMapperCustom.selectTeamKhMoney(qualityDetail);
//    if (teamKhMoneys.size() > 0) {
//      JSONArray teamMoneyArray = new JSONArray();
//      String name = teamKhMoneys.get(0).getTeamName();
//      BigDecimal khMoney = teamKhMoneys.get(0).getTeamMoney();
//      JSONObject obj = new JSONObject();
//      String key = teamKhMoneys.get(0).getTeamName();
//      obj.put(key, teamKhMoneys.get(0).getTeamMoney());
//      teamMoneyArray.add(obj);
//      int index = 0;
      JSONObject teamKh = new JSONObject();
      // TODO:继续
//      for (int i = 1; i < teamKhMoneys.size(); i++) {

    // 考核总额
    BigDecimal teamKhTotal = new BigDecimal(0);

      for (SdQualityDetailCustom detailCustom : teamKhMoneys
           ) {
        teamKhTotal = teamKhTotal.add(detailCustom.getTeamMoney());
        if (teamKh.containsKey(detailCustom.getTeamName())) {
          teamKh.put(detailCustom.getTeamName(), new BigDecimal(teamKh.get(detailCustom.getTeamName()).toString()).add(detailCustom.getTeamMoney()));
        }
        else {
          teamKh.put(detailCustom.getTeamName(), detailCustom.getTeamMoney());
        }
      }

      JSONArray teamKhNames = new JSONArray();
      JSONArray teamKhMoneyList = new JSONArray();
      for (String key : teamKh.keySet()
           ) {
        teamKhNames.add(key);
        teamKhMoneyList.add(teamKh.get(key));
      }

      LogUtil.debug("考核金额："+ JSONObject.toJSONString(teamKh));
//    }

    data.put("teamKhNames", teamKhNames);
    data.put("teamKhMoneyList", teamKhMoneyList);
    data.put("teamKhTotal", teamKhTotal.setScale(0));
    data.put("teamKhUinit", teamKhTotal.divide(new BigDecimal(qualityCount), 2, BigDecimal.ROUND_HALF_UP));


    // 4、计算考核金额
    List<SdQualityDetailCustom> teamBhgDetails = this.sdQualityDetailMapperCustom.selectTeamBhgDetail(qualityDetail);
    data.put("teamBhgDetails", teamBhgDetails);

    System.out.println("质检数据："+JSONObject.toJSONString(data));

    return OaBs.encode(JSON.toJSONString(data));
  }


  public static void main(String[] args) {

    JSONObject o = new JSONObject();
    o.put("下料", 23);

    System.out.println(o.keySet()+"--");


//    "m31d":[1.0,3.0,5.0,20.0,11.5],"m32d":["1.0","12.0","20.0","20.0","46.0"],"m32n":["首达公司","华南战区","鲁南战区","网销大区","华北战区"
    ArrayList<BigDecimal> al = new ArrayList();
    al.add(new BigDecimal(1));
    al.add(new BigDecimal(3));
    al.add(new BigDecimal(5));
    al.add(new BigDecimal(20));
    al.add(new BigDecimal(11.5));
    ArrayList b = new ArrayList();
    b.add("首达公司");
    b.add("华南战区");
    b.add("鲁南战区");
    b.add("网销大区");
    b.add("华北战区");

    for (int i = 0; i < al.size(); i++) {
      for (int j = i+1; j < al.size(); j++) {
        BigDecimal x = null;
        System.out.println(al.get(j-1).compareTo(al.get(j)));
        if (al.get(j).compareTo(al.get(i)) < 0 ) {
          x = al.get(i);
          al.set(i, al.get(j));
          al.set(j, x);//交换数据
          String bx = String.valueOf(b.get(i));
          b.set(i, b.get(j));
          b.set(j, bx);
        }
      }
    }
    System.out.println(JSON.toJSONString(al));
    System.out.println(JSON.toJSONString(b));
    /*
    System.out.println(new BigDecimal(46).divide(new BigDecimal(4), 1, BigDecimal.ROUND_HALF_UP));
    LogUtil.debug("ddd:"+PropUtil.getString("华南战区.2023-01"));

    ArrayList<Double> m21d = new ArrayList<>();
    for (int i = 0; i < 9; i++) {
      m21d.add(0.0);
      System.out.println(m21d.get(i));
    }

    m21d.set(2, m21d.get(2) + 5);
    m21d.set(2, m21d.get(2) + 1);
    m21d.set(0, m21d.get(0) + 3);
    m21d.set(0, m21d.get(0) + 0.5);
    System.out.println(m21d.get(2));

    for (int i = 0; i < 9; i++) {
      System.out.println(i+":"+m21d.get(i));
    }

    String ym = "2023-01";
    ym = ym.replace("-", "");
    System.out.println("年月字符串："+ym);
    String con = "20230202301";
    String con1 = "D20230102001";
    System.out.println(con.substring(0, 6));
    System.out.println(con1.substring(1, 7));
    System.out.println(con.contains(ym));
    System.out.println(con1.contains(ym));
    System.out.println(con1.contains("D"));


    ArrayList<Double> db = new ArrayList<>(8);
    for (int i = 0; i < 8; i++) {
      db.add(0.0);
    }
    System.out.println("size:"+db.size());

//    String[] m21n = StringUtils.split(OaBs.bzDecode(PropUtil.getString("bi.cpfx")), ",");
//    System.out.println(JSON.toJSONString(m21n));

    String a = "新国标,老国标,低平板,平板,骨架,侧翻,单车";
    System.out.println(JSON.toJSONString(a.split(",")));
//    System.out.println(OaBs.encode(a));
//    System.out.println(JSON.toJSONString(StringUtils.split(a, ",")));
//
    DecimalFormat df2 = new DecimalFormat("###0.00");*/
    // 新国标占比
//    m311.put("value", df2.format(xgbCount *1.0/monthlyCount*100));
//    System.out.println(2 *1.0/17);
//    System.out.println(df2.format(20 *1.0/17));


    /*Date a = DateUtil.parseDate("2022-10-01");
    Calendar c = Calendar.getInstance();
    c.setTime(a);
    System.out.println("最大一天:"+c.getActualMaximum(Calendar.DAY_OF_MONTH));
    System.out.println(c.get(Calendar.DAY_OF_MONTH)-1);
    c.set(Calendar.DAY_OF_MONTH, c.get(Calendar.DAY_OF_MONTH)-1);
    System.out.println(c.get(Calendar.DAY_OF_MONTH));
//    System.out.println(c.get(c.DAY_OF_MONTH));
//    c.set(Calendar.MONTH, c.get(Calendar.MONTH)- 1);
    System.out.println(DateUtil.formatDate(c.getTime()));*/


//    LogUtil.debug(getLastMonth("2022-11"));
//
//    Date date = DateUtil.parseDate("2024-12-1");
//    System.out.println("date:>>"+date);


    // 存储每个 team_name 对应的 team_money 的总和
    Map<String, Integer> teamMoneyMap = new HashMap<>();
    // 原始数据
    String[][] data = {{"下料", "60"}, {"下料", "100"}, {"车厢装配", "20"}, {"车厢装配", "250"},
      {"车厢装配", "140"}, {"车厢装配", "200"}, {"车厢装配", "150"}, {"车厢装配", "200"},
      {"打砂", "150"}, {"喷涂", "150"}, {"喷涂", "100"}};

    // 遍历数据，将相同 team_name 的 team_money 相加
    for (String[] entry : data) {
      String teamName = entry[0];
      int teamMoney = Integer.parseInt(entry[1]);
      if (teamMoneyMap.containsKey(teamName)) {
        teamMoneyMap.put(teamName, teamMoneyMap.get(teamName) + teamMoney);
      } else {
        teamMoneyMap.put(teamName, teamMoney);
      }
    }
    System.out.println(JSONObject.toJSONString(teamMoneyMap));
//    // 使用 Jackson 库将 Map 转换为 JSON 字符串
//    ObjectMapper mapper = new ObjectMapper();
//    try {
//      String json = mapper.writeValueAsString(teamMoneyMap);
//      System.out.println(json);
//    } catch (JsonProcessingException e) {
//      e.printStackTrace();
//    }
  }
}
