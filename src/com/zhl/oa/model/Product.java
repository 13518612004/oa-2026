package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * Product
 * 
 * @author 张龙
 * 
 * @date 2018-12-24
 */
public class Product extends PageModel{
    private Integer ord;

    private String title;

    private String type1;

    private Integer sort1;

    private String unit;

    private String order1;

    private Integer pricemode;

    private BigDecimal price1;

    private BigDecimal price2;

    private BigDecimal aleat1;

    private BigDecimal aleat2;

    private Double per1;

    private String intro1;

    private String intro2;

    private String intro3;

    private Date date7;

    private Integer del;

    private Integer delcate;

    private Date deldate;

    private BigDecimal jf;

    private Integer yxq;

    private Integer unitYxq;

    private BigDecimal numTc;

    private String pym;

    private Integer addcate;

    private Integer company;

    private Integer unitjb;

    private String zdy1;

    private String zdy2;

    private String zdy3;

    private String zdy4;

    private Integer zdy5;

    private Integer zdy6;

    private BigDecimal numSc;

    private String userList;

    private BigDecimal period;

    private Integer qcId;

    private String invoicetypes;

    private Integer includetax;

    private Integer canoutstore;

    private String roles;

    private Integer purchaleaddays;

    private BigDecimal wastage;

    private BigDecimal safenum;

    private Integer produceleaddays;

    private Integer extleaddays;

    private BigDecimal extleadnum;

    private Integer qualitytype;

    private Integer tcsort1;

    private Integer tcsort2;

    private BigDecimal remindnum;

    private Integer remindunit;

    private String remindperson;

    private BigDecimal maintainnum;

    private Integer maintainunit;

    private Integer rootSort1;

    public Integer getRootSort1() {
        return rootSort1;
    }

    public void setRootSort1(Integer rootSort1) {
        this.rootSort1 = rootSort1;
    }

    public Integer getOrd() {
        return ord;
    }

    public void setOrd(Integer ord) {
        this.ord = ord;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title == null ? null : title.trim();
    }

    public String getType1() {
        return type1;
    }

    public void setType1(String type1) {
        this.type1 = type1 == null ? null : type1.trim();
    }

    public Integer getSort1() {
        return sort1;
    }

    public void setSort1(Integer sort1) {
        this.sort1 = sort1;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit == null ? null : unit.trim();
    }

    public String getOrder1() {
        return order1;
    }

    public void setOrder1(String order1) {
        this.order1 = order1 == null ? null : order1.trim();
    }

    public Integer getPricemode() {
        return pricemode;
    }

    public void setPricemode(Integer pricemode) {
        this.pricemode = pricemode;
    }

    public BigDecimal getPrice1() {
        return price1;
    }

    public void setPrice1(BigDecimal price1) {
        this.price1 = price1;
    }

    public BigDecimal getPrice2() {
        return price2;
    }

    public void setPrice2(BigDecimal price2) {
        this.price2 = price2;
    }

    public BigDecimal getAleat1() {
        return aleat1;
    }

    public void setAleat1(BigDecimal aleat1) {
        this.aleat1 = aleat1;
    }

    public BigDecimal getAleat2() {
        return aleat2;
    }

    public void setAleat2(BigDecimal aleat2) {
        this.aleat2 = aleat2;
    }

    public Double getPer1() {
        return per1;
    }

    public void setPer1(Double per1) {
        this.per1 = per1;
    }

    public String getIntro1() {
        return intro1;
    }

    public void setIntro1(String intro1) {
        this.intro1 = intro1 == null ? null : intro1.trim();
    }

    public String getIntro2() {
        return intro2;
    }

    public void setIntro2(String intro2) {
        this.intro2 = intro2 == null ? null : intro2.trim();
    }

    public String getIntro3() {
        return intro3;
    }

    public void setIntro3(String intro3) {
        this.intro3 = intro3 == null ? null : intro3.trim();
    }

    public Date getDate7() {
        return date7;
    }

    public void setDate7(Date date7) {
        this.date7 = date7;
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
    }

    public Integer getDelcate() {
        return delcate;
    }

    public void setDelcate(Integer delcate) {
        this.delcate = delcate;
    }

    public Date getDeldate() {
        return deldate;
    }

    public void setDeldate(Date deldate) {
        this.deldate = deldate;
    }

    public BigDecimal getJf() {
        return jf;
    }

    public void setJf(BigDecimal jf) {
        this.jf = jf;
    }

    public Integer getYxq() {
        return yxq;
    }

    public void setYxq(Integer yxq) {
        this.yxq = yxq;
    }

    public Integer getUnitYxq() {
        return unitYxq;
    }

    public void setUnitYxq(Integer unitYxq) {
        this.unitYxq = unitYxq;
    }

    public BigDecimal getNumTc() {
        return numTc;
    }

    public void setNumTc(BigDecimal numTc) {
        this.numTc = numTc;
    }

    public String getPym() {
        return pym;
    }

    public void setPym(String pym) {
        this.pym = pym == null ? null : pym.trim();
    }

    public Integer getAddcate() {
        return addcate;
    }

