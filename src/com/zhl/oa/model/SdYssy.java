package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2026-11-28
 */
public class SdYssy {
    private Integer id;

    private Integer contractId;

    private Integer switchId;

    private BigDecimal money;

    private Integer type;

    private Integer status;

    private Integer stop;

    private Integer ysStatus;

    private Integer isuse;

    private Integer useType;

    private String remark;

    private Integer qrspUid;

    private Date qrDate;

    private String qrBz;

    private Integer jsUid;

    private Date jsDate;

    private String jsBz;

    private Integer thspUid;

    private Date thDate;

    private String thBz;

    private Integer jzUid;

    private Date jzDate;

    private String jzBz;

    private Integer del;

    private Integer createUid;

    private Date createDate;

    private Integer updateUid;

    private Date updateDate;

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

    public Integer getSwitchId() {
        return switchId;
    }

    public void setSwitchId(Integer switchId) {
        this.switchId = switchId;
    }

    public BigDecimal getMoney() {
        return money;
    }

    public void setMoney(BigDecimal money) {
        this.money = money;
    }

    public Integer getType() {
        return type;
    }

    public void setType(Integer type) {
        this.type = type;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Integer getStop() {
        return stop;
    }

    public void setStop(Integer stop) {
        this.stop = stop;
    }

    public Integer getYsStatus() {
        return ysStatus;
    }

    public void setYsStatus(Integer ysStatus) {
        this.ysStatus = ysStatus;
    }

    public Integer getIsuse() {
        return isuse;
    }

    public void setIsuse(Integer isuse) {
        this.isuse = isuse;
    }

    public Integer getUseType() {
        return useType;
    }

    public void setUseType(Integer useType) {
        this.useType = useType;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark == null ? null : remark.trim();
    }

    public Integer getQrspUid() {
        return qrspUid;
    }

    public void setQrspUid(Integer qrspUid) {
        this.qrspUid = qrspUid;
    }

    public Date getQrDate() {
        return qrDate;
    }

    public void setQrDate(Date qrDate) {
        this.qrDate = qrDate;
    }

    public String getQrBz() {
        return qrBz;
    }

    public void setQrBz(String qrBz) {
        this.qrBz = qrBz == null ? null : qrBz.trim();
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

    public String getJsBz() {
        return jsBz;
    }

    public void setJsBz(String jsBz) {
        this.jsBz = jsBz == null ? null : jsBz.trim();
    }

    public Integer getThspUid() {
        return thspUid;
    }

    public void setThspUid(Integer thspUid) {
        this.thspUid = thspUid;
    }

    public Date getThDate() {
        return thDate;
    }

    public void setThDate(Date thDate) {
        this.thDate = thDate;
    }

    public String getThBz() {
        return thBz;
    }

    public void setThBz(String thBz) {
        this.thBz = thBz == null ? null : thBz.trim();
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
}