package com.zhl.oa.tools;

import org.apache.commons.codec.binary.Base64;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/**
 * E签宝上传文件前获取文件的MD5值
 */
public class ContentMd5 {

  public static void main(String[] args) {
    String filePath = "D:/测试文件.pdf";
    String fileContentMD5 = getFileContentMD5(filePath);
    System.out.println("文件Content-MD5值:" + fileContentMD5);
  }

  /***
   * 计算文件的Content-MD5
   * @param filePath 文件路径
   * @return
   */
  public static String getFileContentMD5(String filePath) {
    // 获取文件MD5的二进制数组（128位）
    byte[] bytes = getFileMD5Bytes128(filePath);
    // 对文件MD5的二进制数组进行base64编码
    return new String(Base64.encodeBase64(bytes));
  }

  /***
   * 获取文件MD5-二进制数组（128位）
   *
   * @param filePath
   * @return
   * @throws IOException
   */
  public static byte[] getFileMD5Bytes128(String filePath) {
    FileInputStream fis = null;
    byte[] md5Bytes = null;
    try {
      File file = new File(filePath);
      fis = new FileInputStream(file);
      MessageDigest md5 = MessageDigest.getInstance("MD5");
      byte[] buffer = new byte[1024];
      int length = -1;
      while ((length = fis.read(buffer, 0, 1024)) != -1) {
        md5.update(buffer, 0, length);
      }
      md5Bytes = md5.digest();
      fis.close();
    } catch (FileNotFoundException e) {
      System.out.println(e.getMessage());
      e.printStackTrace();
    } catch (NoSuchAlgorithmException e) {
      System.out.println(e.getMessage());
      e.printStackTrace();
    } catch (IOException e) {
      System.out.println(e.getMessage());
      e.printStackTrace();
    }
    return md5Bytes;
  }
}
