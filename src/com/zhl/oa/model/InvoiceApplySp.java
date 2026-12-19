package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2026-08-31
 */
public class InvoiceApplySp {
    private Integer id;

    private Integer invoiceApplyId;

    private Integer version;

    private Integer step;

    private Integer checkUid;

    private Integer result;

    private String remark;

    private Date checkDate;

    private BigDecimal approvalDuration;

    private Integer del;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getInvoiceApplyId() {
        return invoiceApplyId;
    }

    public void setInvoiceApplyId(Integer invoiceApplyId) {
        this.invoiceApplyId = invoiceApplyId;
    }

    public Integer getVersion() {
        return version;
    }

    public void setVersion(Integer version) {
        this.version = version;
    }

    public Integer getStep() {
        return step;
    }

    public void setStep(Integer step) {
        this.step = step;
    }

    public Integer getCheckUid() {
        return checkUid;
    }

    public void setCheckUid(Integer checkUid) {
        this.checkUid = checkUid;
    }

    public Integer getResult() {
        return result;
    }

    public void setResult(Integer result) {
        this.result = result;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark == null ? null : remark.trim();
    }

    public Date getCheckDate() {
        return checkDate;
    }

    public void setCheckDate(Date checkDate) {
        this.checkDate = checkDate;
    }

    public BigDecimal getApprovalDuration() {
        return approvalDuration;
    }

    public void setApprovalDuration(BigDecimal approvalDuration) {
        this.approvalDuration = approvalDuration;
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
    }
}