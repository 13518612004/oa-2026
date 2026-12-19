package com.zhl.oa.tools;

import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Base64;

public class Base64ToImage {

  public static void main(String[] args) {
    // 示例Base64字符串（这里应该是你的Base64编码的字符串）
    // 注意：这里只是一个示例，你需要替换成你自己的Base64字符串
    String base64Image = "iVBORw0KGgoAAAANSUhEUgAAAAUAAAAFCAYAAACNbyblAAAAHElEQVQI12P4//8/w38GIAXDIBKE0DHxgljNBAAO9TXL0Y4OHwAAAABJRU5ErkJggg==";

    // 假设这是不带MIME头的Base64字符串
    // 如果你的字符串包含MIME头，比如 "data:image/png;base64,..."，你需要先移除它

    // 解码Base64字符串
    byte[] imageBytes = Base64.getDecoder().decode(base64Image);

    // 将字节写入到文件
    try (FileOutputStream fos = new FileOutputStream("d:\\output.png")) { // 根据图片类型修改文件扩展名
      fos.write(imageBytes);
      System.out.println("图片已成功保存为 output.png");
    } catch (IOException e) {
      e.printStackTrace();
    }
  }
}
