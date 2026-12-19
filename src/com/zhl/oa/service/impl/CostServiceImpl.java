package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson2.JSONObject;
import com.zhl.oa.mapper.SdDataFileMapper;
import com.zhl.oa.mapper.custom.KuinlistMapperCustom;
import com.zhl.oa.mapper.custom.SdContractMapperCustom;
import com.zhl.oa.mapper.custom.SdDataFileMapperCustom;
import com.zhl.oa.model.SdContractCustom;
import com.zhl.oa.model.SdDataFile;
import com.zhl.oa.service.CostService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.python.jline.internal.Log;

import java.io.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.temporal.TemporalAdjusters;
import java.util.*;

public class CostServiceImpl implements CostService {

  private KuinlistMapperCustom kuinlistMapperCustom;
  private SdContractMapperCustom sdContractMapperCustom;
  private SdDataFileMapper sdDataFileMapper;
  private SdDataFileMapperCustom sdDataFileMapperCustom;

  public SdDataFileMapper getSdDataFileMapper() {
    return sdDataFileMapper;
  }

  public void setSdDataFileMapper(SdDataFileMapper sdDataFileMapper) {
    this.sdDataFileMapper = sdDataFileMapper;
  }

  public SdDataFileMapperCustom getSdDataFileMapperCustom() {
    return sdDataFileMapperCustom;
  }

  public void setSdDataFileMapperCustom(SdDataFileMapperCustom sdDataFileMapperCustom) {
    this.sdDataFileMapperCustom = sdDataFileMapperCustom;
  }

  public SdContractMapperCustom getSdContractMapperCustom() {
    return sdContractMapperCustom;
  }

  public void setSdContractMapperCustom(SdContractMapperCustom sdContractMapperCustom) {
    this.sdContractMapperCustom = sdContractMapperCustom;
  }

  public KuinlistMapperCustom getKuinlistMapperCustom() {
    return kuinlistMapperCustom;
  }

  public void setKuinlistMapperCustom(KuinlistMapperCustom kuinlistMapperCustom) {
    this.kuinlistMapperCustom = kuinlistMapperCustom;
  }

  // TODO: 成本导入
  public Map<String, Object> updateKuinCostNew(Map<String, Object> costData) {

    LogUtil.debug(JSONObject.toJSONString(costData));
    String msg = "恭喜您，成本导入成功！";
    Double totalCost = 0.0;

    try {

//    2211(20221210)操作员：韩晓娟
      String yprice = this.getLastYearMonth();
//      String sysbz = yprice + "(" + DateUtil.formatDateUnPattern() + ")操作员：admin（当前登陆人员）";
      String sysbz = yprice + "(" + DateUtil.formatDateUnPattern() + ")操作员：" + costData.get("operator");

      // 列要求：合同号，成本价，备注
//      String[] title = new String[]{"contractNo", "cost", "remark"};
      String[] title = new String[]{"contractNo", "cost"};
//      List<Map<String, Object>> costList = ExcelUtil.readExcel(title, ".xlsx", new FileInputStream("D:\\入库成本\\入库成本" + yprice + ".xlsx"));
      List<Map<String, Object>> costList = ExcelUtil.readExcel(title, (String) costData.get("ext"), (InputStream) costData.get("file"));


      LogUtil.debug("上传的文件：》》》" + JSONObject.toJSONString(costList));
      // 查询上月入库的合同
      List<SdContractCustom> contractList = this.sdContractMapperCustom.selectKuinByDate(this.clacLastMonthBeginAndEnd());

      // 数量核对
      if (costList != null && contractList != null && costList.size() != contractList.size()) {
        throw new Exception("上传合同数量：" + costList.size() + "与系统入库合同数量" + contractList.size()+"不对应！");
      }

      List<Map<String, Object>> newCost = new ArrayList<>();

      // 加入参数
      for (Map<String, Object> costMap : costList) {
        boolean flag = false;
        String contractNo = costMap.get("contractNo").toString();

        for (SdContractCustom contract : contractList
        ) {
          if (contractNo.equals(contract.getContractNo())) {
            flag = true;
          }
        }

        if (!flag) {
          throw new Exception("上传合同号：" + contractNo + "不在系统入库中！");
        }

        costMap.put("yprice", yprice);
        costMap.put("sysbz", sysbz);
      }

      for (int i = 0; i < costList.size(); i++) {
        Map<String, Object> costMap = costList.get(i);

        costMap.put("yprice", yprice);
        costMap.put("sysbz", sysbz);
        totalCost += Double.valueOf(costMap.get("cost").toString());
        newCost.add(costMap);
        if ((i % 50 == 0) || (i == costList.size() - 1)) {
          // 执行导入操作
          this.kuinlistMapperCustom.batchUpdateCost(newCost);
          LogUtil.debug("成本合计：" + totalCost);
          newCost = new ArrayList<>();
          LogUtil.debug("新cost大小：" + newCost.size() + "--i:" + i);
        }
      }

      LogUtil.debug("costList 明细：" + JSONObject.toJSONString(costList));

      // 执行导入操作
//    int xx = this.kuinlistMapperCustom.batchUpdateCost(costList);
      LogUtil.debug(">>>>>>>>>>>>>> 数据更新成功。。。。。。。。。。。。。。。");
    } catch (Exception e) {
      OaUtil.rollBack(e);
      e.printStackTrace();
      msg = e.getMessage();
    }


    Map<String, Object> resultMap = new HashMap<>();

    resultMap.put("msg", msg);
    resultMap.put("totalCost", totalCost);

    return resultMap;
  }

