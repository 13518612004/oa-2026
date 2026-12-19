package com.zhl.oa.model;

/**
 * null
 *
 * @author zhl
 * @date 2024-06-06
 */
public class SdTaskDetailCustom extends SdTaskDetail {

  private String beginRecordDate;
  private String endRecordDate;

  public String getBeginRecordDate() {
    return beginRecordDate;
  }

  public void setBeginRecordDate(String beginRecordDate) {
    this.beginRecordDate = beginRecordDate;
  }

  public String getEndRecordDate() {
    return endRecordDate;
  }

  public void setEndRecordDate(String endRecordDate) {
    this.endRecordDate = endRecordDate;
  }
}