package com.zhl.oa.model;

import java.util.List;
import java.util.Map;

public class KuoutCustom extends Kuout {

  private List sqcounts;
  private List punits;
  private List<Integer> pids;
  private List<String> yzd;
  private String dateSp;

  // 申请人
  private String sqName;
  // 领料单位
  private String lldw;
  // 物料名称
  private String pName;
  // 物料型号
  private String pType;
  // 物料编号
  private String pNo;
  // 物料单位
  private String pUnit;
  // 申请数量
  private String sqNum;
  // 明细id
  private String klId;
  // 物料id
  private Integer pId;
  // 审批数量列表
  private List<Double> spCounts;

  // 权限
  private String roleStr;
  private List<String> roleList;

  // 审批结果
  private Integer spjg;
  // 合同号
  private String conNO;

  public String getConNO() {
    return conNO;
  }

  public void setConNO(String conNO) {
    this.conNO = conNO;
  }

  public Integer getSpjg() {
    return spjg;
  }

  public void setSpjg(Integer spjg) {
    this.spjg = spjg;
  }

  public List<String> getRoleList() {
    return roleList;
  }

  public void setRoleList(List<String> roleList) {
    this.roleList = roleList;
  }

  public String getRoleStr() {
    return roleStr;
  }

  public void setRoleStr(String roleStr) {
    this.roleStr = roleStr;
  }

  public List<Integer> getPids() {
    return pids;
  }

  public void setPids(List<Integer> pids) {
    this.pids = pids;
  }

  public List<Double> getSpCounts() {
    return spCounts;
  }

  public void setSpCounts(List<Double> spCounts) {
    this.spCounts = spCounts;
  }

  private List<Map> myList;

  public List<Map> getMyList() {
    return myList;
  }

  public void setMyList(List<Map> myList) {
    this.myList = myList;
  }

  public String getpName() {
    return pName;
  }

  public void setpName(String pName) {
    this.pName = pName;
  }

  public String getpType() {
    return pType;
  }

  public void setpType(String pType) {
    this.pType = pType;
  }

  public String getpNo() {
    return pNo;
  }

  public void setpNo(String pNo) {
    this.pNo = pNo;
  }

  public String getpUnit() {
    return pUnit;
  }

  public void setpUnit(String pUnit) {
    this.pUnit = pUnit;
  }

  public String getSqNum() {
    return sqNum;
  }

  public void setSqNum(String sqNum) {
    this.sqNum = sqNum;
  }

  public String getKlId() {
    return klId;
  }

  public void setKlId(String klId) {
    this.klId = klId;
  }

  public Integer getpId() {
    return pId;
  }

  public void setpId(Integer pId) {
    this.pId = pId;
  }

  public String getLldw() {
    return lldw;
  }

  public void setLldw(String lldw) {
    this.lldw = lldw;
  }

  public String getSqName() {
    return sqName;
  }

  public void setSqName(String sqName) {
    this.sqName = sqName;
  }

  public List getSqcounts() {
    return sqcounts;
  }

  public void setSqcounts(List sqcounts) {
    this.sqcounts = sqcounts;
  }

  public List getPunits() {
    return punits;
  }

  public void setPunits(List punits) {
    this.punits = punits;
  }

  public List<String> getYzd() {
    return yzd;
  }

  public void setYzd(List<String> yzd) {
    this.yzd = yzd;
  }

  public String getDateSp() {
    return dateSp;
  }

  public void setDateSp(String dateSp) {
    this.dateSp = dateSp;
  }
}
