package com.zhl.oa.model;

import java.util.List;

/**
 * null
 *
 * @author zhl
 * @date 2022-04-29
 */
public class SdMcostCustom extends SdMcost {

  private String year;
  // 工序id
  private List<String> pords;
  // 工序报产数量
  private List<String> pcounts;

  // 时间起始
  private String beginDate;

  // 时间结束
  private String endDate;
  // 工序名称
  private String pname;

  public String getPname() {
    return pname;
  }

  public void setPname(String pname) {
    this.pname = pname;
  }

  public String getBeginDate() {
    return beginDate;
  }

  public void setBeginDate(String beginDate) {
    this.beginDate = beginDate;
  }

  public String getEndDate() {
    return endDate;
  }

  public void setEndDate(String endDate) {
    this.endDate = endDate;
  }

  public List<String> getPords() {
    return pords;
  }

  public void setPords(List<String> pords) {
    this.pords = pords;
  }

  public List<String> getPcounts() {
    return pcounts;
  }

  public void setPcounts(List<String> pcounts) {
    this.pcounts = pcounts;
  }

  public String getYear() {
    return year;
  }

  public void setYear(String year) {
    this.year = year;
  }

  @Override
  public String toString() {
    return "SdMcostCustom{" +
            "year='" + year + '\'' +
            ", pords=" + pords +
            ", pcounts=" + pcounts +
            ", beginDate='" + beginDate + '\'' +
            ", endDate='" + endDate + '\'' +
            '}';
  }
}