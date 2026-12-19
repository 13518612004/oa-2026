package com.zhl.oa.utils;

import net.coobird.thumbnailator.Thumbnails;
import net.coobird.thumbnailator.geometry.Positions;
import org.apache.commons.io.FileUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import javax.imageio.ImageIO;
import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.net.URL;
import java.net.URLDecoder;
import java.util.Objects;
import java.util.UUID;

/**
 *
 * @author zhanglong
 * @date 2020/2/28 14:10
 */
public class ThumbnailsUtil {

  public File handWaterMark(MultipartFile file, String uploadPath, Integer type, String address, String dealerName,
                            String latitudeCommaLongitude, String date) throws IOException {

    // 原文件名
    String originalFilename = file.getOriginalFilename();
    // 原文件扩展名
    String originalFilenameExtension = org.springframework.util.StringUtils.getFilenameExtension(originalFilename);
    // 百度定位静态图文件名
    String baiduStaticImgFileName = UUID.randomUUID() + "." + "png";
    // 新文件名
    String newFileName = UUID.randomUUID() + "." + originalFilenameExtension;

    // ===================== 水印处理 =====================

    File srcImgFile = new File(uploadPath, Objects.requireNonNull(originalFilename));
    Thumbnails.Builder<File> builder = Thumbnails.of(srcImgFile);

    // 1 左上角 库存点报备信息文字水印的原数据准备
    BufferedImage image = handleTextWaterMark(address, dealerName, latitudeCommaLongitude, date);

    // 2 左下角 logo图片水印
    handleLogoImageWaterMark(uploadPath, builder);

    // 3 右下角 百度定位静态图水印
    File baiduStaticImage = handleBaiduStaticImageWaterMark(uploadPath, latitudeCommaLongitude, baiduStaticImgFileName, builder);

    // 最终成品图片
    FileOutputStream outputStream = new FileOutputStream(srcImgFile);
    outputStream.write(file.getBytes());
    outputStream.close();

    // 添加库存点报备信息文字水印
    builder.watermark(Positions.TOP_LEFT, image, 0.8f)
            .toFile(uploadPath + file.getOriginalFilename());

    // 重命名
    File newFile = new File(uploadPath, newFileName);
    boolean b = srcImgFile.renameTo(newFile);
    // 删除文件 => 百度定位静态图
    boolean delete = baiduStaticImage.delete();

    return new File(newFileName);
  }


  /**
   * @return java.awt.image.BufferedImage
   * @throws
   * @description 操纵文字型水印
   * @params [address, dealerName, latitudeCommaLongitude, date]
   */
  private BufferedImage handleTextWaterMark(String address, String dealerName, String latitudeCommaLongitude, String date) {

    final Font font = new Font("微软雅黑", Font.PLAIN, 50);// getSimsunFont();

    BufferedImage image = new BufferedImage(800, 320, BufferedImage.TYPE_INT_RGB);
    Graphics2D g = image.createGraphics();
    image = g.getDeviceConfiguration().createCompatibleImage(800, 320, Transparency.TRANSLUCENT);

    int y = 0;
    int divider30 = 30;

    g = image.createGraphics();
    g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
    g.setColor(Color.red);
    g.setFont(font);

    if (StringUtils.isNotBlank(address)) {
      g.drawString("库存点地址：" + address, 5, y += divider30);
    }

    if (StringUtils.isNotBlank(dealerName)) {
      g.drawString("经销商名称：" + dealerName, 5, y += divider30);
    }

    if (StringUtils.isNotBlank(latitudeCommaLongitude)) {
      g.drawString("经纬度：" + latitudeCommaLongitude, 5, y += divider30);
    }

    if (StringUtils.isNotBlank(date)) {
      g.drawString("拍照时间：" + date, 5, y += divider30);
    }

    g.dispose();
    return image;
  }


  /**
   * @return java.io.File
   * @throws
   * @description 操纵百度定位静态图水印
   * @params [uploadPath, latitudeCommaLongitude, newFileName, builder]
   */
  private File handleBaiduStaticImageWaterMark(String uploadPath, String latitudeCommaLongitude,
                                               String newFileName, Thumbnails.Builder<File> builder)
          throws IOException {

    String mapUrl = ""+//baiduMapUrl + "?ak=" + baiduMapAppKey + "&center=" +
            latitudeCommaLongitude + "&width=300&height=200&zoom=18";

    File baiduStaticImage = new File(uploadPath + newFileName);

    FileUtils.copyURLToFile(new URL(mapUrl), baiduStaticImage);

    builder.watermark(Positions.BOTTOM_RIGHT,
            ImageIO.read(baiduStaticImage), 1);
    return baiduStaticImage;
  }

