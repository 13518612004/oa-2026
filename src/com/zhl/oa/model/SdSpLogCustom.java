package com.zhl.oa.model;

/**
 * null
 *
 * @author zhl
 *
 * @date 2021-04-23
 */
public class SdSpLogCustom extends SdSpLog {

  /**
   * 下级审批人
   */
  private Integer xjsp;
  /**
   * 审批阶段名称
   */
  private String spName;

  public String getSpName() {
    return spName;
  }

  public void setSpName(String spName) {
    this.spName = spName;
  }

  public Integer getXjsp() {
    return xjsp;
  }

  public void setXjsp(Integer xjsp) {
    this.xjsp = xjsp;
  }
}