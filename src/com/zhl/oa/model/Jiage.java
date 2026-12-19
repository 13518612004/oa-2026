package com.zhl.oa.model;

import java.math.BigDecimal;

/**
 * Jiage
 * 
 * @author 张龙
 * 
 * @date 2018-12-24
 */
public class Jiage {
    private Integer id;

    private Integer bm;

    private BigDecimal bl;

    private Integer unit;

    private String txm;

    private BigDecimal price1jy;

    private BigDecimal price1;

    private BigDecimal price2jy;

    private BigDecimal price2;

    private BigDecimal price3;

    private Integer sort;

    private Integer product;

    private Integer mainstore;

    private BigDecimal storecapacity;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getBm() {
        return bm;
    }

    public void setBm(Integer bm) {
        this.bm = bm;
    }

    public BigDecimal getBl() {
        return bl;
    }

    public void setBl(BigDecimal bl) {
        this.bl = bl;
    }

    public Integer getUnit() {
        return unit;
    }

    public void setUnit(Integer unit) {
        this.unit = unit;
    }

    public String getTxm() {
        return txm;
    }

    public void setTxm(String txm) {
        this.txm = txm == null ? null : txm.trim();
    }

    public BigDecimal getPrice1jy() {
        return price1jy;
    }

    public void setPrice1jy(BigDecimal price1jy) {
        this.price1jy = price1jy;
    }

    public BigDecimal getPrice1() {
        return price1;
    }

    public void setPrice1(BigDecimal price1) {
        this.price1 = price1;
    }

    public BigDecimal getPrice2jy() {
        return price2jy;
    }

    public void setPrice2jy(BigDecimal price2jy) {
        this.price2jy = price2jy;
    }

    public BigDecimal getPrice2() {
        return price2;
    }

    public void setPrice2(BigDecimal price2) {
        this.price2 = price2;
    }

    public BigDecimal getPrice3() {
        return price3;
    }

    public void setPrice3(BigDecimal price3) {
        this.price3 = price3;
    }

    public Integer getSort() {
        return sort;
    }

    public void setSort(Integer sort) {
        this.sort = sort;
    }

    public Integer getProduct() {
        return product;
    }

    public void setProduct(Integer product) {
        this.product = product;
    }

    public Integer getMainstore() {
        return mainstore;
    }

    public void setMainstore(Integer mainstore) {
        this.mainstore = mainstore;
    }

    public BigDecimal getStorecapacity() {
        return storecapacity;
    }

    public void setStorecapacity(BigDecimal storecapacity) {
        this.storecapacity = storecapacity;
    }
}