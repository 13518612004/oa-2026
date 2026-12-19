package com.zhl.oa.model;

import java.math.BigDecimal;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2019-08-19
 */
public class SdCarTypeCustom extends  SdCarType {

    private BigDecimal unitPay;

    private String processName;
    private String remark;

  public String getRemark() {
    return remark;
  }

  public void setRemark(String remark) {
    this.remark = remark;
  }

  public BigDecimal getUnitPay() {
        return unitPay;
    }

    public void setUnitPay(BigDecimal unitPay) {
        this.unitPay = unitPay;
    }

    public String getProcessName() {
        return processName;
    }

    public void setProcessName(String processName) {
        this.processName = processName;
    }
}