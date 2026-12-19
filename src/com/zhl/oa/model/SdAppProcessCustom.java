package com.zhl.oa.model;

/**
 * 审批流程通用
 *
 * @author zhl
 * @date 2023-02-12
 */
public class SdAppProcessCustom extends SdAppProcess {
  private String[] sp1;
  private String[] sp2;
  private String[] sp3;
  private String[] sp4;
  private String[] sp5;
  private String[] sp6;
  // 审批人
  private String spPerson;

  public String getSpPerson() {
    return spPerson;
  }

  public void setSpPerson(String spPerson) {
    this.spPerson = spPerson;
  }

  public String[] getSp1() {
    return sp1;
  }

  public void setSp1(String[] sp1) {
    this.sp1 = sp1;
  }

  public String[] getSp2() {
    return sp2;
  }

  public void setSp2(String[] sp2) {
    this.sp2 = sp2;
  }

  public String[] getSp3() {
    return sp3;
  }

  public void setSp3(String[] sp3) {
    this.sp3 = sp3;
  }

  public String[] getSp4() {
    return sp4;
  }

  public void setSp4(String[] sp4) {
    this.sp4 = sp4;
  }

  public String[] getSp5() {
    return sp5;
  }

  public void setSp5(String[] sp5) {
    this.sp5 = sp5;
  }

  public String[] getSp6() {
    return sp6;
  }

  public void setSp6(String[] sp6) {
    this.sp6 = sp6;
  }
}