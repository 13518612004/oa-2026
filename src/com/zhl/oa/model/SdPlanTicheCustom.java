package com.zhl.oa.model;

import java.util.List;

public class SdPlanTicheCustom extends SdPlanTiche {

  // 预提车日期字符串
  private String ytcrqStr;

  // 提交人员
  private String addName;

  // 提车明细列表
  private List tcmxList;

  // 发车人
  private String fcName;

  // 接收人
  private String jsName;

  public String getFcName() {
    return fcName;
  }

  public void setFcName(String fcName) {
    this.fcName = fcName;
  }

  public String getJsName() {
    return jsName;
  }

  public void setJsName(String jsName) {
    this.jsName = jsName;
  }

  public List getTcmxList() {
    return tcmxList;
  }

  public void setTcmxList(List tcmxList) {
    this.tcmxList = tcmxList;
  }

  public String getAddName() {
    return addName;
  }

  public void setAddName(String addName) {
    this.addName = addName;
  }

  public String getYtcrqStr() {
    return ytcrqStr;
  }

  public void setYtcrqStr(String ytcrqStr) {
    this.ytcrqStr = ytcrqStr;
  }
}
