package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2024-08-12
 */
public class SdQualityKhmx {
    private Integer id;

    private Integer qdId;

    private Integer teamId;

    private BigDecimal khMoney;

    private Integer del;

    private Integer createUid;

    private Date createDate;

    private String sysbz;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getQdId() {
        return qdId;
    }

    public void setQdId(Integer qdId) {
        this.qdId = qdId;
    }

    public Integer getTeamId() {
        return teamId;
    }

    public void setTeamId(Integer teamId) {
        this.teamId = teamId;
    }

    public BigDecimal getKhMoney() {
        return khMoney;
    }

    public void setKhMoney(BigDecimal khMoney) {
        this.khMoney = khMoney;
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

    public String getSysbz() {
        return sysbz;
    }

    public void setSysbz(String sysbz) {
        this.sysbz = sysbz == null ? null : sysbz.trim();
    }
}