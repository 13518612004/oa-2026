package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2023-04-07
 */
public class SdSalesJsdetail {
    private Integer id;

    private Integer area;

    private String yearMonth;

    private Integer type;

    private String contractNo;

    private Double tnum;

    private Double mnum;

    private BigDecimal dtMoney;

    private Integer del;

    private Date outDate;

    private Date jsDate;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getArea() {
        return area;
    }

    public void setArea(Integer area) {
        this.area = area;
    }

    public String getYearMonth() {
        return yearMonth;
    }

    public void setYearMonth(String yearMonth) {
        this.yearMonth = yearMonth == null ? null : yearMonth.trim();
    }

    public Integer getType() {
        return type;
    }

    public void setType(Integer type) {
        this.type = type;
    }

    public String getContractNo() {
        return contractNo;
    }

    public void setContractNo(String contractNo) {
        this.contractNo = contractNo == null ? null : contractNo.trim();
    }

    public Double getTnum() {
        return tnum;
    }

    public void setTnum(Double tnum) {
        this.tnum = tnum;
    }

    public Double getMnum() {
        return mnum;
    }

    public void setMnum(Double mnum) {
        this.mnum = mnum;
    }

    public BigDecimal getDtMoney() {
        return dtMoney;
    }

    public void setDtMoney(BigDecimal dtMoney) {
        this.dtMoney = dtMoney;
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
    }

    public Date getOutDate() {
        return outDate;
    }

    public void setOutDate(Date outDate) {
        this.outDate = outDate;
    }

    public Date getJsDate() {
        return jsDate;
    }

    public void setJsDate(Date jsDate) {
        this.jsDate = jsDate;
    }
}