    public void setAddcate(Integer addcate) {
        this.addcate = addcate;
    }

    public Integer getCompany() {
        return company;
    }

    public void setCompany(Integer company) {
        this.company = company;
    }

    public Integer getUnitjb() {
        return unitjb;
    }

    public void setUnitjb(Integer unitjb) {
        this.unitjb = unitjb;
    }

    public String getZdy1() {
        return zdy1;
    }

    public void setZdy1(String zdy1) {
        this.zdy1 = zdy1 == null ? null : zdy1.trim();
    }

    public String getZdy2() {
        return zdy2;
    }

    public void setZdy2(String zdy2) {
        this.zdy2 = zdy2 == null ? null : zdy2.trim();
    }

    public String getZdy3() {
        return zdy3;
    }

    public void setZdy3(String zdy3) {
        this.zdy3 = zdy3 == null ? null : zdy3.trim();
    }

    public String getZdy4() {
        return zdy4;
    }

    public void setZdy4(String zdy4) {
        this.zdy4 = zdy4 == null ? null : zdy4.trim();
    }

    public Integer getZdy5() {
        return zdy5;
    }

    public void setZdy5(Integer zdy5) {
        this.zdy5 = zdy5;
    }

    public Integer getZdy6() {
        return zdy6;
    }

    public void setZdy6(Integer zdy6) {
        this.zdy6 = zdy6;
    }

    public BigDecimal getNumSc() {
        return numSc;
    }

    public void setNumSc(BigDecimal numSc) {
        this.numSc = numSc;
    }

    public String getUserList() {
        return userList;
    }

    public void setUserList(String userList) {
        this.userList = userList == null ? null : userList.trim();
    }

    public BigDecimal getPeriod() {
        return period;
    }

    public void setPeriod(BigDecimal period) {
        this.period = period;
    }

    public Integer getQcId() {
        return qcId;
    }

    public void setQcId(Integer qcId) {
        this.qcId = qcId;
    }

    public String getInvoicetypes() {
        return invoicetypes;
    }

    public void setInvoicetypes(String invoicetypes) {
        this.invoicetypes = invoicetypes == null ? null : invoicetypes.trim();
    }

    public Integer getIncludetax() {
        return includetax;
    }

    public void setIncludetax(Integer includetax) {
        this.includetax = includetax;
    }

    public Integer getCanoutstore() {
        return canoutstore;
    }

    public void setCanoutstore(Integer canoutstore) {
        this.canoutstore = canoutstore;
    }

    public String getRoles() {
        return roles;
    }

    public void setRoles(String roles) {
        this.roles = roles == null ? null : roles.trim();
    }

    public Integer getPurchaleaddays() {
        return purchaleaddays;
    }

    public void setPurchaleaddays(Integer purchaleaddays) {
        this.purchaleaddays = purchaleaddays;
    }

    public BigDecimal getWastage() {
        return wastage;
    }

    public void setWastage(BigDecimal wastage) {
        this.wastage = wastage;
    }

    public BigDecimal getSafenum() {
        return safenum;
    }

    public void setSafenum(BigDecimal safenum) {
        this.safenum = safenum;
    }

    public Integer getProduceleaddays() {
        return produceleaddays;
    }

    public void setProduceleaddays(Integer produceleaddays) {
        this.produceleaddays = produceleaddays;
    }

    public Integer getExtleaddays() {
        return extleaddays;
    }

    public void setExtleaddays(Integer extleaddays) {
        this.extleaddays = extleaddays;
    }

    public BigDecimal getExtleadnum() {
        return extleadnum;
    }

    public void setExtleadnum(BigDecimal extleadnum) {
        this.extleadnum = extleadnum;
    }

    public Integer getQualitytype() {
        return qualitytype;
    }

    public void setQualitytype(Integer qualitytype) {
        this.qualitytype = qualitytype;
    }

    public Integer getTcsort1() {
        return tcsort1;
    }

    public void setTcsort1(Integer tcsort1) {
        this.tcsort1 = tcsort1;
    }

    public Integer getTcsort2() {
        return tcsort2;
    }

    public void setTcsort2(Integer tcsort2) {
        this.tcsort2 = tcsort2;
    }

    public BigDecimal getRemindnum() {
        return remindnum;
    }

    public void setRemindnum(BigDecimal remindnum) {
        this.remindnum = remindnum;
    }

    public Integer getRemindunit() {
        return remindunit;
    }

    public void setRemindunit(Integer remindunit) {
        this.remindunit = remindunit;
    }

    public String getRemindperson() {
        return remindperson;
    }

    public void setRemindperson(String remindperson) {
        this.remindperson = remindperson == null ? null : remindperson.trim();
    }

    public BigDecimal getMaintainnum() {
        return maintainnum;
    }

    public void setMaintainnum(BigDecimal maintainnum) {
        this.maintainnum = maintainnum;
    }

    public Integer getMaintainunit() {
        return maintainunit;
    }

    public void setMaintainunit(Integer maintainunit) {
        this.maintainunit = maintainunit;
    }
}