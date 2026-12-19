package com.zhl.oa.model;

import java.util.List;

/**
 * null
 *
 * @author zhl
 * @date 2024-07-01
 */
public class SdQualityModelCustom extends SdQualityModel {

  // 工序ids
  private List<String> processIds;
  private String processName;
  // 合同id
  private Integer contractId;
  private Integer qualityJd;
  private Integer finalQuality;

  public Integer getQualityJd() {
    return qualityJd;
  }

  public void setQualityJd(Integer qualityJd) {
    this.qualityJd = qualityJd;
  }

  public Integer getFinalQuality() {
    return finalQuality;
  }

  public void setFinalQuality(Integer finalQuality) {
    this.finalQuality = finalQuality;
  }

  public Integer getContractId() {
    return contractId;
  }

  public void setContractId(Integer contractId) {
    this.contractId = contractId;
  }

  public String getProcessName() {
    return processName;
  }

  public void setProcessName(String processName) {
    this.processName = processName;
  }

  public List<String> getProcessIds() {
    return processIds;
  }

  public void setProcessIds(List<String> processIds) {
    this.processIds = processIds;
  }
}