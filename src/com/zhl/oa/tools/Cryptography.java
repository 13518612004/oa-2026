package com.zhl.oa.tools;

import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;
import java.util.Arrays;
import java.util.Base64;

public class Cryptography {

  private static final String KEY = "Passw0rd"; // 加解密密钥，可以自定义

  public static void main(String[] args) {
    String originText = "Hello World!"; // 原始文本
    String encryptedText = encrypt(originText); // 加密后的文本
    String decryptedText = decrypt(encryptedText); // 解密后的文本

    System.out.println("原始文本：" + originText);
    System.out.println("加密后文本：" + encryptedText);
    System.out.println("解密后文本：" + decryptedText);
  }

  /**
   * 对字符串进行加密
   *
   * @param sourceText 要加密的字符串
   * @return 加密后的字符串
   */
  public static String encrypt(String sourceText) {
    try {
      SecretKeySpec secretKeySpec = createSecretKey(KEY);
      Cipher cipher = Cipher.getInstance("AES/ECB/PKCS5Padding");
      byte[] byteContent = sourceText.getBytes("utf-8");
      cipher.init(Cipher.ENCRYPT_MODE, secretKeySpec);
      byte[] result = cipher.doFinal(byteContent);
      return Base64.getEncoder().encodeToString(result);
    } catch (Exception e) {
      e.printStackTrace();
      return null;
    }
  }

  /**
   * 对字符串进行解密
   *
   * @param encryptedText 要解密的字符串
   * @return 解密后的字符串
   */
  public static String decrypt(String encryptedText) {
    try {
      SecretKeySpec secretKeySpec = createSecretKey(KEY);
      Cipher cipher = Cipher.getInstance("AES/ECB/PKCS5Padding");
      cipher.init(Cipher.DECRYPT_MODE, secretKeySpec);
      byte[] result = Base64.getDecoder().decode(encryptedText);
      byte[] original = cipher.doFinal(result);
      return new String(original, "utf-8");
    } catch (Exception e) {
      e.printStackTrace();
      return null;
    }
  }

  /**
   * 根据密钥生成一个加密用的SecretKeySpec对象
   *
   * @param key 密钥字符串
   * @return SecretKeySpec对象
   */
  private static SecretKeySpec createSecretKey(String key) {
    try {
      byte[] keyBytes = Arrays.copyOf(key.getBytes(), 16);
      SecretKeySpec secretKeySpec = new SecretKeySpec(keyBytes, "AES");
      return secretKeySpec;
    } catch (Exception e) {
      e.printStackTrace();
      return null;
    }
  }
}
