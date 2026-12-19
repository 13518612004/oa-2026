package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2022-04-27
 */
public class SdMcost {
    private Integer ord;

    private String yearMonth;

    private Integer pid;

    private BigDecimal num;

    private BigDecimal price;

    private BigDecimal mcost;

    private Integer del;

    private Integer createUid;

    private Date createDate;

    private Integer updateUid;

    private Date updateDate;

    public Integer getOrd() {
        return ord;
    }

    public void setOrd(Integer ord) {
        this.ord = ord;
    }

    public String getYearMonth() {
        return yearMonth;
    }

    public void setYearMonth(String yearMonth) {
        this.yearMonth = yearMonth == null ? null : yearMonth.trim();
    }

    public Integer getPid() {
        return pid;
    }

    public void setPid(Integer pid) {
        this.pid = pid;
    }

    public BigDecimal getNum() {
        return num;
    }

    public void setNum(BigDecimal num) {
        this.num = num;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public BigDecimal getMcost() {
        return mcost;
    }

    public void setMcost(BigDecimal mcost) {
        this.mcost = mcost;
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

    @Override
    public String toString() {
        return "SdMcost{" +
                "ord=" + ord +
                ", yearMonth='" + yearMonth + '\'' +
                ", pid=" + pid +
                ", num=" + num +
                ", price=" + price +
                ", mcost=" + mcost +
                ", del=" + del +
                ", createUid=" + createUid +
                ", createDate=" + createDate +
                ", updateUid=" + updateUid +
                ", updateDate=" + updateDate +
                '}';
    }
}