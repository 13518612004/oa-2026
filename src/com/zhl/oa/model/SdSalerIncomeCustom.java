package com.zhl.oa.model;

import java.util.List;

public class SdSalerIncomeCustom extends SdSalerIncome {

  // 季度列表
  private List<String> quarters;
  private String areaName;

  public String getAreaName() {
    return areaName;
  }

  public void setAreaName(String areaName) {
    this.areaName = areaName;
  }

  public List<String> getQuarters() {
    return quarters;
  }

  public void setQuarters(List<String> quarters) {
    this.quarters = quarters;
  }
}