  /**
   * @return void
   * @throws
   * @description 操纵logo型图片水印
   * @params [uploadPath, builder]
   */
  private void handleLogoImageWaterMark(String uploadPath, Thumbnails.Builder<File> builder) throws IOException {

    // 添加水印 参数分别为（水印位置，水印图片的路径，透明度）
    File logo = new File(URLDecoder.decode(uploadPath, "utf-8"), "logo.png");
    builder.scale(1).watermark(Positions.BOTTOM_LEFT, ImageIO.read(logo), 0.5f);
  }

  /**
   * 图片添加水印
   * @param tileWatermark
   * @return
   */
  public static String watermarkBySingleText(TileWatermark tileWatermark) {

    Color watermarkColor = tileWatermark.getWatermarkColor();
    Integer watermarkDegree = tileWatermark.getWatermarkDegree();
    float watermarkAlpha = tileWatermark.getWatermarkAlpha();
    String watermarkContent = tileWatermark.getWatermarkContent();
    String tileOutputPath = tileWatermark.getTileOutputPath();
    String tileOutputName = tileWatermark.getTileOutputName();
    String tileOutputType = tileWatermark.getTileOutputType();
    String resultinfo = "图片添加单个水印出錯";

    try {
      // 读取原图片信息
      File file = new File(tileWatermark.getTilePath());
      if (!file.isFile()) {
        return file + " 不是一个图片文件!";
      }
      Image tile = ImageIO.read(file);
      int width = tile.getWidth(null);
      int height = tile.getHeight(null);

      // 加水印
      BufferedImage bufferedImage = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);

      // 得到画笔对象
      Graphics2D g = bufferedImage.createGraphics();
      g.drawImage(tile, 0, 0, width, height, null);
      // 设置对线段的锯齿状边缘处理
      // g.setRenderingHint(RenderingHints.KEY_INTERPOLATION,RenderingHints.VALUE_INTERPOLATION_BILINEAR);

      // g.drawImage(tile.getScaledInstance(tile.getWidth(null),tile.getHeight(null), Image.SCALE_SMOOTH), 0, 0, null);

      // 偏移量、字体大小
      int scale = ((int) (width * 0.018) < 40) ?  30 : (int) (width * 0.018);

      System.out.println("width:"+width);
      System.out.println("width:"+scale);

      // 设置水印字体样式
      Font font = new Font("微软雅黑", Font.PLAIN, scale);
      g.setFont(font);

      // 根据图片的背景设置水印颜色
      g.setColor(watermarkColor);
      // 设置水印旋转角度
      if (null != watermarkDegree) {
        // 设置水印旋转
        g.rotate(Math.toRadians(watermarkDegree), (double) bufferedImage.getWidth() / 2, (double) bufferedImage.getHeight() / 2);
      }

      // 设置水印透明度
      g.setComposite(AlphaComposite.getInstance(AlphaComposite.SRC_ATOP, watermarkAlpha));

      // 水印位置
//      int x = width / 2;
//      int y = height / 2;


      int x = 0;
      int y = scale;

      System.out.println("ThumbnailsUtil.watermarkContent:"+watermarkContent);
      g.drawString(watermarkContent, x, y);

      g.dispose();

      // 输出图片
      File sf = new File(tileOutputPath, tileOutputName); //tileOutputName + "." + tileOutputType
      ImageIO.write(bufferedImage, tileOutputType, sf); // 保存图片
      resultinfo = "图片添加单个水印成功";

    } catch (Exception e) {
      e.printStackTrace();
    }

    return resultinfo;
  }

  public static void main(String[] args) {
    ThumbnailsUtil t = new ThumbnailsUtil();

    TileWatermark tw = new TileWatermark();
    tw.setWatermarkColor(new Color(128,128,128));
    tw.setTilePath("D:\\OaSystem\\upload\\images\\20200228\\8e361c5609bc48b68764b30b885ac845.jpg"); //333.jpg  8e361c5609bc48b68764b30b885ac845
    tw.setWatermarkContent("022815572190");
    tw.setTileOutputPath("D:\\OaSystem\\upload\\images\\20200228\\");
    tw.setTileOutputName("8e361c5609bc48b68764b30b885ac845");
    //tw.setTileOutputType("jpg");
    tw.setWatermarkAlpha(1f);
    System.out.println(watermarkBySingleText(tw));
  }

}
