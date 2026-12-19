package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2023-06-11
 */
public class SdSalerIncome {
    private Integer id;

    private Integer year;

    private Integer area;

    private Integer type;

    private Integer status;

    private Integer taskTotal;

    private Double wcTotal;

    private Double jsTotal;

    private BigDecimal cincome;

    private BigDecimal lincome;

    private BigDecimal income;

    private String remark;

    private Date jsDate;

    private Integer jsUid;

    private Integer del;

    private Integer updateUid;

    private Date updateDate;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getYear() {
        return year;
    }

    public void setYear(Integer year) {
        this.year = year;
    }

    public Integer getArea() {
        return area;
    }

    public void setArea(Integer area) {
        this.area = area;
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

    public Integer getTaskTotal() {
        return taskTotal;
    }

    public void setTaskTotal(Integer taskTotal) {
        this.taskTotal = taskTotal;
    }

    public Double getWcTotal() {
        return wcTotal;
    }

    public void setWcTotal(Double wcTotal) {
        this.wcTotal = wcTotal;
    }

    public Double getJsTotal() {
        return jsTotal;
    }

    public void setJsTotal(Double jsTotal) {
        this.jsTotal = jsTotal;
    }

    public BigDecimal getCincome() {
        return cincome;
    }

    public void setCincome(BigDecimal cincome) {
        this.cincome = cincome;
    }

    public BigDecimal getLincome() {
        return lincome;
    }

    public void setLincome(BigDecimal lincome) {
        this.lincome = lincome;
    }

    public BigDecimal getIncome() {
        return income;
    }

    public void setIncome(BigDecimal income) {
        this.income = income;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark == null ? null : remark.trim();
    }

    public Date getJsDate() {
        return jsDate;
    }

    public void setJsDate(Date jsDate) {
        this.jsDate = jsDate;
    }

    public Integer getJsUid() {
        return jsUid;
    }

    public void setJsUid(Integer jsUid) {
        this.jsUid = jsUid;
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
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