  /**
   * 计算上个月第一天和最后一天日期
   *
   * @return
   */
  private Map<String, String> clacLastMonthBeginAndEnd() {
    // 1、获取当前日期
    LocalDate today = LocalDate.now();
    // 获取上个月的第一天
    LocalDate lastMonthFirstDay = today.minusMonths(1).with(TemporalAdjusters.firstDayOfMonth());
    // 获取上个月的最后一天
    LocalDate lastMonthEndDay = today.minusMonths(1).with(TemporalAdjusters.lastDayOfMonth());

    Map<String, String> lastMonthBeginAndEnd = new HashMap<>();
    lastMonthBeginAndEnd.put("kuinBeginDate", lastMonthFirstDay.toString());
    lastMonthBeginAndEnd.put("kuinEndDate", lastMonthEndDay.toString());
    LogUtil.debug("计算日期：" + JSONObject.toJSONString(lastMonthBeginAndEnd));
    return lastMonthBeginAndEnd;
  }

  /**
   * 根据当前系统日期获取上个月的年月
   *
   * @return
   */
  private String getLastYearMonth() {
    // 1. 获取当前日期
    LocalDate currentDate = LocalDate.now();

    // 2. 计算前一个月的日期（这里取前一个月的第一天，避免月份天数差异影响）
    LocalDate lastMonth = currentDate.minusMonths(1)
      .with(TemporalAdjusters.firstDayOfMonth());

    // 3. 定义格式器：yyMM（两位年份 + 两位月份）
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyMM");

    // 4. 格式化并输出结果
    String lastMonthStr = lastMonth.format(formatter);
//    System.out.println("当前月份的前一个月（yyMM格式）：" + lastMonthStr);

    return lastMonthStr;
  }

