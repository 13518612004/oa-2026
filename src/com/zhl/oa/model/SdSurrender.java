package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2023-03-02
 */
public class SdSurrender {
    private Integer id;

    private Integer contractId;

    private BigDecimal deposit;

    private Integer status;

    private Integer yssyId;

    private String reason;

    private Integer proposer;

    private Date proposerDate;

    private Integer spOrd;

    private String spUid;

    private Date agreeDate;

    private Integer del;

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

    public BigDecimal getDeposit() {
        return deposit;
    }

    public void setDeposit(BigDecimal deposit) {
        this.deposit = deposit;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Integer getYssyId() {
        return yssyId;
    }

    public void setYssyId(Integer yssyId) {
        this.yssyId = yssyId;
    }

    public String getReason() {
        return reason;
    }

    public void setReason(String reason) {
        this.reason = reason == null ? null : reason.trim();
    }

    public Integer getProposer() {
        return proposer;
    }

    public void setProposer(Integer proposer) {
        this.proposer = proposer;
    }

    public Date getProposerDate() {
        return proposerDate;
    }

    public void setProposerDate(Date proposerDate) {
        this.proposerDate = proposerDate;
    }

    public Integer getSpOrd() {
        return spOrd;
    }

    public void setSpOrd(Integer spOrd) {
        this.spOrd = spOrd;
    }

    public String getSpUid() {
        return spUid;
    }

    public void setSpUid(String spUid) {
        this.spUid = spUid == null ? null : spUid.trim();
    }

    public Date getAgreeDate() {
        return agreeDate;
    }

    public void setAgreeDate(Date agreeDate) {
        this.agreeDate = agreeDate;
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
    }
}