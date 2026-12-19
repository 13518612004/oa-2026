package com.zhl.oa.model;

/**
 * null
 * 
 * @author 张龙
 * 
 * @date 2026-08-31
 */
public class InvoiceApplySpCustom extends InvoiceApplySp {

  private String checkName;
  private String stepName;
  private int spId;

  public String getStepName() {
    return stepName;
  }

  public void setStepName(String stepName) {
    this.stepName = stepName;
  }

  public int getSpId() {
    return spId;
  }

  public void setSpId(int spId) {
    this.spId = spId;
  }

  public String getCheckName() {
    return checkName;
  }

  public void setCheckName(String checkName) {
    this.checkName = checkName;
  }
}