  @Override
  public Map<String, Object> updateKuinCost(Map<String, Object> costData) {

    // 提示信息
    String msg = "";

    // 差异数据list
    List<Map<String, Object>> diffDataList = new ArrayList<>();

    try {
      LogUtil.debug("操作员：" + costData.get("operator"));

      String[] title = new String[]{"ord", "carType", "count", "cost"};
      List<Map<String, Object>> uploadCostlist = ExcelUtil.readExcel(title, (String) costData.get("ext"), (InputStream) costData.get("file"));

      msg = (String) uploadCostlist.get(0).get("msg");

      if (StringUtils.isEmpty(msg)) {

        // 读取总入库数和有效车型和数量
        Map<String, Object> costInfo = this.getCostInfo(uploadCostlist);

        // 总入库数
        Integer sumCount = (Integer) costInfo.get("sumCount");
        // 有效成本数据
        List<Map<String, Object>> costList = (List<Map<String, Object>>) costInfo.get("costList");

        Map<String, String> params = new HashMap<>();
        params.put("yprice", DateUtil.formatShortYearMonth(DateUtil.parseDate((costData.get("yearMonth") + "-01"))));
        params.put("sort", CodeUtil.FOUR + "");

        // 查询车型和数量
        List<Map<String, Object>> sysCostList = this.kuinlistMapperCustom.selectByInitCost(params);

        if (sysCostList.size() == 0) {
          msg = "成本年月【" + costData.get("yearMonth") + "】查无资料！";

        }
        else {
          if (sysCostList.size() > costList.size()) {

            diffDataList = this.compareCost(costList, sysCostList);
            msg = "【系统车型总数】大于【上传车型总数】，上传失败!";
          }
          else if (sysCostList.size() < costList.size()) {

            diffDataList = this.compareSysCost(costList, sysCostList);
            msg = "【上传车型总数】大于【系统车型总数】，上传失败!";
          }
          else {
            int sumSysCost = this.getSumCostCount(sysCostList);

            // 导入的和系统中数量对比
            if ((sumSysCost == sumCount) && this.checkCostList(costList, sysCostList)) {

              // 加入参数
              for (Map<String, Object> costMap : costList) {

                costMap.put("yprice", params.get("yprice"));
                costMap.put("sort", params.get("sort"));
                costMap.put("sysbz", params.get("yprice") + "(" + DateUtil.formatDateUnPattern() + ")操作员：" + costData.get("operator"));
              }
              // 执行导入操作
               this.kuinlistMapperCustom.batchUpdate(costList);
              LogUtil.debug(">>>>>>>>>>>>>> 更新成功。。。。。。。。。。。。。。。");

              // 检验录入数据
              for (Map<String, Object> costMap : costList) {

                Map<String, Object> sysCostMap = this.getKuinlistMapperCustom().selectPriceByParam(costMap);

                if (sysCostMap != null) {

                  String costOrd = (String) costMap.get("ord");
                  String sysOrd = sysCostMap.get("ord") + "";
                  BigDecimal cost = new BigDecimal((String) costMap.get("cost")).setScale(2, BigDecimal.ROUND_HALF_UP);
                  BigDecimal sysCost = ((BigDecimal) sysCostMap.get("cost")).setScale(2, BigDecimal.ROUND_HALF_UP);

                  if (costOrd.equals(sysOrd) && cost.equals(sysCost)) {
                    costMap.put("sysCost", sysCostMap.get("cost"));
                  } else {
                    msg = "2";
                  }
                } else {
                  msg = "2";
                }
              }

              diffDataList = costList;

              if (null == msg) {
                msg = "1";
              }
            } else {

              // 数量不一样
              msg = "系统总数【" + sumSysCost + "】，上传总数【" + sumCount + "】，明细有差异，上传失败!";
              diffDataList = this.compareCost(costList, sysCostList);
            }
          }
        }
      } else {
        LogUtil.debug("异常数据：" + msg);
        msg += "异常数据：" + msg;
      }
    } catch (Exception e) {

      msg += "系统异常，请联系系统管理员！";
      OaUtil.rollBack(e);
    }

    Map<String, Object> resultMap = new HashMap<>();

    resultMap.put("msg", msg);
    resultMap.put("diffDataList", diffDataList);

    return resultMap;
  }

  /**
   * ord相同的添加数量
   *
   * @param costList
   * @param sysCostList
   * @return
   */
  private List<Map<String, Object>> compareCost(List<Map<String, Object>> costList, List<Map<String, Object>> sysCostList) {

    for (Map<String, Object> sysMap : sysCostList) {
      Integer sysOrd = (Integer) sysMap.get("ord");

      for (int i = 0; i < costList.size(); i++) {

        if ((costList.get(i).get("ord")).equals(sysOrd + "")) {
          sysMap.put("count", costList.get(i).get("count"));
          // 移除相同项目
          costList.remove(i);
          break;
        }
      }
    }

    // 如果上传列表中有的车辆在系统列表中没有的，加到系统列表中显示
    for (Map<String, Object> costMap : costList) {
      sysCostList.add(costMap);
    }

    return sysCostList;
  }

