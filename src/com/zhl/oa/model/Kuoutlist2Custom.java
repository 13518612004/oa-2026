package com.zhl.oa.model;

import java.util.List;

public class Kuoutlist2Custom extends Kuoutlist2 {

  private String typeFlag;
  private String title;
  private List<String> sortList;
  private String dateBegin;
  private String dateEnd;
  private String lldw;
  private String lldwName;
  private String sortStr;
  private String pname;
  private String yearMonth;
  private int dayly;
  private int total ;
  private String ptype;
  private String areaName;
  private String today;

  public String getToday() {
    return today;
  }

  public void setToday(String today) {
    this.today = today;
  }

  public String getAreaName() {
    return areaName;
  }

  public void setAreaName(String areaName) {
    this.areaName = areaName;
  }

  public String getPtype() {
    return ptype;
  }

  public void setPtype(String ptype) {
    this.ptype = ptype;
  }

  public String getYearMonth() {
    return yearMonth;
  }

  public void setYearMonth(String yearMonth) {
    this.yearMonth = yearMonth;
  }

  public int getDayly() {
    return dayly;
  }

  public void setDayly(int dayly) {
    this.dayly = dayly;
  }

  public int getTotal() {
    return total;
  }

  public void setTotal(int total) {
    this.total = total;
  }

  public String getTitle() {
    return title;
  }

  public void setTitle(String title) {
    this.title = title;
  }

  public String getLldwName() {
    return lldwName;
  }

  public void setLldwName(String lldwName) {
    this.lldwName = lldwName;
  }

  public String getPname() {
    return pname;
  }

  public void setPname(String pname) {
    this.pname = pname;
  }

  public String getSortStr() {
    return sortStr;
  }

  public void setSortStr(String sortStr) {
    this.sortStr = sortStr;
  }

  public List<String> getSortList() {
    return sortList;
  }

  public void setSortList(List<String> sortList) {
    this.sortList = sortList;
  }

  public String getDateBegin() {
    return dateBegin;
  }

  public void setDateBegin(String dateBegin) {
    this.dateBegin = dateBegin;
  }

  public String getDateEnd() {
    return dateEnd;
  }

  public void setDateEnd(String dateEnd) {
    this.dateEnd = dateEnd;
  }

  public String getLldw() {
    return lldw;
  }

  public void setLldw(String lldw) {
    this.lldw = lldw;
  }

  public String getTypeFlag() {
    return typeFlag;
  }

  public void setTypeFlag(String typeFlag) {
    this.typeFlag = typeFlag;
  }

  @Override
  public String toString() {
    return "Kuoutlist2Custom{" +
            "typeFlag='" + typeFlag + '\'' +
            ", title='" + title + '\'' +
            ", sortList=" + sortList +
            ", dateBegin='" + dateBegin + '\'' +
            ", dateEnd='" + dateEnd + '\'' +
            ", lldw='" + lldw + '\'' +
            ", lldwName='" + lldwName + '\'' +
            ", sortStr='" + sortStr + '\'' +
            ", pname='" + pname + '\'' +
            '}';
  }
}
