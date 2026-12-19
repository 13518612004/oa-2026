package com.zhl.oa.model;

/**
 * null
 *
 * @author zhl
 * @date 2021-03-30
 */
public class SdRrecordPersonCustom extends SdRrecordPerson {

  // 返利个人姓名
  private String pname;
  // 联系方式
  private String mobile;

  public String getPname() {
    return pname;
  }

  public void setPname(String pname) {
    this.pname = pname;
  }

  public String getMobile() {
    return mobile;
  }

  public void setMobile(String mobile) {
    this.mobile = mobile;
  }
}