  /**
   * 上传数据跟系统数据对比
   *
   * @param costList
   * @param sysCostList
   * @return
   */
  private List<Map<String, Object>> compareSysCost(List<Map<String, Object>> costList, List<Map<String, Object>> sysCostList) {
    for (Map<String, Object> costMap : costList) {
      String costOrd = (String) costMap.get("ord");

      for (int i = 0; i < sysCostList.size(); i++) {

        if (costOrd.equals(sysCostList.get(i).get("ord") + "")) {
          costMap.put("sysCount", sysCostList.get(i).get("sysCount"));

          // 移除相同项目
          sysCostList.remove(i);
          break;
        }
      }
    }

    // 如果系统列表中有的车型在上传列表中没有的，加到上传列表中显示
    for (Map<String, Object> sysMap : sysCostList) {
      costList.add(sysMap);
    }

    return costList;
  }

  /**
   * 比较车型的数量，只要有一个对比不上，则返回false
   *
   * @param costList
   * @param sysCostList
   * @return
   */
  private boolean checkCostList(List<Map<String, Object>> costList, List<Map<String, Object>> sysCostList) {

    boolean flag = true;

    for (Map<String, Object> sysMap : sysCostList) {
      String sysOrd = sysMap.get("ord") + "";
      String sysCount = sysMap.get("sysCount") + "";

      int flagCount = 0;
      for (Map<String, Object> costMap : costList) {

        if (costMap.get("ord").equals(sysOrd)) {
          sysMap.put("count", costMap.get("count"));
          if (costMap.get("count").equals(sysCount)) {
            break;
          } else {
            return false;
          }
        }

        flagCount++;
      }

      // 记录比较个数，如果上传的车型列表中没有系统中对应该车型，则跳出循环返回false
      if (flagCount == costList.size()) {
        flag = false;
      } else {
        flagCount = 0;
      }
    }

    return flag;
  }

  /**
   * 读取总入库数和有效车型和数量
   *
   * @param uploadCostlist
   * @return
   */
  private Map<String, Object> getCostInfo(List<Map<String, Object>> uploadCostlist) {
    String str = "";

    // 总入库车辆
    int sumCount = 0;

    Map<String, Object> costInfoMap = new HashMap<>();

    // 有效成本数据
    List<Map<String, Object>> costList = new ArrayList<>();

    for (Map<String, Object> map : uploadCostlist) {

      // 车辆ord
      String ord = (String) map.get("ord");
      // 成本价
      String cost = (String) map.get("cost");
      // 车型数量
      String count = ((String) map.get("count")).trim();

      if (StringUtils.isNotEmpty(ord) && StringUtils.isNotEmpty(cost) && StringUtils.isNotEmpty(count)) {

        Map<String, Object> costMap = new HashMap<>();
        costMap.put("cost", cost.trim());
        costMap.put("ord", ord);
        costMap.put("count", count);
        costMap.put("carType", map.get("carType"));
        sumCount += (count.matches("[0-9]+")) ? Integer.valueOf(count) : 0;

        costList.add(costMap);
      }

      str = ("序号" + map.get("ord") +
        " 车型:" + map.get("carType") +
        " 数量:" + map.get("count") +
        " 成本价:" + map.get("cost") + "\n\t");
    }

    LogUtil.debug("读取的成本数据:\n\t" + str);

    costInfoMap.put("sumCount", sumCount);
    costInfoMap.put("costList", costList);

    return costInfoMap;
  }

  /**
   * 获取系统中入库的总数量
   *
   * @param sysCostList
   * @return
   */
  private int getSumCostCount(List<Map<String, Object>> sysCostList) {

    int sumCostCount = 0;

    for (Map<String, Object> sysMap : sysCostList) {
      sumCostCount += (Integer) sysMap.get("sysCount");
    }
    return sumCostCount;
  }

