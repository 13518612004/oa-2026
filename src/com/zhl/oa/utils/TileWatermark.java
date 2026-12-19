package com.zhl.oa.utils;

import java.awt.*;

/**
 *
 * @author zhanglong
 * @date 2020/2/28 14:59
 */
public class TileWatermark {
  //需要加水印的瓦片路径
  private String tilePath;
  //添加水印后瓦片输出路径
  private String tileOutputPath;
  //输出瓦片名称
  private String tileOutputName;
  //输出瓦片类型
  private String tileOutputType;
  //水印文字内容
  private String watermarkContent;
  //水印文字位置
  private String watermarkPosition;
  //水印文字字体类型
  private String watermarkFontType;
  //水印文字字体风格
  private String watermarkFontStyle;
  //水印文字字体大小
  private Integer watermarkFontSize;
  //水印文字颜色
  private Color watermarkColor;
  //水印文字旋转角度,null表示不旋转
  private Integer watermarkDegree;
  //水印文字透明度
  private float watermarkAlpha;

  public String getTilePath() {
    return tilePath;
  }

  public void setTilePath(String tilePath) {
    this.tilePath = tilePath;
  }

  public String getTileOutputPath() {
    return tileOutputPath;
  }

  public void setTileOutputPath(String tileOutputPath) {
    this.tileOutputPath = tileOutputPath;
  }

  public String getTileOutputName() {
    return tileOutputName;
  }

  public void setTileOutputName(String tileOutputName) {
    this.tileOutputName = tileOutputName;
  }

  public String getTileOutputType() {
    return tileOutputType;
  }

  public void setTileOutputType(String tileOutputType) {
    this.tileOutputType = tileOutputType;
  }

  public String getWatermarkContent() {
    return watermarkContent;
  }

  public void setWatermarkContent(String watermarkContent) {
    this.watermarkContent = watermarkContent;
  }

  public String getWatermarkPosition() {
    return watermarkPosition;
  }

  public void setWatermarkPosition(String watermarkPosition) {
    this.watermarkPosition = watermarkPosition;
  }

  public String getWatermarkFontType() {
    return watermarkFontType;
  }

  public void setWatermarkFontType(String watermarkFontType) {
    this.watermarkFontType = watermarkFontType;
  }

  public String getWatermarkFontStyle() {
    return watermarkFontStyle;
  }

  public void setWatermarkFontStyle(String watermarkFontStyle) {
    this.watermarkFontStyle = watermarkFontStyle;
  }

  public Integer getWatermarkFontSize() {
    return watermarkFontSize;
  }

  public void setWatermarkFontSize(Integer watermarkFontSize) {
    this.watermarkFontSize = watermarkFontSize;
  }

  public Color getWatermarkColor() {
    return watermarkColor;
  }

  public void setWatermarkColor(Color watermarkColor) {
    this.watermarkColor = watermarkColor;
  }

  public Integer getWatermarkDegree() {
    return watermarkDegree;
  }

  public void setWatermarkDegree(Integer watermarkDegree) {
    this.watermarkDegree = watermarkDegree;
  }

  public float getWatermarkAlpha() {
    return watermarkAlpha;
  }

  public void setWatermarkAlpha(float watermarkAlpha) {
    this.watermarkAlpha = watermarkAlpha;
  }
}
