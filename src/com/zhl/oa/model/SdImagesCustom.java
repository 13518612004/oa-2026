package com.zhl.oa.model;

import java.io.InputStream;
import java.util.List;

public class SdImagesCustom extends SdImages {

  // 输入流
  private InputStream inputStream;

  // 后缀名
  private String suffix;

  // 文件名
  private String fileName;

  // 文件大小
  private Long fileSize;

  // 图片id集合
  private List<String> images;

  // 修改日期yyyy-MM-dd HH:mm:ss
  private String updateStr;

  public String getUpdateStr() {
    return updateStr;
  }

  public void setUpdateStr(String updateStr) {
    this.updateStr = updateStr;
  }

  public List<String> getImages() {

    return images;
  }

  public void setImages(List<String> images) {
    this.images = images;
  }

  public Long getFileSize() {
    return fileSize;
  }

  public void setFileSize(Long fileSize) {
    this.fileSize = fileSize;
  }

  public String getFileName() {
    return fileName;
  }

  public void setFileName(String fileName) {
    this.fileName = fileName;
  }

  public String getSuffix() {
    return suffix;
  }

  public void setSuffix(String suffix) {
    this.suffix = suffix;
  }

  public InputStream getInputStream() {
    return inputStream;
  }

  public void setInputStream(InputStream inputStream) {
    this.inputStream = inputStream;
  }
}