  @Override
  public BaseResult uploadConNos(Map<String, Object> costData) {

    // 提示信息
    String msg = "";
    // 差异数据list
    List<Map<String, Object>> diffDataList = new ArrayList<>();

    BaseResult br = new BaseResult();
    try {
      LogUtil.debug("参数：" + JSON.toJSONString(costData));

      Map<String, Object> params = new HashMap<>(16);
      // 获取传入年月的第一天
      Date date = DateUtil.parseDate(costData.get("yearMonth") + "-01");
      params.put("dateBegin", DateUtil.formatDate(date));
      // 获取传入年月最后一天
      Calendar c = Calendar.getInstance();
      c.setTime(date);
      c.set(Calendar.DAY_OF_MONTH, c.getActualMaximum(Calendar.DAY_OF_MONTH));
      params.put("dateEnd", DateUtil.formatDate(c.getTime()));

      String fileNameHead = DateUtil.formatShortYearMonth(c.getTime());
      String fileName = PropUtil.getString("sc.xpjwc.path") + "下盘件完成" + fileNameHead + ".xlsx";


      SdDataFile sdDataFile = new SdDataFile();
      // 上传类型
      sdDataFile.setType(PropUtil.getInt("sc.xpjwc.type"));
      sdDataFile.setUploadDate(costData.get("yearMonth").toString());
      // 根据年月查询生成的数据
      List<SdDataFile> sdDataFiles = this.sdDataFileMapperCustom.selectByYearMoth(sdDataFile);
      LogUtil.debug("保存完成" + sdDataFiles.size());
      if (sdDataFiles.size() == 0) {
        sdDataFile.setAddress(fileName);
        sdDataFile.setVersion(CodeUtil.ONE);

      } else if (sdDataFiles.size() == 1) {
        SdDataFile dataFile = sdDataFiles.get(0);
        dataFile.setDel(CodeUtil.TWO);
        dataFile.setRemark("重新上传，覆盖此版本。" + DateUtil.formatDate(new Date()));
        // 删除上一版本
        this.sdDataFileMapper.updateByPrimaryKey(dataFile);

        sdDataFile.setVersion(dataFile.getVersion() + 1);
        fileName = PropUtil.getString("sc.xpjwc.path") + "下盘件完成" + fileNameHead + "-V" + sdDataFile.getVersion() + ".xlsx";
        sdDataFile.setAddress(fileName);
      }

      sdDataFile.setCount(CodeUtil.ZERO);
      sdDataFile.setDownloadLog("");
      sdDataFile.setRemark("");
      sdDataFile.setDel(CodeUtil.ONE);
      sdDataFile.setCreateUser(Integer.parseInt(costData.get("createUser").toString()));
      sdDataFile.setCreateDate(new Date());
      // 新增上传的文件信息
      this.sdDataFileMapper.insert(sdDataFile);

      // 读取上传的表格数据
      String[] title = new String[]{"contractNo"};
      List<Map<String, Object>> uploadCostlist = ExcelUtil.readExcel(title, (String) costData.get("ext"), (InputStream) costData.get("file"));
      LogUtil.debug("数据行数：" + uploadCostlist.size());
      ArrayList<String> conNoList = new ArrayList<>();
      for (Map<String, Object> map : uploadCostlist) {
        LogUtil.debug(map.get("contractNo"));
        conNoList.add(map.get("contractNo").toString());
      }
      LogUtil.debug("合同号list：" + JSON.toJSONString(conNoList));
      params.put("contractNos", conNoList);

      List<Map<String, Object>> xpjDataDyList = this.sdContractMapperCustom.selectXpjWc(params);
      LogUtil.debug("当月数量：" + xpjDataDyList.size());

      // 查询当月数据
      params.remove("dateBegin");
      params.remove("dateEnd");
      // 查询全月数据
      List<Map<String, Object>> xpjDataList = this.sdContractMapperCustom.selectXpjWc(params);
      LogUtil.debug("全月数量：" + xpjDataList.size());
      // 写入下盘件完成文件
      this.writeXpjWc(xpjDataList, xpjDataDyList, fileName);
      // 文件上传成功！
      br.setMsg(PropUtil.getMsg("M003"));
    } catch (Exception e) {
      br.setStatus(false);
      br.setMsg(OaUtil.rollBack(e));
    }
    return br;
  }

