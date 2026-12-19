package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2022-11-19
 */
public class Mcostinfo {
    private Integer id;

    private Integer productid;

    private Integer unit;

    private Integer productattr1;

    private Integer productattr2;

    private String communitattr;

    private Integer ckid;

    private Integer kuinlistid;

    private Integer kuid;

    private Integer costtype;

    private Date date1;

    private Date date2;

    private Boolean islocked;

    private BigDecimal currprice;

    private BigDecimal stocknum;

    private BigDecimal onwaynum;

    private BigDecimal currnum;

    private BigDecimal currmoney;

    private BigDecimal currMaterialM;

    private BigDecimal currMaterialW;

    private BigDecimal currLaborC;

    private BigDecimal currLaborH;

    private BigDecimal currOutlayW;

    private BigDecimal currOutlayD;

    private BigDecimal currOutlayO;

    private Integer logcount;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getProductid() {
        return productid;
    }

    public void setProductid(Integer productid) {
        this.productid = productid;
    }

    public Integer getUnit() {
        return unit;
    }

    public void setUnit(Integer unit) {
        this.unit = unit;
    }

    public Integer getProductattr1() {
        return productattr1;
    }

    public void setProductattr1(Integer productattr1) {
        this.productattr1 = productattr1;
    }

    public Integer getProductattr2() {
        return productattr2;
    }

    public void setProductattr2(Integer productattr2) {
        this.productattr2 = productattr2;
    }

    public String getCommunitattr() {
        return communitattr;
    }

    public void setCommunitattr(String communitattr) {
        this.communitattr = communitattr == null ? null : communitattr.trim();
    }

    public Integer getCkid() {
        return ckid;
    }

    public void setCkid(Integer ckid) {
        this.ckid = ckid;
    }

    public Integer getKuinlistid() {
        return kuinlistid;
    }

    public void setKuinlistid(Integer kuinlistid) {
        this.kuinlistid = kuinlistid;
    }

    public Integer getKuid() {
        return kuid;
    }

    public void setKuid(Integer kuid) {
        this.kuid = kuid;
    }

    public Integer getCosttype() {
        return costtype;
    }

    public void setCosttype(Integer costtype) {
        this.costtype = costtype;
    }

    public Date getDate1() {
        return date1;
    }

    public void setDate1(Date date1) {
        this.date1 = date1;
    }

    public Date getDate2() {
        return date2;
    }

    public void setDate2(Date date2) {
        this.date2 = date2;
    }

    public Boolean getIslocked() {
        return islocked;
    }

    public void setIslocked(Boolean islocked) {
        this.islocked = islocked;
    }

    public BigDecimal getCurrprice() {
        return currprice;
    }

    public void setCurrprice(BigDecimal currprice) {
        this.currprice = currprice;
    }

    public BigDecimal getStocknum() {
        return stocknum;
    }

    public void setStocknum(BigDecimal stocknum) {
        this.stocknum = stocknum;
    }

    public BigDecimal getOnwaynum() {
        return onwaynum;
    }

    public void setOnwaynum(BigDecimal onwaynum) {
        this.onwaynum = onwaynum;
    }

    public BigDecimal getCurrnum() {
        return currnum;
    }

    public void setCurrnum(BigDecimal currnum) {
        this.currnum = currnum;
    }

    public BigDecimal getCurrmoney() {
        return currmoney;
    }

    public void setCurrmoney(BigDecimal currmoney) {
        this.currmoney = currmoney;
    }

    public BigDecimal getCurrMaterialM() {
        return currMaterialM;
    }

    public void setCurrMaterialM(BigDecimal currMaterialM) {
        this.currMaterialM = currMaterialM;
    }

    public BigDecimal getCurrMaterialW() {
        return currMaterialW;
    }

    public void setCurrMaterialW(BigDecimal currMaterialW) {
        this.currMaterialW = currMaterialW;
    }

    public BigDecimal getCurrLaborC() {
        return currLaborC;
    }

    public void setCurrLaborC(BigDecimal currLaborC) {
        this.currLaborC = currLaborC;
    }

    public BigDecimal getCurrLaborH() {
        return currLaborH;
    }

    public void setCurrLaborH(BigDecimal currLaborH) {
        this.currLaborH = currLaborH;
    }

    public BigDecimal getCurrOutlayW() {
        return currOutlayW;
    }

    public void setCurrOutlayW(BigDecimal currOutlayW) {
        this.currOutlayW = currOutlayW;
    }

    public BigDecimal getCurrOutlayD() {
        return currOutlayD;
    }

    public void setCurrOutlayD(BigDecimal currOutlayD) {
        this.currOutlayD = currOutlayD;
    }

    public BigDecimal getCurrOutlayO() {
        return currOutlayO;
    }

    public void setCurrOutlayO(BigDecimal currOutlayO) {
        this.currOutlayO = currOutlayO;
    }

    public Integer getLogcount() {
        return logcount;
    }

    public void setLogcount(Integer logcount) {
        this.logcount = logcount;
    }
}