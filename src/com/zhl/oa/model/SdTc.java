package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2019-08-19
 */
public class SdTc {
    private Integer id;

    private Integer contractId;

    private String contractNo;

    private Integer oldArea;

    private Integer oldUid;

    private String oldYearMonth;

    private Integer newArea;

    private Integer newUid;

    private String newYearMonth;

    private Integer del;

    private String remark;

    private Integer createUid;

    private Date createDate;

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

    public String getContractNo() {
        return contractNo;
    }

    public void setContractNo(String contractNo) {
        this.contractNo = contractNo == null ? null : contractNo.trim();
    }

    public Integer getOldArea() {
        return oldArea;
    }

    public void setOldArea(Integer oldArea) {
        this.oldArea = oldArea;
    }

    public Integer getOldUid() {
        return oldUid;
    }

    public void setOldUid(Integer oldUid) {
        this.oldUid = oldUid;
    }

    public String getOldYearMonth() {
        return oldYearMonth;
    }

    public void setOldYearMonth(String oldYearMonth) {
        this.oldYearMonth = oldYearMonth == null ? null : oldYearMonth.trim();
    }

    public Integer getNewArea() {
        return newArea;
    }

    public void setNewArea(Integer newArea) {
        this.newArea = newArea;
    }

    public Integer getNewUid() {
        return newUid;
    }

    public void setNewUid(Integer newUid) {
        this.newUid = newUid;
    }

    public String getNewYearMonth() {
        return newYearMonth;
    }

    public void setNewYearMonth(String newYearMonth) {
        this.newYearMonth = newYearMonth == null ? null : newYearMonth.trim();
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark == null ? null : remark.trim();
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
}