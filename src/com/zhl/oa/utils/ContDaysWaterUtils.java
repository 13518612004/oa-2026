package com.zhl.oa.utils;

import javax.imageio.ImageIO;
import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;

public class ContDaysWaterUtils {
  /**
   * @param srcImgPath 源图片路径
   * @param tarImgPath 保存的图片路径
   * @param waterMarkContent 水印内容
   * @param markContentColor 水印颜色
   * @param font 水印字体
   */
  public void addWaterMark(String srcImgPath, String tarImgPath, String waterMarkContent,Color markContentColor,Font font) {

    try {
      InputStream inputStream = PropUtil.class.getClassLoader().getResourceAsStream("days.jpg");
//      File file = new File(inputStream);
//      inputStream.
      byte[] buffer = new byte[inputStream.available()];
      inputStream.read(buffer);

//      File targetFile = new File("src/days.jpg");

      // 读取原图片信息
//      File srcImgFile = new File(srcImgPath);//得到文件
      File srcImgFile = new File("src/days.jpg");//得到文件
      Image srcImg = ImageIO.read(srcImgFile);//文件转化为图片
      int srcImgWidth = srcImg.getWidth(null);//获取图片的宽
      int srcImgHeight = srcImg.getHeight(null);//获取图片的高
      // 加水印
      BufferedImage bufImg = new BufferedImage(srcImgWidth, srcImgHeight, BufferedImage.TYPE_INT_RGB);
      Graphics2D g = bufImg.createGraphics();
      g.drawImage(srcImg, 0, 0, srcImgWidth, srcImgHeight, null);
      g.setColor(markContentColor); //根据图片的背景设置水印颜色
      g.setFont(font);              //设置字体

      //设置水印的坐标
//      int x = srcImgWidth - 2*getWatermarkLength(waterMarkContent, g);
//      int y = srcImgHeight - 2*getWatermarkLength(waterMarkContent, g);
      int x = srcImgWidth - getWatermarkLength(waterMarkContent, g);
      int y = srcImgHeight - getWatermarkLength(waterMarkContent, g);
//      g.drawString(waterMarkContent, x, y);  //画出水印
      g.drawString("华南战区", 20, 230);  //画出水印
      g.dispose();

      Graphics2D g1 = bufImg.createGraphics();
      g1.drawImage(srcImg, 0, 0, srcImgWidth, srcImgHeight, null);
      g1.setColor(markContentColor); //根据图片的背景设置水印颜色
      g1.setFont(font);              //设置字体

      //设置水印的坐标
//      int x = srcImgWidth - 2*getWatermarkLength(waterMarkContent, g);
//      int y = srcImgHeight - 2*getWatermarkLength(waterMarkContent, g);
//      int x = srcImgWidth - getWatermarkLength(waterMarkContent, g);
//      int y = srcImgHeight - getWatermarkLength(waterMarkContent, g);
//      g.drawString(waterMarkContent, x, y);  //画出水印
      g1.drawString("华南战区\n   鲁西区: 1台（新国标）\n\t   河南区：2台（上装)\n华北战区\n  青岛区：1台（骨架）", 120, 300);  //画出水印
      g1.dispose();


      // 输出图片
      FileOutputStream outImgStream = new FileOutputStream(tarImgPath);
      ImageIO.write(bufImg, "jpg", outImgStream);
      System.out.println("添加水印完成");
      outImgStream.flush();
      outImgStream.close();

    } catch (Exception e) {
      // TODO: handle exception
    }
  }

  public int getWatermarkLength(String waterMarkContent, Graphics2D g) {
    return g.getFontMetrics(g.getFont()).charsWidth(waterMarkContent.toCharArray(), 0, waterMarkContent.length());
  }

  public static void main(String[] args) {

    String relativelyPath= System.getProperty("oa.properties");
    System.out.println(relativelyPath);

    Font font = new Font("微软雅黑", Font.PLAIN, 30);                     //水印字体
//    String srcImgPath="D:\\user\\y.jpg"; //源图片地址
    String srcImgPath="D:\\user\\contdays.png"; //源图片地址
    String tarImgPath="D:\\user\\t.jpg"; //待存储的地址
    String waterMarkContent="图片来源：http://blog.";  //水印内容
    Color color=new Color(0,0,0,128);                               //水印图片色彩以及透明度
    new ContDaysWaterUtils().addWaterMark(srcImgPath, tarImgPath, waterMarkContent, color, font);
  }
}
