package com.zhl.oa.tools;

import com.alibaba.fastjson2.JSONObject;
import com.zhl.oa.model.SdContractListCustom;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.PropUtil;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.*;

/**
 * 计算工期后5日内剩余产能
 */
public class CalcDeliveryDate {

  // 日期格式化器，统一日期格式
  private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd");
  // 单日总产能
  private static final int DAILY_TOTAL_CAPACITY = PropUtil.getInt("contract.duration.count");

  public static void main(String[] args) {
    // 1. 初始化原始排产数据（从需求中提取的数据集）
    List<SdContractListCustom> originalData = null; // initOriginalData();

    // 2. 按日期分组，计算每日rate总和
    Map<LocalDate, BigDecimal> dailyRateSumMap = calculateDailyRateSum(originalData);

    // 3. 生成9月1日-9月15日的完整日期范围
    List<LocalDate> dateRange = generateDateRange(
      LocalDate.of(2026, 9, 1),
      LocalDate.of(2026, 9, 15)
    );

    // 4. 计算每日剩余产能并输出结果
   /* System.out.println("日期\t\t当日rate总和\t当日剩余产能");
    System.out.println("----------------------------------------");
    for (LocalDate date : dateRange) {
      int rateSum = dailyRateSumMap.getOrDefault(date, 0);
      int remainingCapacity = DAILY_TOTAL_CAPACITY - rateSum;
      System.out.printf("%s\t\t%d\t\t%d%n",
        date.format(DATE_FORMATTER), rateSum, remainingCapacity);
    }*/
  }

  public static List<SdContractListCustom> getDeleveryDates(List<SdContractListCustom> originalData, LocalDate begin, LocalDate end) {

    List<LocalDate> dateRange = generateDateRange(begin, end);

    // 4. 计算每日剩余产能并输出结果
    System.out.println("日期\t\t当日rate总和\t当日剩余产能");
    System.out.println("----------------------------------------");

    Map<LocalDate, BigDecimal> dailyRateSumMap = calculateDailyRateSum(originalData );

    List<SdContractListCustom> deliveryDateList = new ArrayList<>();

    for (LocalDate date : dateRange) {
      BigDecimal rateSum = dailyRateSumMap.getOrDefault(date, BigDecimal.ZERO);
      BigDecimal remainingCapacity = BigDecimal.valueOf(DAILY_TOTAL_CAPACITY).subtract(rateSum);
//      System.out.printf("%s\t\t%d\t\t%d%n",
//        date.format(DATE_FORMATTER), rateSum, remainingCapacity);

      SdContractListCustom delivery = new SdContractListCustom();
      delivery.setCcrqStr(date.format(DATE_FORMATTER));
      delivery.setRate(remainingCapacity);
      deliveryDateList.add(delivery);
    }

    LogUtil.debug("5日工期数据："+ JSONObject.toJSONString(deliveryDateList));
    return deliveryDateList;
  }

  /**
   * 按日期分组，计算每日rate总和
   */
  private static Map<LocalDate, BigDecimal> calculateDailyRateSum(List<SdContractListCustom> dataList) {
    Map<LocalDate, BigDecimal> sumMap = new HashMap<>();
    for (SdContractListCustom data : dataList) {
      LocalDate date = data.getCcrq().toInstant()
        .atZone(ZoneId.of("Asia/Shanghai"))
        .toLocalDate();
      // rate为null时按0计算
      BigDecimal rate = data.getRate() == null ? BigDecimal.ZERO : data.getRate();
      sumMap.put(date, (sumMap.getOrDefault(date, BigDecimal.ZERO).add(rate)));
    }
    return sumMap;
  }

  /**
   * 生成指定起止日期的完整日期列表
   */
  private static List<LocalDate> generateDateRange(LocalDate startDate, LocalDate endDate) {
    List<LocalDate> dateList = new ArrayList<>();
    LocalDate currentDate = startDate;
    while (!currentDate.isAfter(endDate)) {
      dateList.add(currentDate);
      currentDate = currentDate.plusDays(1);
    }
    return dateList;
  }
}
