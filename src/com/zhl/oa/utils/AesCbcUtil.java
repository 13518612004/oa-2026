package com.zhl.oa.utils;

import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.security.SecureRandom;
import java.util.Base64;

public class AesCbcUtil {
  // ========== 配置项（建议迁移到配置文件） ==========
  // AES-128 密钥 16字节，禁止中文
  private static final String AES_KEY_STR = PropUtil.getString("AES_KEY_STR");
  private static final SecretKeySpec AES_KEY;
  // IV固定块大小16字节
  private static final int IV_BYTE_LEN = 16;
  // 分隔IV与密文
  private static final String SEP = "|";

  static {
    // 预初始化密钥，避免每次重复构建
    AES_KEY = new SecretKeySpec(AES_KEY_STR.getBytes(StandardCharsets.UTF_8), "AES");
  }

  /**
   * AES CBC 加密（动态随机IV）
   * @param data 明文
   * @return url安全密文： iv|cipher
   */
  public static String encrypt(int data) {
    try {
      return encrypt(String.valueOf(data));
    } catch (Exception e) {
      e.printStackTrace();
    }
    return "";
  }

  /**
   * AES CBC 加密（动态随机IV）
   * @param data 明文
   * @return url安全密文： iv|cipher
   */
  public static String encrypt(String data) {
    // 1.随机生成16字节IV
    byte[] ivBytes = new byte[IV_BYTE_LEN];
    SecureRandom random = new SecureRandom();
    random.nextBytes(ivBytes);
    IvParameterSpec ivSpec = new IvParameterSpec(ivBytes);

    try {
      // 2.加密
      Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
      cipher.init(Cipher.ENCRYPT_MODE, AES_KEY, ivSpec);
      byte[] cipherBytes = cipher.doFinal(data.getBytes(StandardCharsets.UTF_8));

      // 3.转URL安全Base64
      String ivBase64 = toUrlSafeBase64(ivBytes);
      String cipherBase64 = toUrlSafeBase64(cipherBytes);

      return ivBase64 + SEP + cipherBase64;
    } catch (Exception e) {
      e.printStackTrace();
    }

    return "";
  }

  /**
   * AES CBC 解密
   * @param cipherText encrypt返回的 iv|cipher 字符串
   */
  public static Integer decryptInt(String cipherText) {
    try {
      return  Integer.valueOf(decrypt(cipherText));
    } catch (Exception e) {
      e.printStackTrace();
    }
    return 0;
  }
  /**
   * AES CBC 解密
   * @param cipherText encrypt返回的 iv|cipher 字符串
   */
  public static String decrypt(String cipherText) {
    String[] parts = cipherText.split("\\|", 2);
    if (parts.length != 2) {
      throw new IllegalArgumentException("密文格式错误");
    }
    String ivBase64 = parts[0];
    String dataBase64 = parts[1];

    // 还原字节
    byte[] ivBytes = fromUrlSafeBase64(ivBase64);
    byte[] cipherBytes = fromUrlSafeBase64(dataBase64);

    try {
      IvParameterSpec ivSpec = new IvParameterSpec(ivBytes);
      Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
      cipher.init(Cipher.DECRYPT_MODE, AES_KEY, ivSpec);
      byte[] rawBytes = cipher.doFinal(cipherBytes);
      return new String(rawBytes, StandardCharsets.UTF_8);
  } catch (Exception e) {
    e.printStackTrace();
  }
    return "";
  }

  // ===================== URL安全Base64 工具 =====================
  private static String toUrlSafeBase64(byte[] data) {
    String base64 = Base64.getEncoder().encodeToString(data);
    return base64.replace("+", "-")
      .replace("/", "_")
      .replace("=", "");
  }

  private static byte[] fromUrlSafeBase64(String str) {
    str = str.replace("-", "+").replace("_", "/");
    // 补齐等号
    int mod = str.length() % 4;
    if (mod > 0) {
      str += "====".substring(mod);
    }
    return Base64.getDecoder().decode(str);
  }

  // 测试main
  public static void main(String[] args) throws Exception {
    String id = "99999991";
    String enc1 = encrypt(id);
    String enc2 = encrypt(id);
    System.out.println("密文1：" + enc1);
    System.out.println("密文2：" + enc2);
    // 同一个id两次加密结果不同
    System.out.println("解密1：" + decrypt(enc1));
    System.out.println("解密2：" + decrypt("bvIlSM4cr3RiTv8m2qR94g|BqyYob6CoWCoIIzxiF8ixw"));



  }


}