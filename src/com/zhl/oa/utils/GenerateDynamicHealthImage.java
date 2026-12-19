package com.zhl.oa.utils;

import com.alibaba.fastjson.JSON;

import javax.imageio.ImageIO;
import java.awt.*;
import java.awt.geom.Rectangle2D;
import java.awt.image.BufferedImage;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

public class GenerateDynamicHealthImage {
//  Log log = LogFactory.getLog(GenerateDynamicHealthImage.class);

  public static final String colon = "：";

  /**
   * 生成图片方法
   *
   * @param data
   * @author zhl
   */
  public static BufferedImage generateImage(Map<String, Object> data) {
    InputStream inputStream = PropUtil.class.getClassLoader().getResourceAsStream("images/days.jpg");
    Font font = new Font("微软雅黑", Font.PLAIN, 30);
    int start_point_x = 20;
    int start_point_y = 260;
//    System.out.println("战区:" + JSON.toJSONString(data.get("zone")));
    try {

      Image image = ImageIO.read(inputStream);
      int height = image.getHeight(null);
      int width = image.getWidth(null);
      int text_x = 0;
      int text_y = 0;
      Color color = new Color(89, 89, 89);
      BufferedImage bufferedImage = new BufferedImage(width, height,
              BufferedImage.TYPE_INT_RGB);
      Graphics2D graphics = bufferedImage.createGraphics();
      //文字去锯齿
      graphics.drawImage(image, 0, 0, width, height, null);
      graphics.setRenderingHint(RenderingHints.KEY_ANTIALIASING,
              RenderingHints.VALUE_ANTIALIAS_ON);
      graphics.setRenderingHint(RenderingHints.KEY_STROKE_CONTROL,
              RenderingHints.VALUE_STROKE_NORMALIZE);
      graphics.setRenderingHint(RenderingHints.KEY_RENDERING,
              RenderingHints.VALUE_RENDER_QUALITY);

      BasicStroke basicStroke = new BasicStroke(20, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND);
      graphics.setStroke(basicStroke);

      Map<String, Integer> taskMap = (Map<String, Integer>) data.get("task");

      if (null != taskMap) {
        // 完成率
        Integer rate = taskMap.get("rate");

        // 任务展示
        graphics.setFont(font);
        graphics.setColor(color);
        graphics.drawString("任务量", start_point_x, start_point_y);

        Color red = new Color(167, 36, 26);

        // 完成率超过100，显示超额量，颜色为红色
        if (rate > 100) {
          graphics.setColor(red);
          graphics.drawString("超额量", start_point_x + 350, start_point_y);
        } else {
          graphics.drawString("剩余量", start_point_x + 350, start_point_y);
        }
        // 剩余量
        graphics.drawString(taskMap.get("last") + "", start_point_x + 380, start_point_y + 45);

        // 标准进度条
        graphics.setPaint(red);
        //声明并创建矩形对象，矩形的左上角是(120，285)，宽是250，高是40
        // 进度条长度
        int widthStander = 250;
        Rectangle2D rect2 = new Rectangle2D.Double(120, 285, widthStander, 20);
        graphics.draw(rect2);

        // 完成进度条
        // 超额完成进度条变红色
        Color jdColor = (rate < 100) ? new Color(76, 194, 255) : red;
        // 计算进度条长度100
        int length = (rate <= 100) ? (widthStander * rate / 100) : widthStander;
        graphics.setPaint(jdColor);
        graphics.drawString("完成率", start_point_x + 180, start_point_y);
        Rectangle2D rect = new Rectangle2D.Double(120, 285, length, 20);
        graphics.draw(rect);

        // 完成率
        graphics.setColor(Color.WHITE);
        graphics.setFont(new Font("微软雅黑", Font.BOLD, 24));
        graphics.drawString(taskMap.get("rate") + "%", 225, start_point_y + 45);

        graphics.setFont(font);
        graphics.setColor(color);
        // 任务量
        graphics.drawString(taskMap.get("total") + "", start_point_x + 10, start_point_y + 45);


        basicStroke = new BasicStroke(1, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND);
        graphics.setStroke(basicStroke);
        color = new Color(171, 171, 171);
        graphics.setColor(color);
        graphics.drawLine(20, start_point_y + 65, 470, start_point_y + 65);

        graphics.setFont(font);
        text_x = start_point_x; // 文字x
        text_y = start_point_y + 100; // 文字y

        Map<String, Object> zoneMap = (Map<String, Object>) data.get("zone");
        if (null != zoneMap) {
          // 战区
          for (String zone : zoneMap.keySet()) {
            text_x = start_point_x;
            text_y += 10;
            color = new Color(89, 89, 89);
            Font fontZone = new Font("微软雅黑", Font.BOLD, 30);
            graphics.setColor(color);
            graphics.setFont(fontZone);
            graphics.drawString(zone + colon, text_x, text_y);

            graphics.setFont(font);
            Map<String, Object> areaMap = (Map<String, Object>) zoneMap.get(zone);

            text_x += 30;
            text_y += 45;

            int areaFlag = 0;
            // 区域
            for (String area : areaMap.keySet()) {
              System.out.println("区域：" + area);

              color = new Color(167, 36, 27);
              graphics.setColor(color);
              graphics.drawString(area + colon, text_x, text_y);

              text_x += 135;
              areaFlag++;

              Map<String, Integer> detailMap = (Map<String, Integer>) areaMap.get(area);
              int flag = 0;
              // 明细
              for (String detail : detailMap.keySet()) {
                if (flag > 0) {
                  text_y += 40;
                }
                graphics.drawString(detailMap.get(detail) + "台（" + detail + "）", text_x, text_y);
                flag++;

                System.out.println(detailMap.get(detail) + "台（" + detail + "）");
              }
              flag = 0;
              text_x -= 135;

              if (areaFlag > 0) {
                text_y += 40;
              }
            }
            areaFlag = 0;
          }

          // 显示总台数
          ;
          color = new Color(255, 255, 255);
          graphics.setFont(new Font("微软雅黑", Font.BOLD, 50));
          graphics.setColor(color);
          int total = (int) data.get("total");
          graphics.drawString(((total < 10) ? "  " : "") + total + "台", 555, 610);
        } else {
          // 今日无订单
          text_x = start_point_x + 70;
          text_y += 120;
          Font fontZone = new Font("微软雅黑", Font.BOLD, 40);
          graphics.setColor(new Color(167, 36, 26));
          graphics.setFont(fontZone);
          graphics.drawString("今日暂无定单！", text_x, text_y);
        }

        // 显示日期
        color = new Color(255, 255, 255);
        graphics.setColor(color);
        graphics.setFont(font);
        graphics.drawString(data.get("today") + "", 500, 730);
      }
      /*System.out.println("图片添加文字完成" + width + "---" + height);
      String outPath = "D:\\user\\testImage1.png";
      FileOutputStream fileOutputStream = new FileOutputStream(outPath);
      ImageIO.write(bufferedImage, "png", fileOutputStream);
      fileOutputStream.flush();
      fileOutputStream.close();*/

      return bufferedImage;
    } catch (IOException e) {
      e.printStackTrace();
      // ("io exception :" + e);
    }
    return new BufferedImage(0, 0, BufferedImage.TYPE_INT_RGB);
  }

