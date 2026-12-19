package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 *
 * @author zhangl
 *
 * @date 2020-02-20
 */
public class SdPlanTiche {
    private Integer id;

    private String title;

    private Date ytcrq;

    private String mdd;

    private Integer gnxx;

    private Integer qyct;

    private Integer tclx;

    private Integer fyfs;

    private Integer status;

    private String tcmx;

    private String tcbz;

    private Integer createUid;

    private Date createDate;

    private Integer jsUid;

    private Date jsDate;

    private Integer fcUid;

    private Date fcDate;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title == null ? null : title.trim();
    }

    public Date getYtcrq() {
        return ytcrq;
    }

    public void setYtcrq(Date ytcrq) {
        this.ytcrq = ytcrq;
    }

    public String getMdd() {
        return mdd;
    }

    public void setMdd(String mdd) {
        this.mdd = mdd == null ? null : mdd.trim();
    }

    public Integer getGnxx() {
        return gnxx;
    }

    public void setGnxx(Integer gnxx) {
        this.gnxx = gnxx;
    }

    public Integer getQyct() {
        return qyct;
    }

    public void setQyct(Integer qyct) {
        this.qyct = qyct;
    }

    public Integer getTclx() {
        return tclx;
    }

    public void setTclx(Integer tclx) {
        this.tclx = tclx;
    }

    public Integer getFyfs() {
        return fyfs;
    }

    public void setFyfs(Integer fyfs) {
        this.fyfs = fyfs;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public String getTcmx() {
        return tcmx;
    }

    public void setTcmx(String tcmx) {
        this.tcmx = tcmx == null ? null : tcmx.trim();
    }

    public String getTcbz() {
        return tcbz;
    }

    public void setTcbz(String tcbz) {
        this.tcbz = tcbz == null ? null : tcbz.trim();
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

    public Integer getJsUid() {
        return jsUid;
    }

    public void setJsUid(Integer jsUid) {
        this.jsUid = jsUid;
    }

    public Date getJsDate() {
        return jsDate;
    }

    public void setJsDate(Date jsDate) {
        this.jsDate = jsDate;
    }

    public Integer getFcUid() {
        return fcUid;
    }

    public void setFcUid(Integer fcUid) {
        this.fcUid = fcUid;
    }

    public Date getFcDate() {
        return fcDate;
    }

    public void setFcDate(Date fcDate) {
        this.fcDate = fcDate;
    }
}