  /**
   * 上传提车合同号
   *
   * @param costData
   * @return
   */
  @Override
  public BaseResult uploadTcConNos(Map<String, Object> costData) {

    BaseResult br = new BaseResult();

    try {
      LogUtil.debug("参数：" + JSON.toJSONString(costData));
      String yearMonth = costData.get("yearMonth").toString();

      // 根据生日或的yyMM
      String fileNameHead = DateUtil.formatShortYearMonth(DateUtil.parseDate(yearMonth + "-01"));
      String fileName = PropUtil.getString("sc.tcwc.path") + "提车完成" + fileNameHead + ".xlsx";

      SdDataFile sdDataFile = new SdDataFile();
      // 上传类型
      sdDataFile.setType(PropUtil.getInt("sc.tcwc.type"));
      sdDataFile.setUploadDate(yearMonth);
      // 根据年月查询生成的数据
      List<SdDataFile> sdDataFiles = this.sdDataFileMapperCustom.selectByYearMoth(sdDataFile);
      LogUtil.debug("保存完成" + sdDataFiles.size());
      if (sdDataFiles.size() == 0) {
        sdDataFile.setAddress(fileName);
        sdDataFile.setVersion(CodeUtil.ONE);
      } else if (sdDataFiles.size() == 1) {
        SdDataFile dataFile = sdDataFiles.get(0);
        dataFile.setDel(CodeUtil.TWO);
        dataFile.setRemark("重新上传，覆盖此版本。" + DateUtil.formatDate(new Date()));
        // 删除上一版本
        this.sdDataFileMapper.updateByPrimaryKey(dataFile);

        sdDataFile.setVersion(dataFile.getVersion() + 1);
        fileName = PropUtil.getString("sc.tcwc.path") + "提车完成" + fileNameHead + "-V" + sdDataFile.getVersion() + ".xlsx";
        sdDataFile.setAddress(fileName);
      }

      sdDataFile.setCount(CodeUtil.ZERO);
      sdDataFile.setDownloadLog("");
      sdDataFile.setRemark("");
      sdDataFile.setDel(CodeUtil.ONE);
      sdDataFile.setCreateUser(Integer.parseInt(costData.get("createUser").toString()));
      sdDataFile.setCreateDate(new Date());
      // 新增上传的文件信息
      this.sdDataFileMapper.insert(sdDataFile);

      // 读取上传的表格数据
      String[] title = new String[]{"contractNo"};
      List<Map<String, Object>> uploadCostlist = ExcelUtil.readExcel(title, (String) costData.get("ext"), (InputStream) costData.get("file"));
      LogUtil.debug("数据行数：" + uploadCostlist.size());
      ArrayList<String> conNoList = new ArrayList<>();
      for (Map<String, Object> map : uploadCostlist) {
//        LogUtil.debug(map.get("contractNo"));
        // 若获取合同号为空，则跳出循环
        if (map.get("contractNo") != null && map.get("contractNo").toString().length() > 0) {
          conNoList.add(map.get("contractNo").toString());
        } else {
          break;
        }
      }
      LogUtil.debug("合同号list：" + JSON.toJSONString(conNoList));

      // 查询全月数据
      List<Map<String, Object>> tcWcList = this.sdContractMapperCustom.selectTcWc(conNoList);
      LogUtil.debug("tcWcList：" + JSON.toJSONString(tcWcList));
      LogUtil.debug("提车数量：" + tcWcList.size());
      // 写入提车完成文件
      XSSFWorkbook workbook = new XSSFWorkbook();
      XSSFSheet sheet = workbook.createSheet("提车数据");

      String header = "销售区域,经销商,仓库,合同号,车型,样式,新旧,成交价,运杂费,合计返利,上装成本,用于核对";
      String[] headers = header.split(",");
      Integer[] widths = new Integer[]{2 * 5 * 256, 4 * 5 * 256, 2 * 5 * 256, 3 * 5 * 256, 3 * 5 * 256, 5 * 5 * 256, 5 * 256, 2 * 4 * 256, 2 * 5 * 256, 2 * 5 * 256, 3 * 4 * 256, 3 * 4 * 256};
      // 表头
      XSSFRow row = sheet.createRow(0);
      for (int i = 0; i < headers.length; i++) {
        XSSFCell cell = row.createCell(i);
        cell.setCellStyle(ExcelUtil.getStyleHeader(workbook, cell));
        cell.setCellValue(headers[i]);
        sheet.setColumnWidth(i, widths[i]);
      }
      // 从第二行开始写数据
      for (int i = 0; i < tcWcList.size(); i++) {
        Map<String, Object> data = tcWcList.get(i);
        Log.debug("合同号:" + data.get("合同号"));
        XSSFRow rows = sheet.createRow(i + 1);
        XSSFCell cell1;
        cell1 = rows.createCell(0);
        cell1.setCellValue(ExcelUtil.parseString(data.get(headers[0])));
        cell1.setCellStyle(ExcelUtil.getStyleCenter(workbook, cell1));

        XSSFCell cell2;
        cell2 = rows.createCell(1);
        cell2.setCellValue(ExcelUtil.parseString(data.get(headers[1])));
        cell2.setCellStyle(ExcelUtil.getStyleLeft(workbook, cell2));

        XSSFCell cell3 = rows.createCell(2);
        cell3.setCellValue(ExcelUtil.parseString(data.get(headers[2])));
        cell3.setCellStyle(ExcelUtil.getStyleCenter(workbook, cell3));

        XSSFCell cell4 = rows.createCell(3);
        cell4.setCellValue(ExcelUtil.parseString(data.get(headers[3])));
        cell4.setCellStyle(ExcelUtil.getStyleCenter(workbook, cell4));

        XSSFCell cell5 = rows.createCell(4);
        cell5.setCellValue(ExcelUtil.parseString(data.get(headers[4])));
        cell5.setCellStyle(ExcelUtil.getStyleLeft(workbook, cell5));

        XSSFCell cell6 = rows.createCell(5);
        cell6.setCellValue(ExcelUtil.parseString(data.get(headers[5])));
        cell6.setCellStyle(ExcelUtil.getStyleLeft(workbook, cell6));

        /*Object xj = data.get(headers[6]);
        String xjStr = "旧";
        if (xj == null || xj.toString().equals(CodeUtil.ZERO+"")) {
          xjStr = "新";
        }*/

        int xj = Integer.valueOf(data.get(headers[6]).toString());
        String xjStr = ((xj == CodeUtil.ZERO)) ? "新" : "旧";

        XSSFCell cell7 = rows.createCell(6);
        cell7.setCellValue(ExcelUtil.parseString(xjStr));
        cell7.setCellStyle(ExcelUtil.getStyleCenter(workbook, cell7));

        XSSFCell cell8 = rows.createCell(7);
        cell8.setCellValue(ExcelUtil.parseDouble(data.get(headers[7])));
        cell8.setCellStyle(ExcelUtil.getStyleRight(workbook, cell8));

        XSSFCell cell9 = rows.createCell(8);
        cell9.setCellValue(ExcelUtil.parseDouble(data.get(headers[8])));
        cell9.setCellStyle(ExcelUtil.getStyleRight(workbook, cell9));

        XSSFCell cell10 = rows.createCell(9);
        cell10.setCellValue(ExcelUtil.parseDouble(data.get(headers[9])));
        cell10.setCellStyle(ExcelUtil.getStyleRight(workbook, cell10));

        XSSFCell cell11 = rows.createCell(10);
        cell11.setCellValue(ExcelUtil.parseDouble(data.get(headers[10])));
        cell11.setCellStyle(ExcelUtil.getStyleRight(workbook, cell11));

        XSSFCell cell12 = rows.createCell(11);
        cell12.setCellValue(ExcelUtil.parseDouble(data.get(headers[11])));
        cell12.setCellStyle(ExcelUtil.getStyleRight(workbook, cell12));
      }

      FileOutputStream fos = new FileOutputStream(fileName);
      workbook.write(fos);
      fos.close();

      // 文件上传成功！
      br.setMsg(PropUtil.getMsg("M003"));
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }
    return br;
  }

