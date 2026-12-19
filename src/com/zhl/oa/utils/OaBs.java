package com.zhl.oa.utils;


import org.apache.commons.lang3.StringUtils;

import java.io.UnsupportedEncodingException;
import java.util.Base64;

/**
 * oa加密
 */
public class OaBs {

  /**
   * 解密方式：
   * 1、解密一次 如：xxx,2；
   * 2、加密2次当前日期；
   * 3、拆分字符；
   * 4、解密3次剩余；
   */

  /**
   * Base64加密3次+盐值加密2次，最后加密1次
   *
   * @param str
   * @return
   */
  public static String encode(String str) {
    byte[] data = new byte[0];
    try {
      data = str.getBytes("UTF-8");

      for (int i = 0; i < 3; i++) {
        data = Base64.getEncoder().encode(data);
      }

      String[] s = saltCode();
      return new String(Base64.getEncoder().encode(String.format("%s%s,%s", new String(data), s[0], s[1]).getBytes("UTF-8")));
    } catch (UnsupportedEncodingException e) {
      e.printStackTrace();
    }
    return "";
  }

  /**
   * 加密字符串前加两位
   * @param str
   * @return
   */
  public static String aEncode(String str) {
    String data = encode(str);
    String[] ss = new String[]{"A", "B", "C", "D", "E", "F", "G", "H", "I", "G", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};
    int random =  (int) (Math.random()*10);
    int random2 =  (int) (Math.random()*20);
    System.out.println("hah"+random);
    return ss[random] + ss[random2]+ data;
  }

  /**
   * 获取盐值
   *
   * @return
   */
  private static String[] saltCode() {
    // 循环次数
    int repeat = 0;

    while (repeat == 0) {
      repeat = (int) (Math.random() * 10);
    }

    // 当前日期
    byte[] data = new byte[0];
    try {
      // 当前日期作为盐值
      data = DateUtil.formatDateUnPattern().getBytes("UTF-8");
    } catch (UnsupportedEncodingException e) {
      e.printStackTrace();
    }
    for (int i = 0; i < repeat; i++) {
      data = Base64.getEncoder().encode(data);
    }
    return new String[]{new String(data), String.valueOf(repeat)};
  }

  /**
   * 随机加密（单独行事）
   *
   * @param str 原字符串
   * @param num 加密次数
   * @return 加密后的字符
   */
  public static String encodeRandom(String str, int num) {
    byte[] data = str.getBytes();
    for (int i = 0; i < num; i++) {
      data = Base64.getEncoder().encode(data);
    }
    return new String(data);
  }

  /*public static void main(String[] args) {
   System.out.println(encode("你好"));
    byte[] data = "TlV3eVp6VmhWems9".getBytes();
    for (int i =0; i< 3; i++){
      byte[] decode = Base64.getDecoder().decode(data);
      data = decode;
    }
    System.out.println("解密3次后："+new String(data));
    System.out.println("拆解："+ new String(Base64.getDecoder().decode("VGxWM2VWcDZWbWhXZW1zOVRXcEJlVTFxUVRSTmFrMDksMg==".getBytes())));

    byte[] data2 = "20220823".getBytes();
    for (int i =0; i< 2; i++){
      byte[] decode = Base64.getEncoder().encode(data2);
      data2 = decode;
    }
    System.out.println("日期加密3次："+new String(data2));

    byte[] xxx = "U1hWVE5Ha3JaV0p0VDFNM2RIVlhkV3BQWVVsclJFbDVUVVJqZEZacVdYVmxSM2g2WlVOSlBRPT0=".getBytes();
    for (int i = 0; i < 3; i++){
      xxx = Base64.getDecoder().decode(xxx);
    }
    System.out.println(new String(xxx));
//  }*/
//
//  /**
//   * 解密
//   * @param bStr
//   * @return
//   */
//  public static String decode(String bStr) {
//    bStr = "VGxoQ2FHUjZWbUZrVkdzeFkxVk9TVlJGT1hCUlYyUnNWakpLTWxwWFJtNWhTR3cyWVROYVdrNHllREZaYkVKMFltMUpOR042Vm1saVdHOHhZMFJKZGxSRk9YUmpXRVpRV1ZkV01HRlljSEprYmtadFltNVpNMk16VFRGWFZFcFhUbXQzZVdKUlBUMD1WbTEwWVdFeVVYaFNibEpYWWtad1QxWXdWbUZXUmxsM1drWk9WVTFYZUZsYVJXaExWVVpXVlUxRWF6MD0sNg==";
//    System.out.println(new String(Base64.getDecoder().decode(bStr.getBytes())));
//    return null;
//  }

  /**
   * 标准解密
   * @param str 加密字符
   * @return
   */
  public static String bzDecode(String str) {
    try {
      return new String(Base64.getDecoder().decode(str.getBytes("utf-8"))); //new String(Base64.getMimeDecoder().decode(str));
    } catch (UnsupportedEncodingException e) {
      e.printStackTrace();
    }
    return "";
  }

  /**
   * 解码：bsSalt(加密（1位+加密）)
   * @param str
   * @return
   */
  public static String bsSaltDecode(String str) {

    if (StringUtils.isNotEmpty(str)) {
      Base64.Decoder decoder = Base64.getDecoder();
      // 获取1位+编码
      String d = new String(decoder.decode(str.getBytes()));
      return new String(decoder.decode((d.substring(1)).getBytes()));
    }
    else {
      return "";
    }
  }

  /**
   * 标准加密
   * @param str 原字符
   * @return
   */
  public static String bzEncode(String str) {
    return new String(Base64.getMimeEncoder().encode(str.getBytes()));
  }
  public static void main(String[] args) {
    System.out.println(bsSaltDecode("SE5qYzBNQT09"));
    System.out.println(bzEncode("a6740"));
    System.out.println(bzEncode("aNjc0MA=="));
    System.out.println(bsSaltDecode("YU5qYzBNQT09"));
    System.out.println(aEncode("sd山东省地方f"));
    System.out.println(bzDecode("CFV1hwS1ZXSklUbWxUUjNReFUyNXdkV0pyYkVsaVJ6Vk5Va2N4YzJOdGVIUT1WbXRhYTJReFJuUldiRnBPVmtad1UxWnJWbUZVTVZweVdraHdVRlZVTURrPSw1=="));
  }
}
