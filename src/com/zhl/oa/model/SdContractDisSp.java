package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2026-01-20
 */
public class SdContractDisSp {
    private Integer id;

    private Integer disId;

    private Integer version;

    private Integer result;

    private String remark;

    private Integer spUid;

    private Date spDate;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getDisId() {
        return disId;
    }

    public void setDisId(Integer disId) {
        this.disId = disId;
    }

    public Integer getVersion() {
        return version;
    }

    public void setVersion(Integer version) {
        this.version = version;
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

    public Integer getSpUid() {
        return spUid;
    }

    public void setSpUid(Integer spUid) {
        this.spUid = spUid;
    }

    public Date getSpDate() {
        return spDate;
    }

    public void setSpDate(Date spDate) {
        this.spDate = spDate;
    }
}