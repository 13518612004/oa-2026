package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2021-08-26
 */
public class SdPsLog {
    private Integer id;

    private Integer psId;

    private Integer version;

    private Integer spjg;

    private String spyj;

    private Integer del;

    private Integer spUid;

    private Date spDate;

    public Integer getVersion() {
        return version;
    }

    public void setVersion(Integer version) {
        this.version = version;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getPsId() {
        return psId;
    }

    public void setPsId(Integer psId) {
        this.psId = psId;
    }

    public Integer getSpjg() {
        return spjg;
    }

    public void setSpjg(Integer spjg) {
        this.spjg = spjg;
    }

    public String getSpyj() {
        return spyj;
    }

    public void setSpyj(String spyj) {
        this.spyj = spyj == null ? null : spyj.trim();
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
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