  /**
   * 将查询的”下盘件完成全“和“下盘件完成当月”写入文件
   *
   * @param xpjDataList
   * @param xpjDataDyList
   * @param fileName
   * @throws FileNotFoundException
   */
  private void writeXpjWc(List<Map<String, Object>> xpjDataList, List<Map<String, Object>> xpjDataDyList, String fileName) throws IOException {

//    InputStream inputStream = new FileInputStream("");
    XSSFWorkbook workbook = new XSSFWorkbook();
    XSSFSheet sheet1 = workbook.createSheet("全部");
    this.writeXpjWcSheet(workbook, sheet1, xpjDataList);
    XSSFSheet sheet2 = workbook.createSheet("当月");
    this.writeXpjWcSheet(workbook, sheet2, xpjDataDyList);

    FileOutputStream fos = new FileOutputStream(fileName);
    workbook.write(fos);
    fos.close();
  }

  private void writeXpjWcSheet(XSSFWorkbook workbook, XSSFSheet sheet, List<Map<String, Object>> xpjDataList) {
    XSSFRow row1 = sheet.createRow(0);
    // 表头
    String[] header1 = new String[]{"销售区域", "经销商", "合同号", "成交价", "客户返利", "上装成本", "下盘件成本"};
    Integer[] widths = new Integer[]{8 * 256, 25 * 256, 12 * 256, 8 * 256, 10 * 256, 10 * 256, 12 * 256};
    for (int i = 0; i < header1.length; i++) {
      XSSFCell cell = row1.createCell(i);
      cell.setCellStyle(ExcelUtil.getStyleHeader(workbook, cell));
      cell.setCellValue(header1[i]);
      sheet.setColumnWidth(i, widths[i]);
    }

    for (int i = 0; i < xpjDataList.size(); i++) {
      Map<String, Object> data = xpjDataList.get(i);
      XSSFRow row = sheet.createRow(i + 1);

      XSSFCell cell0 = row.createCell(0);
      cell0.setCellValue(ExcelUtil.parseString(data.get("销售区域")));
      cell0.setCellStyle(ExcelUtil.getStyleCenter(workbook, cell0));

      XSSFCell cell1 = row.createCell(1);
      cell1.setCellValue(ExcelUtil.parseString(data.get("经销商")));
      cell1.setCellStyle(ExcelUtil.getStyleLeft(workbook, cell1));

      XSSFCell cell2 = row.createCell(2);
      cell2.setCellValue(ExcelUtil.parseString(data.get("合同号")));
      cell2.setCellStyle(ExcelUtil.getStyleCenter(workbook, cell2));

      XSSFCell cell3 = row.createCell(3);
      cell3.setCellValue(ExcelUtil.parseInt(data.get("成交价")));
      cell3.setCellStyle(ExcelUtil.getStyleRight(workbook, cell3));

      XSSFCell cell4 = row.createCell(4);
      cell4.setCellValue(ExcelUtil.parseInt(data.get("客户返利")));
      cell4.setCellStyle(ExcelUtil.getStyleRight(workbook, cell4));

      XSSFCell cell5 = row.createCell(5);
      cell5.setCellValue(ExcelUtil.parseDouble(data.get("上装成本")));
      cell5.setCellStyle(ExcelUtil.getStyleRight(workbook, cell5));

      XSSFCell cell6 = row.createCell(6);
      cell6.setCellValue(ExcelUtil.parseDouble(data.get("下盘件成本")));
      cell6.setCellStyle(ExcelUtil.getStyleRight(workbook, cell6));

//      XSSFCell cell7 = row.createCell(0);
//      cell7.setCellValue(ExcelUtil.parseString(data.get("销售区域")));
//      cell7.setCellStyle(ExcelUtil.getStyleCenter(workbook, cell7));

//      row.createCell(1).setCellValue(ExcelUtil.parseString(data.get("经销商")));
//      row.createCell(2).setCellValue(ExcelUtil.parseString(data.get("合同号")));
//      row.createCell(3).setCellValue(ExcelUtil.parseInt(data.get("成交价")));
//      row.createCell(4).setCellValue(ExcelUtil.parseInt(data.get("客户返利")));
//      row.createCell(5).setCellValue(ExcelUtil.parseDouble(data.get("上装成本")));
//      row.createCell(6).setCellValue(ExcelUtil.parseDouble(data.get("下盘件成本")));
    }
  }

  /**
   * 获取文件路径
   *
   * @param sdDataFile
   * @return
   */
  @Override
  public String queryFileName(SdDataFile sdDataFile) {
    List<SdDataFile> sdDataFiles = this.sdDataFileMapperCustom.selectByYearMoth(sdDataFile);
    if (sdDataFiles.size() == 1) {
      return sdDataFiles.get(0).getAddress();
    }
    return null;
  }
}
