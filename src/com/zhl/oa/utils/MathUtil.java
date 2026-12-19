package com.zhl.oa.utils;

import java.math.BigDecimal;

public class MathUtil {

  /**
   * 转为整数
   * @param object
   * @return
   */
  public static Integer getInteger(Object object) {
    return (object == null) ? 0 : Integer.valueOf(object.toString());
  }

  /**
   * 转为整数
   * @param str
   * @return
   */
  public static Integer getInteger(String str) {
    return (str == null) ? 0 : Integer.valueOf(str.toString());
  }

  /**
   * 返回double
   *
   * @param object
   * @return
   */
  public static Double getDouble(Object object) {
    if (null == object) {
      return 0.0;
    } else {
      return Double.valueOf(object.toString());
    }
  }

  /**
   * 返回1位小数
   * @param object
   * @return
   */
  public static Double getDoubleOne(Object object) {
    BigDecimal bd = new BigDecimal(getDouble(object)).setScale(BigDecimal.ROUND_HALF_UP, 1);
    return  bd.doubleValue();
  }

  /**
   * object转BigDecimal
   * @param object
   * @return
   */
  public static BigDecimal getBigDecimal(Object object) {
    return  new BigDecimal(getDouble(object));
  }

  /**
   * object转BigDecimal，不保留小数
   *
   * @param object
   * @return
   */
  public static BigDecimal getBigDecimalZero(Object object) {
    return  new BigDecimal(getDouble(object)).setScale(BigDecimal.ROUND_HALF_UP, 0);
  }

  /**
   * object转BigDecimal，保留2位小数
   *
   * @param object
   * @return
   */
  public static BigDecimal getBigDecimal2(Object object) {
    return  getBigDecimal(object).setScale(BigDecimal.ROUND_HALF_UP, 2);
  }

  /**
   * object转BigDecimal
   * @param d  Double
   * @return BigDecimal
   */
  public static BigDecimal getBigDecimal(Double d) {
    return  new BigDecimal(d);
  }

  /**
   * 返回数字null to 0
   * @param a
   * @return
   */
  public static BigDecimal getBigDecimal(BigDecimal a) {
    return a == null ? new BigDecimal(0) : a;
  }
}
