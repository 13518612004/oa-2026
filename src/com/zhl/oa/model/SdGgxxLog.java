package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2021-07-29
 */
public class SdGgxxLog {
    private Long id;

    private Integer ggxxId;

    private String ggxh;

    private String zj;

    private String hx;

    private String wxcc;

    private String zbzl;

    private String ggbz;

    private Integer status;

    private String vin;

    private Integer version;

    private Integer spUid;

    private Date spDate;

    private String spRemark;

    private Integer createUid;

    private Date createDate;

    private Integer delUid;

    private Date delDate;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getGgxxId() {
        return ggxxId;
    }

    public void setGgxxId(Integer ggxxId) {
        this.ggxxId = ggxxId;
    }

    public String getGgxh() {
        return ggxh;
    }

    public void setGgxh(String ggxh) {
        this.ggxh = ggxh == null ? null : ggxh.trim();
    }

    public String getZj() {
        return zj;
    }

    public void setZj(String zj) {
        this.zj = zj == null ? null : zj.trim();
    }

    public String getHx() {
        return hx;
    }

    public void setHx(String hx) {
        this.hx = hx == null ? null : hx.trim();
    }

    public String getWxcc() {
        return wxcc;
    }

    public void setWxcc(String wxcc) {
        this.wxcc = wxcc == null ? null : wxcc.trim();
    }

    public String getZbzl() {
        return zbzl;
    }

    public void setZbzl(String zbzl) {
        this.zbzl = zbzl == null ? null : zbzl.trim();
    }

    public String getGgbz() {
        return ggbz;
    }

    public void setGgbz(String ggbz) {
        this.ggbz = ggbz == null ? null : ggbz.trim();
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public String getVin() {
        return vin;
    }

    public void setVin(String vin) {
        this.vin = vin == null ? null : vin.trim();
    }

    public Integer getVersion() {
        return version;
    }

    public void setVersion(Integer version) {
        this.version = version;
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

    public String getSpRemark() {
        return spRemark;
    }

    public void setSpRemark(String spRemark) {
        this.spRemark = spRemark == null ? null : spRemark.trim();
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

    public Integer getDelUid() {
        return delUid;
    }

    public void setDelUid(Integer delUid) {
        this.delUid = delUid;
    }

    public Date getDelDate() {
        return delDate;
    }

    public void setDelDate(Date delDate) {
        this.delDate = delDate;
    }
}