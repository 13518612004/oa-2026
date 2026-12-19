package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2026-11-10
 */
public class SdYs {
    private Integer id;

    private Integer type;

    private String title;

    private Integer company;

    private String zzr;

    private Date indate;

    private String cjbz;

    private BigDecimal rate;

    private BigDecimal money;

    private BigDecimal kymoney;

    private BigDecimal symoney;

    private BigDecimal thmoney;

    private BigDecimal kcmoney;

    private BigDecimal jsmoney;

    private Integer account;

    private Integer isuse;

    private Integer jzUid;

    private Date jzDate;

    private String jzBz;

    private Integer status;

    private String remark;

    private Integer spUid;

    private Date spDate;

    private String spBz;

    private Integer del;

    private Integer createUid;

    private Date createDate;

    private Integer updateUid;

    private Date updateDate;

    private Integer yssyListId;

    private String sysbz;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getType() {
        return type;
    }

    public void setType(Integer type) {
        this.type = type;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title == null ? null : title.trim();
    }

    public Integer getCompany() {
        return company;
    }

    public void setCompany(Integer company) {
        this.company = company;
    }

    public String getZzr() {
        return zzr;
    }

    public void setZzr(String zzr) {
        this.zzr = zzr == null ? null : zzr.trim();
    }

    public Date getIndate() {
        return indate;
    }

    public void setIndate(Date indate) {
        this.indate = indate;
    }

    public String getCjbz() {
        return cjbz;
    }

    public void setCjbz(String cjbz) {
        this.cjbz = cjbz == null ? null : cjbz.trim();
    }

    public BigDecimal getRate() {
        return rate;
    }

    public void setRate(BigDecimal rate) {
        this.rate = rate;
    }

    public BigDecimal getMoney() {
        return money;
    }

    public void setMoney(BigDecimal money) {
        this.money = money;
    }

    public BigDecimal getKymoney() {
        return kymoney;
    }

    public void setKymoney(BigDecimal kymoney) {
        this.kymoney = kymoney;
    }

    public BigDecimal getSymoney() {
        return symoney;
    }

    public void setSymoney(BigDecimal symoney) {
        this.symoney = symoney;
    }

    public BigDecimal getThmoney() {
        return thmoney;
    }

    public void setThmoney(BigDecimal thmoney) {
        this.thmoney = thmoney;
    }

    public BigDecimal getKcmoney() {
        return kcmoney;
    }

    public void setKcmoney(BigDecimal kcmoney) {
        this.kcmoney = kcmoney;
    }

    public BigDecimal getJsmoney() {
        return jsmoney;
    }

    public void setJsmoney(BigDecimal jsmoney) {
        this.jsmoney = jsmoney;
    }

    public Integer getAccount() {
        return account;
    }

    public void setAccount(Integer account) {
        this.account = account;
    }

    public Integer getIsuse() {
        return isuse;
    }

    public void setIsuse(Integer isuse) {
        this.isuse = isuse;
    }

    public Integer getJzUid() {
        return jzUid;
    }

    public void setJzUid(Integer jzUid) {
        this.jzUid = jzUid;
    }

    public Date getJzDate() {
        return jzDate;
    }

    public void setJzDate(Date jzDate) {
        this.jzDate = jzDate;
    }

    public String getJzBz() {
        return jzBz;
    }

    public void setJzBz(String jzBz) {
        this.jzBz = jzBz == null ? null : jzBz.trim();
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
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

    public String getSpBz() {
        return spBz;
    }

    public void setSpBz(String spBz) {
        this.spBz = spBz == null ? null : spBz.trim();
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

    public Integer getYssyListId() {
        return yssyListId;
    }

    public void setYssyListId(Integer yssyListId) {
        this.yssyListId = yssyListId;
    }

    public String getSysbz() {
        return sysbz;
    }

    public void setSysbz(String sysbz) {
        this.sysbz = sysbz == null ? null : sysbz.trim();
    }
}