package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2024-07-09
 */
public class SdQualityModel {
    private Integer id;

    private Integer proceeId;

    private String num;

    private String title;

    private Integer sort;
    private Integer qmtype;

    private String remark;

    private Integer del;

    private Integer createUid;

    private Date createDate;

    private Integer updateUid;

    private Date updateDate;

    public Integer getQmtype() {
        return qmtype;
    }

    public void setQmtype(Integer qmtype) {
        this.qmtype = qmtype;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getProceeId() {
        return proceeId;
    }

    public void setProceeId(Integer proceeId) {
        this.proceeId = proceeId;
    }

    public String getNum() {
        return num;
    }

    public void setNum(String num) {
        this.num = num == null ? null : num.trim();
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title == null ? null : title.trim();
    }

    public Integer getSort() {
        return sort;
    }

    public void setSort(Integer sort) {
        this.sort = sort;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark == null ? null : remark.trim();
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