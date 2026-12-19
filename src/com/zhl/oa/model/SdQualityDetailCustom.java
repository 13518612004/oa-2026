package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.List;

/**
 * null
 *
 * @author zhl
 * @date 2024-07-12
 */
public class SdQualityDetailCustom extends SdQualityDetail {
  private String qualityData;
  private String processName;
  private String title;
  private String teamName;
  private BigDecimal teamMoney;
  private List<SdQualityDetailCustom> data;
  private String beginDate;
  private String endDate;
  private String contractNo;

  public String getContractNo() {
    return contractNo;
  }

  public void setContractNo(String contractNo) {
    this.contractNo = contractNo;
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

  public List<SdQualityDetailCustom> getData() {
    return data;
  }

  public void setData(List<SdQualityDetailCustom> data) {
    this.data = data;
  }

  public String getTeamName() {
    return teamName;
  }

  public void setTeamName(String teamName) {
    this.teamName = teamName;
  }

  public BigDecimal getTeamMoney() {
    return teamMoney;
  }

  public void setTeamMoney(BigDecimal teamMoney) {
    this.teamMoney = teamMoney;
  }

  public String getTitle() {
    return title;
  }

  public void setTitle(String title) {
    this.title = title;
  }

  public String getProcessName() {
    return processName;
  }

  public void setProcessName(String processName) {
    this.processName = processName;
  }

  public String getQualityData() {
    return qualityData;
  }

  public void setQualityData(String qualityData) {
    this.qualityData = qualityData;
  }
}