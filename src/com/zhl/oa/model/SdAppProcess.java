package com.zhl.oa.model;

import java.util.Date;

/**
 * 审批流程通用
 * 
 * @author zhl
 * 
 * @date 2023-02-12
 */
public class SdAppProcess {
    private Integer id;

    private Integer spId;

    private Integer funId;

    private Integer ord;

    private String appUid;

    private Integer result;

    private String remark;

    private Integer nextOrd;

    private Integer del;

    private Integer createUid;

    private Date createDate;

    private Integer spUid;

    private Date spDate;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getSpId() {
        return spId;
    }

    public void setSpId(Integer spId) {
        this.spId = spId;
    }

    public Integer getFunId() {
        return funId;
    }

    public void setFunId(Integer funId) {
        this.funId = funId;
    }

    public Integer getOrd() {
        return ord;
    }

    public void setOrd(Integer ord) {
        this.ord = ord;
    }

    public String getAppUid() {
        return appUid;
    }

    public void setAppUid(String appUid) {
        this.appUid = appUid == null ? null : appUid.trim();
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

    public Integer getNextOrd() {
        return nextOrd;
    }

    public void setNextOrd(Integer nextOrd) {
        this.nextOrd = nextOrd;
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