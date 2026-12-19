package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2026-11-27
 */
public class InvoiceApply {
    private Integer id;

    private Integer contractId;

    private Integer status;

    private Integer version;

    private Integer tempVersion;

    private String title;

    private Date appointmentDate;

    private Integer blp;

    private Integer detail;

    private Integer nature;

    private Integer deposit;

    private String beforeRemark;

    private Integer type1;

    private BigDecimal taxAmount;

    private Integer handover;

    private String address;

    private String remark;

    private String taxRemark;

    private String checkUsers;

    private Integer step;

    private Integer invoiceUid;

    private Date invoiceDate;

    private Integer del;

    private Integer createUid;

    private Date createDate;

    private Integer updateUid;

    private Date updateDate;

    private String zfRemark;

    private Integer zfUid;

    private Date zfDate;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getContractId() {
        return contractId;
    }

    public void setContractId(Integer contractId) {
        this.contractId = contractId;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Integer getVersion() {
        return version;
    }

    public void setVersion(Integer version) {
        this.version = version;
    }

    public Integer getTempVersion() {
        return tempVersion;
    }

    public void setTempVersion(Integer tempVersion) {
        this.tempVersion = tempVersion;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title == null ? null : title.trim();
    }

    public Date getAppointmentDate() {
        return appointmentDate;
    }

    public void setAppointmentDate(Date appointmentDate) {
        this.appointmentDate = appointmentDate;
    }

    public Integer getBlp() {
        return blp;
    }

    public void setBlp(Integer blp) {
        this.blp = blp;
    }

    public Integer getDetail() {
        return detail;
    }

    public void setDetail(Integer detail) {
        this.detail = detail;
    }

    public Integer getNature() {
        return nature;
    }

    public void setNature(Integer nature) {
        this.nature = nature;
    }

    public Integer getDeposit() {
        return deposit;
    }

    public void setDeposit(Integer deposit) {
        this.deposit = deposit;
    }

    public String getBeforeRemark() {
        return beforeRemark;
    }

    public void setBeforeRemark(String beforeRemark) {
        this.beforeRemark = beforeRemark == null ? null : beforeRemark.trim();
    }

    public Integer getType1() {
        return type1;
    }

    public void setType1(Integer type1) {
        this.type1 = type1;
    }

    public BigDecimal getTaxAmount() {
        return taxAmount;
    }

    public void setTaxAmount(BigDecimal taxAmount) {
        this.taxAmount = taxAmount;
    }

    public Integer getHandover() {
        return handover;
    }

    public void setHandover(Integer handover) {
        this.handover = handover;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address == null ? null : address.trim();
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark == null ? null : remark.trim();
    }

    public String getTaxRemark() {
        return taxRemark;
    }

    public void setTaxRemark(String taxRemark) {
        this.taxRemark = taxRemark == null ? null : taxRemark.trim();
    }

    public String getCheckUsers() {
        return checkUsers;
    }

    public void setCheckUsers(String checkUsers) {
        this.checkUsers = checkUsers == null ? null : checkUsers.trim();
    }

    public Integer getStep() {
        return step;
    }

    public void setStep(Integer step) {
        this.step = step;
    }

    public Integer getInvoiceUid() {
        return invoiceUid;
    }

    public void setInvoiceUid(Integer invoiceUid) {
        this.invoiceUid = invoiceUid;
    }

    public Date getInvoiceDate() {
        return invoiceDate;
    }

    public void setInvoiceDate(Date invoiceDate) {
        this.invoiceDate = invoiceDate;
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
    }

    public Integer getCreateUid() {
        return createUid;
    }

    public void setCreateUid(Integer createUid) {
        this.createUid = createUid;
    }

    public Date getCreateDate() {
        return createDate;
    }

    public void setCreateDate(Date createDate) {
        this.createDate = createDate;
    }

    public Integer getUpdateUid() {
        return updateUid;
    }

    public void setUpdateUid(Integer updateUid) {
        this.updateUid = updateUid;
    }

    public Date getUpdateDate() {
        return updateDate;
    }

    public void setUpdateDate(Date updateDate) {
        this.updateDate = updateDate;
    }

    public String getZfRemark() {
        return zfRemark;
    }

    public void setZfRemark(String zfRemark) {
        this.zfRemark = zfRemark == null ? null : zfRemark.trim();
    }

    public Integer getZfUid() {
        return zfUid;
    }

    public void setZfUid(Integer zfUid) {
        this.zfUid = zfUid;
    }

    public Date getZfDate() {
        return zfDate;
    }

    public void setZfDate(Date zfDate) {
        this.zfDate = zfDate;
    }
}