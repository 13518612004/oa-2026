package com.zhl.oa.model;

import java.math.BigDecimal;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2019-08-19
 */
public class SdZhou {
    private Integer id;

    private Integer ord;

    private String name;

    private BigDecimal unitPay;

    private Integer xc;

    private Integer jc;

    private Integer del;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getOrd() {
        return ord;
    }

    public void setOrd(Integer ord) {
        this.ord = ord;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name == null ? null : name.trim();
    }

    public BigDecimal getUnitPay() {
        return unitPay;
    }

    public void setUnitPay(BigDecimal unitPay) {
        this.unitPay = unitPay;
    }

    public Integer getXc() {
        return xc;
    }

    public void setXc(Integer xc) {
        this.xc = xc;
    }

    public Integer getJc() {
        return jc;
    }

    public void setJc(Integer jc) {
        this.jc = jc;
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
    }
}