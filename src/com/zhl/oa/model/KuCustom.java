package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

public class KuCustom extends Ku{

  // 库龄开始
  private int klb;
  // 库龄结束
  private int kle;
  // 下盘配件
  private String xppj;

  private List<String> listParam;

  private String kuName;
  private String title;
  private String type1;
  private String order1;
  // 物料分类
  private String ptype;
  // 单位名称
  private String unitName;
  private Integer kl;
  private BigDecimal cost;
  // 最后出库日期
  private Date lastOutDate;
  // 最后出库天数
  private Integer lastOutDay;

  /**
   * 仓库名称
   */
  private String ckName;
  /**
   * 供应商名称
   */
  private String gysName;

  public String getCkName() {
    return ckName;
  }

  public void setCkName(String ckName) {
    this.ckName = ckName;
  }

  public String getGysName() {
    return gysName;
  }

  public void setGysName(String gysName) {
    this.gysName = gysName;
  }

  public String getKuName() {
    return kuName;
  }

  public void setKuName(String kuName) {
    this.kuName = kuName;
  }

  public String getTitle() {
    return title;
  }

  public void setTitle(String title) {
    this.title = title;
  }

  public String getType1() {
    return type1;
  }

  public void setType1(String type1) {
    this.type1 = type1;
  }

  public String getOrder1() {
    return order1;
  }

  public void setOrder1(String order1) {
    this.order1 = order1;
  }

  public Integer getKl() {
    return kl;
  }

  public void setKl(Integer kl) {
    this.kl = kl;
  }

  public BigDecimal getCost() {
    return cost;
  }

  public void setCost(BigDecimal cost) {
    this.cost = cost;
  }

  public Date getLastOutDate() {
    return lastOutDate;
  }

  public void setLastOutDate(Date lastOutDate) {
    this.lastOutDate = lastOutDate;
  }

  public Integer getLastOutDay() {
    return lastOutDay;
  }

  public void setLastOutDay(Integer lastOutDay) {
    this.lastOutDay = lastOutDay;
  }

  public String getUnitName() {
    return unitName;
  }

  public void setUnitName(String unitName) {
    this.unitName = unitName;
  }

  public String getPtype() {
    return ptype;
  }

  public void setPtype(String ptype) {
    this.ptype = ptype;
  }

  public int getKlb() {
    return klb;
  }

  public void setKlb(int klb) {
    this.klb = klb;
  }

  public int getKle() {
    return kle;
  }

  public void setKle(int kle) {
    this.kle = kle;
  }

  public String getXppj() {
    return xppj;
  }

  public void setXppj(String xppj) {
    this.xppj = xppj;
  }

  public List<String> getListParam() {
    return listParam;
  }

  public void setListParam(List<String> listParam) {
    this.listParam = listParam;
  }
}
