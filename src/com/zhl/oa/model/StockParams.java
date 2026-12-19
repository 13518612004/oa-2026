package com.zhl.oa.model;

import java.math.BigDecimal;

/**
 * <pre>
 * description: 库存查看字段
 * author: zhanglong
 * date: 2020/7/24 11:47
 * </pre>
 *
 * @param
 * @return
 **/
public class StockParams {

  private Integer listid; // 合同lsitid
  private String ht; // 合同编号
  private String gg; // 规格
  private String cx; // 车型
  private String ys; // 颜色
  private String lb; // 栏板
  private String hm; // 后门
  private String qy; // 区域
  private String db; // 底板
  private String bh; // 板簧
  private String ck; // 仓库
  private String qm; // 汽贸
  private String zj; // 轴距
  private BigDecimal dj; // 定金
  private Integer kl; // 库龄
  private Integer ccling; // 库龄
  private String kh; // 客户
  private String gjxz; // 工具箱左
  private String gjxy; // 工具箱右
  private String licDate; // 上户日期
  private BigDecimal price1; // 成本

  public BigDecimal getPrice1() {
    return price1;
  }

  public void setPrice1(BigDecimal price1) {
    this.price1 = price1;
  }

  public Integer getCcling() {
    return ccling;
  }

  public void setCcling(Integer ccling) {
    this.ccling = ccling;
  }

  public String getLicDate() {
    return licDate;
  }

  public void setLicDate(String licDate) {
    this.licDate = licDate;
  }

  public Integer getListid() {
    return listid;
  }

  public void setListid(Integer listid) {
    this.listid = listid;
  }

  public BigDecimal getDj() {
    return dj;
  }

  public void setDj(BigDecimal dj) {
    this.dj = dj;
  }

  public String getHt() {
    return ht;
  }

  public void setHt(String ht) {
    this.ht = ht;
  }

  public String getGg() {
    return gg;
  }

  public void setGg(String gg) {
    this.gg = gg;
  }

  public String getCx() {
    return cx;
  }

  public void setCx(String cx) {
    this.cx = cx;
  }

  public String getYs() {
    return ys;
  }

  public void setYs(String ys) {
    this.ys = ys;
  }

  public String getLb() {
    return lb;
  }

  public void setLb(String lb) {
    this.lb = lb;
  }

  public String getHm() {
    return hm;
  }

  public void setHm(String hm) {
    this.hm = hm;
  }

  public String getQy() {
    return qy;
  }

  public void setQy(String qy) {
    this.qy = qy;
  }

  public String getDb() {
    return db;
  }

  public void setDb(String db) {
    this.db = db;
  }

  public String getBh() {
    return bh;
  }

  public void setBh(String bh) {
    this.bh = bh;
  }

  public String getCk() {
    return ck;
  }

  public void setCk(String ck) {
    this.ck = ck;
  }

  public String getQm() {
    return qm;
  }

  public void setQm(String qm) {
    this.qm = qm;
  }

  public String getZj() {
    return zj;
  }

  public void setZj(String zj) {
    this.zj = zj;
  }

  public Integer getKl() {
    return kl;
  }

  public void setKl(Integer kl) {
    this.kl = kl;
  }

  public String getKh() {
    return kh;
  }

  public void setKh(String kh) {
    this.kh = kh;
  }

  public String getGjxz() {
    return gjxz;
  }

  public void setGjxz(String gjxz) {
    this.gjxz = gjxz;
  }

  public String getGjxy() {
    return gjxy;
  }

  public void setGjxy(String gjxy) {
    this.gjxy = gjxy;
  }
}