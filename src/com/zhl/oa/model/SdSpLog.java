package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 *
 * @author zhl
 *
 * @date 2021-04-23
 */
public class SdSpLog {
    private Integer id;

    private Integer spId;

    private Integer funId;

    private Integer spOrd;

    private Integer spjg;

    private String remark;

    private String spUser;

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

    public Integer getSpOrd() {
        return spOrd;
    }

    public void setSpOrd(Integer spOrd) {
        this.spOrd = spOrd;
    }

    public Integer getSpjg() {
        return spjg;
    }

    public void setSpjg(Integer spjg) {
        this.spjg = spjg;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark == null ? null : remark.trim();
    }

    public String getSpUser() {
        return spUser;
    }

    public void setSpUser(String spUser) {
        this.spUser = spUser == null ? null : spUser.trim();
    }

    public Date getSpDate() {
        return spDate;
    }

    public void setSpDate(Date spDate) {
        this.spDate = spDate;
    }
}