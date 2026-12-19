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
public class Mcostlog extends McostlogKey {
    private Integer id;

    private Integer costid;

    private Integer rootkuinlistid;

    private Integer pdlogid;

    private Integer deletetoid;

    private Short ishidden;

    private Integer bindlogid;

    private Integer deductlogid;

    private Integer deductdeepindex;

    private Integer vouchervirbillid;

    private Integer rowindex;

    private Short kuintype;

    private Short kuouttype;

    private Date date1;

    private Date date7;

    private BigDecimal logprice;

    private BigDecimal lognum;

    private BigDecimal logmoney;

    private BigDecimal finamoney;

    private BigDecimal mthfinamoney;

    private Integer logunit;

    private BigDecimal logunitbl;

    private Short direction;

    private Integer ckid;

    private BigDecimal oldprice;

    private BigDecimal oldstocknum;

    private BigDecimal oldonwaynum;

    private BigDecimal oldnum;

    private BigDecimal oldmoney;

    private BigDecimal newprice;

    private BigDecimal newstocknum;

    private BigDecimal newonwaynum;

    private BigDecimal newnum;

    private BigDecimal newmoney;

    private String remark;

    private Boolean islocked;

    private Integer logassistunit;

    private BigDecimal logassistunitnum;

    private BigDecimal logassistunitbl;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getCostid() {
        return costid;
    }

    public void setCostid(Integer costid) {
        this.costid = costid;
    }

    public Integer getRootkuinlistid() {
        return rootkuinlistid;
    }

    public void setRootkuinlistid(Integer rootkuinlistid) {
        this.rootkuinlistid = rootkuinlistid;
    }

    public Integer getPdlogid() {
        return pdlogid;
    }

    public void setPdlogid(Integer pdlogid) {
        this.pdlogid = pdlogid;
    }

    public Integer getDeletetoid() {
        return deletetoid;
    }

    public void setDeletetoid(Integer deletetoid) {
        this.deletetoid = deletetoid;
    }

    public Short getIshidden() {
        return ishidden;
    }

    public void setIshidden(Short ishidden) {
        this.ishidden = ishidden;
    }

    public Integer getBindlogid() {
        return bindlogid;
    }

    public void setBindlogid(Integer bindlogid) {
        this.bindlogid = bindlogid;
    }

    public Integer getDeductlogid() {
        return deductlogid;
    }

    public void setDeductlogid(Integer deductlogid) {
        this.deductlogid = deductlogid;
    }

    public Integer getDeductdeepindex() {
        return deductdeepindex;
    }

    public void setDeductdeepindex(Integer deductdeepindex) {
        this.deductdeepindex = deductdeepindex;
    }

    public Integer getVouchervirbillid() {
        return vouchervirbillid;
    }

    public void setVouchervirbillid(Integer vouchervirbillid) {
        this.vouchervirbillid = vouchervirbillid;
    }

    public Integer getRowindex() {
        return rowindex;
    }

    public void setRowindex(Integer rowindex) {
        this.rowindex = rowindex;
    }

    public Short getKuintype() {
        return kuintype;
    }

    public void setKuintype(Short kuintype) {
        this.kuintype = kuintype;
    }

    public Short getKuouttype() {
        return kuouttype;
    }

    public void setKuouttype(Short kuouttype) {
        this.kuouttype = kuouttype;
    }

    public Date getDate1() {
        return date1;
    }

    public void setDate1(Date date1) {
        this.date1 = date1;
    }

    public Date getDate7() {
        return date7;
    }

    public void setDate7(Date date7) {
        this.date7 = date7;
    }

    public BigDecimal getLogprice() {
        return logprice;
    }

    public void setLogprice(BigDecimal logprice) {
        this.logprice = logprice;
    }

    public BigDecimal getLognum() {
        return lognum;
    }

    public void setLognum(BigDecimal lognum) {
        this.lognum = lognum;
    }

    public BigDecimal getLogmoney() {
        return logmoney;
    }

    public void setLogmoney(BigDecimal logmoney) {
        this.logmoney = logmoney;
    }

    public BigDecimal getFinamoney() {
        return finamoney;
    }

    public void setFinamoney(BigDecimal finamoney) {
        this.finamoney = finamoney;
    }

    public BigDecimal getMthfinamoney() {
        return mthfinamoney;
    }

    public void setMthfinamoney(BigDecimal mthfinamoney) {
        this.mthfinamoney = mthfinamoney;
    }

    public Integer getLogunit() {
        return logunit;
    }

    public void setLogunit(Integer logunit) {
        this.logunit = logunit;
    }

    public BigDecimal getLogunitbl() {
        return logunitbl;
    }

    public void setLogunitbl(BigDecimal logunitbl) {
        this.logunitbl = logunitbl;
    }

    public Short getDirection() {
        return direction;
    }

    public void setDirection(Short direction) {
        this.direction = direction;
    }

    public Integer getCkid() {
        return ckid;
    }

    public void setCkid(Integer ckid) {
        this.ckid = ckid;
    }

    public BigDecimal getOldprice() {
        return oldprice;
    }

    public void setOldprice(BigDecimal oldprice) {
        this.oldprice = oldprice;
    }

    public BigDecimal getOldstocknum() {
        return oldstocknum;
    }

    public void setOldstocknum(BigDecimal oldstocknum) {
        this.oldstocknum = oldstocknum;
    }

    public BigDecimal getOldonwaynum() {
        return oldonwaynum;
    }

    public void setOldonwaynum(BigDecimal oldonwaynum) {
        this.oldonwaynum = oldonwaynum;
    }

    public BigDecimal getOldnum() {
        return oldnum;
    }

    public void setOldnum(BigDecimal oldnum) {
        this.oldnum = oldnum;
    }

    public BigDecimal getOldmoney() {
        return oldmoney;
    }

    public void setOldmoney(BigDecimal oldmoney) {
        this.oldmoney = oldmoney;
    }

    public BigDecimal getNewprice() {
        return newprice;
    }

    public void setNewprice(BigDecimal newprice) {
        this.newprice = newprice;
    }

    public BigDecimal getNewstocknum() {
        return newstocknum;
    }

    public void setNewstocknum(BigDecimal newstocknum) {
        this.newstocknum = newstocknum;
    }

    public BigDecimal getNewonwaynum() {
        return newonwaynum;
    }

    public void setNewonwaynum(BigDecimal newonwaynum) {
        this.newonwaynum = newonwaynum;
    }

    public BigDecimal getNewnum() {
        return newnum;
    }

    public void setNewnum(BigDecimal newnum) {
        this.newnum = newnum;
    }

    public BigDecimal getNewmoney() {
        return newmoney;
    }

    public void setNewmoney(BigDecimal newmoney) {
        this.newmoney = newmoney;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark == null ? null : remark.trim();
    }

    public Boolean getIslocked() {
        return islocked;
    }

    public void setIslocked(Boolean islocked) {
        this.islocked = islocked;
    }

    public Integer getLogassistunit() {
        return logassistunit;
    }

    public void setLogassistunit(Integer logassistunit) {
        this.logassistunit = logassistunit;
    }

    public BigDecimal getLogassistunitnum() {
        return logassistunitnum;
    }

    public void setLogassistunitnum(BigDecimal logassistunitnum) {
        this.logassistunitnum = logassistunitnum;
    }

    public BigDecimal getLogassistunitbl() {
        return logassistunitbl;
    }

    public void setLogassistunitbl(BigDecimal logassistunitbl) {
        this.logassistunitbl = logassistunitbl;
    }
}