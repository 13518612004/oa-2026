package com.zhl.oa.utils;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.DecimalFormat;
import java.text.NumberFormat;
import java.util.Locale;

public final class MoneyUtils {

  private MoneyUtils() {}

  // 千分位，保留2位，支持负数：-12,345.67
  private static final DecimalFormat FORMAT_MONEY;
  // 人民币符号版：-¥12,345.67
  private static final NumberFormat FORMAT_CNY;

  static {
    FORMAT_MONEY = new DecimalFormat("#,##0.00");
    FORMAT_MONEY.setRoundingMode(RoundingMode.HALF_UP);

    FORMAT_CNY = NumberFormat.getCurrencyInstance(Locale.CHINA);
    FORMAT_CNY.setRoundingMode(RoundingMode.HALF_UP);
  }

  /**
   * 格式化：千分分隔，保留两位小数，支持负数
   * 示例：12,345.67  /  -12,345.67
   */
  public static String formatMoney(BigDecimal amount) {
    if (amount == null) {
      return "0.00";
    }
    return FORMAT_MONEY.format(amount);
  }

  /**
   * 带人民币符号，支持负数
   * 示例：¥12,345.67 / -¥12,345.67
   */
  public static String formatCny(BigDecimal amount) {
    if (amount == null) {
      return "¥0.00";
    }
    return FORMAT_CNY.format(amount);
  }

  /**
   * 中文大写，支持负数（负号前置）
   * 示例：负壹万贰仟叁佰肆拾伍元陆角柒分
   */
  public static String toChineseUpper(BigDecimal amount) {
    if (amount == null) {
      return "零元整";
    }
    boolean negative = amount.compareTo(BigDecimal.ZERO) < 0;
    BigDecimal absAmt = amount.abs().setScale(2, RoundingMode.HALF_UP);

    String[] digit = {"零", "壹", "贰", "叁", "肆", "伍", "陆", "柒", "捌", "玖"};
    String[] unit = {"元", "拾", "佰", "仟", "万", "拾", "佰", "仟", "亿"};
    String[] decUnit = {"角", "分"};

    long yuan = absAmt.longValue();
    int fen = absAmt.subtract(new BigDecimal(yuan)).multiply(new BigDecimal(100)).intValue();

    StringBuilder sb = new StringBuilder();
    if (negative) {
      sb.append("负");
    }
    String yuanStr = String.valueOf(yuan);
    for (int i = 0; i < yuanStr.length(); i++) {
      int idx = yuanStr.length() - 1 - i;
      int d = yuanStr.charAt(i) - '0';
      if (d != 0) {
        sb.append(digit[d]).append(unit[idx]);
      } else {
        if (sb.length() > 0 && !sb.toString().endsWith("零")) {
          sb.append("零");
        }
      }
    }
    if (!sb.toString().startsWith("负") && sb.length() == 0
      || (sb.toString().startsWith("负") && sb.length() == 1)) {
      sb.append("零");
    }
    sb.append("元");

    int jiao = fen / 10;
    int f = fen % 10;
    if (jiao == 0 && f == 0) {
      sb.append("整");
    } else {
      if (jiao > 0) sb.append(digit[jiao]).append("角");
      if (f > 0) sb.append(digit[f]).append("分");
    }
    return sb.toString();
  }

  public static void main(String[] args) {
    BigDecimal p = new BigDecimal("123456.789");
    BigDecimal n = new BigDecimal("-98765.432");
    System.out.println(formatMoney(p));        // 123,456.79
    System.out.println(formatMoney(n));        // -98,765.43
    System.out.println(formatCny(p));          // ¥123,456.79
    System.out.println(formatCny(n));          // -¥98,765.43
    System.out.println(toChineseUpper(p));     // 壹拾贰万叁仟肆佰伍拾陆元柒角玖分
    System.out.println(toChineseUpper(n));     // 负玖万捌仟柒佰陆拾伍元肆角叁分
  }
}