  public static void main(String[] args) {
    Font font = new Font("微软雅黑", Font.PLAIN, 30);
    String inPath = "D:\\user\\contdays.png";
    String outPath = "D:\\user\\testImage1.png";
		/*String inPath = "D:/TestGenerateImage/DynamicImage/Test.jpg";
		String outPath = "D:/TestGenerateImage/DynamicImage/Test1.jpg";*/

    String[][] textConent = {
            {"华南战区", "鲁西区：1台（新国标）,鲁东区：2台（上装）"},
            {"华北战区", "鲁西区：1台（新国标）,鲁东区：2台（上装）"},
            {"华北战区", "鲁西区：1台（新国标）,鲁东区：2台（上装）"}
    };

    int x = 20;
    int y = 270;
//    new GenerateDynamicHealthImage().generateImage(inPath, outPath,
//            textConent, font, x, y);

//    String a = "{\"华南战区\":{\"鲁西区\":{\"新国标\":1,\"骨架车\":1}},\"华北战区\":{\"青岛区\":{\"新国标\":1,\"单车\":1}},\"首达公司\":{\"首达区\":{\"新国标\":2,\"上装\":1,\"骨架车\":1,\"单车\":2,\"厢式车\":1,\"平板车\":1,\"侧翻自卸\":1}}}";
//    JSONObject jsonObject = JSON.parseObject(a);
//    System.out.println(jsonObject);


    Map<String, Object> data = new HashMap<>();


    Map<String, Object> area1 = new HashMap<>();
    Map<String, Integer> d1 = new HashMap<>();
    d1.put("单车", 1);
    d1.put("新国标", 1);
    area1.put("青岛区", d1);
    data.put("华北战区", area1);

    Map<String, Object> area2 = new HashMap<>();
    Map<String, Integer> d2 = new HashMap<>();
    d2.put("骨架车", 1);
    d2.put("新国标", 1);
    area2.put("鲁西区", d2);
    data.put("华南战区", area2);

    Map<String, Object> area3 = new HashMap<>();
    Map<String, Integer> d3 = new HashMap<>();
    d3.put("上装", 1);
    d3.put("侧翻自卸", 1);
    d3.put("单车", 2);
    d3.put("厢式车", 1);
    d3.put("平板车", 1);
    d3.put("新国标", 2);
    d3.put("骨架车", 1);
    area3.put("首达区", d3);
    Map<String, Object> area4 = new HashMap<>();
    Map<String, Integer> d4 = new HashMap<>();
    d4.put("平板车", 1);
    d4.put("新国标", 2);
    d4.put("骨架车", 1);
    area4.put("大客户", d4);


    data.put("首达大区", area3);
//    data.get("首达大区").put(area4)
//    data.put("首达大区", area4);

    ((Map<String, Object>) data.get("首达大区")).put("大客户", d4);

    Map<String, Integer> taskMap = new HashMap<>();
    int total = 206;
    int rate = 108;
    int last = Math.abs(206 - total * rate / 100);
    taskMap.put("total", total);
    taskMap.put("last", last);
    taskMap.put("rate", rate);



    Map<String, Object> ddd = new HashMap<>();
    ddd.put("zone", data);
    ddd.put("total", 13);
    ddd.put("today", "2022年12月28日");
    ddd.put("task", taskMap);

//
//    Map<String, Integer> d4 = new HashMap<>();
//    Map<String, Integer> d5 = new HashMap<>();
//    Map<String, Integer> d6 = new HashMap<>();


    System.out.println(JSON.toJSONString(ddd));
    new GenerateDynamicHealthImage().generateImage(ddd);
  }
}
