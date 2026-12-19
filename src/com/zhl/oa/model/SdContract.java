package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2026-10-16
 */
public class SdContract {
    private Integer id;

    private String contractNo;

    private String contractNoOld;

    private String prodNo;

    private Integer typeId;

    private Integer status;

    private Integer area;

    private Integer trans;

    private Double transNum;

    private Integer jsType;

    private Integer salesType;

    private Double priceNum;

    private Integer salesStatus;

    private Integer tcStatus;

    private Integer giveup;

    private Integer qualityJd;

    private Integer finalQuality;

    private BigDecimal szMoney;

    private BigDecimal xpMoney;

    private BigDecimal totalMoney;

    private String yearMonth;

    private Integer degree;

    private String processIds;

    private Integer process;

    private Integer js;

    private Integer wj;

    private Date wjDate;

    private Integer cmz;

    private String remark;

    private Integer xxt;

    private Integer del;

    private Integer kuin;

    private Integer kuinUid;

    private Date kuinDate;

    private Integer kuout;

    private Integer kuoutUid;

    private Date kuoutDate;

    private Integer planUid;

    private Date planDate;

    private Integer pushUid;

    private Date pushDate;

    private Date finishDate;

    private Integer zpplanUid;

    private Date zpplanDate;

    private Integer createUid;

    private Date createDate;

    private Integer updateUid;

    private Date updateDate;

    private Integer sh;

    private Integer invoice;

    private String sysbz;

    private String parentht;

    private Integer deji;

    private Integer batchId;

    private Integer batchFlag;

    private Integer batchCount;

    private Integer upperWeight;

    private Integer upperwCuid;

    private Date upperwDate;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getContractNo() {
        return contractNo;
    }

    public void setContractNo(String contractNo) {
        this.contractNo = contractNo == null ? null : contractNo.trim();
    }

    public String getContractNoOld() {
        return contractNoOld;
    }

    public void setContractNoOld(String contractNoOld) {
        this.contractNoOld = contractNoOld == null ? null : contractNoOld.trim();
    }

    public String getProdNo() {
        return prodNo;
    }

    public void setProdNo(String prodNo) {
        this.prodNo = prodNo == null ? null : prodNo.trim();
    }

    public Integer getTypeId() {
        return typeId;
    }

    public void setTypeId(Integer typeId) {
        this.typeId = typeId;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Integer getArea() {
        return area;
    }

    public void setArea(Integer area) {
        this.area = area;
    }

    public Integer getTrans() {
        return trans;
    }

    public void setTrans(Integer trans) {
        this.trans = trans;
    }

    public Double getTransNum() {
        return transNum;
    }

    public void setTransNum(Double transNum) {
        this.transNum = transNum;
    }

    public Integer getJsType() {
        return jsType;
    }

    public void setJsType(Integer jsType) {
        this.jsType = jsType;
    }

    public Integer getSalesType() {
        return salesType;
    }

    public void setSalesType(Integer salesType) {
        this.salesType = salesType;
    }

    public Double getPriceNum() {
        return priceNum;
    }

    public void setPriceNum(Double priceNum) {
        this.priceNum = priceNum;
    }

    public Integer getSalesStatus() {
        return salesStatus;
    }

    public void setSalesStatus(Integer salesStatus) {
        this.salesStatus = salesStatus;
    }

    public Integer getTcStatus() {
        return tcStatus;
    }

    public void setTcStatus(Integer tcStatus) {
        this.tcStatus = tcStatus;
    }

    public Integer getGiveup() {
        return giveup;
    }

    public void setGiveup(Integer giveup) {
        this.giveup = giveup;
    }

    public Integer getQualityJd() {
        return qualityJd;
    }

    public void setQualityJd(Integer qualityJd) {
        this.qualityJd = qualityJd;
    }

    public Integer getFinalQuality() {
        return finalQuality;
    }

    public void setFinalQuality(Integer finalQuality) {
        this.finalQuality = finalQuality;
    }

    public BigDecimal getSzMoney() {
        return szMoney;
    }

    public void setSzMoney(BigDecimal szMoney) {
        this.szMoney = szMoney;
    }

    public BigDecimal getXpMoney() {
        return xpMoney;
    }

    public void setXpMoney(BigDecimal xpMoney) {
        this.xpMoney = xpMoney;
    }

    public BigDecimal getTotalMoney() {
        return totalMoney;
    }

    public void setTotalMoney(BigDecimal totalMoney) {
        this.totalMoney = totalMoney;
    }

    public String getYearMonth() {
        return yearMonth;
    }

    public void setYearMonth(String yearMonth) {
        this.yearMonth = yearMonth == null ? null : yearMonth.trim();
    }

    public Integer getDegree() {
        return degree;
    }

    public void setDegree(Integer degree) {
        this.degree = degree;
    }

    public String getProcessIds() {
        return processIds;
    }

    public void setProcessIds(String processIds) {
        this.processIds = processIds == null ? null : processIds.trim();
    }

    public Integer getProcess() {
        return process;
    }

    public void setProcess(Integer process) {
        this.process = process;
    }

    public Integer getJs() {
        return js;
    }

    public void setJs(Integer js) {
        this.js = js;
    }

    public Integer getWj() {
        return wj;
    }

    public void setWj(Integer wj) {
        this.wj = wj;
    }

    public Date getWjDate() {
        return wjDate;
    }

    public void setWjDate(Date wjDate) {
        this.wjDate = wjDate;
    }

    public Integer getCmz() {
        return cmz;
    }

    public void setCmz(Integer cmz) {
        this.cmz = cmz;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark == null ? null : remark.trim();
    }

    public Integer getXxt() {
        return xxt;
    }

    public void setXxt(Integer xxt) {
        this.xxt = xxt;
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
    }

    public Integer getKuin() {
        return kuin;
    }

    public void setKuin(Integer kuin) {
        this.kuin = kuin;
    }

    public Integer getKuinUid() {
        return kuinUid;
    }

    public void setKuinUid(Integer kuinUid) {
        this.kuinUid = kuinUid;
    }

    public Date getKuinDate() {
        return kuinDate;
    }

    public void setKuinDate(Date kuinDate) {
        this.kuinDate = kuinDate;
    }

    public Integer getKuout() {
        return kuout;
    }

    public void setKuout(Integer kuout) {
        this.kuout = kuout;
    }

    public Integer getKuoutUid() {
        return kuoutUid;
    }

    public void setKuoutUid(Integer kuoutUid) {
        this.kuoutUid = kuoutUid;
    }

    public Date getKuoutDate() {
        return kuoutDate;
    }

    public void setKuoutDate(Date kuoutDate) {
        this.kuoutDate = kuoutDate;
    }

    public Integer getPlanUid() {
        return planUid;
    }

    public void setPlanUid(Integer planUid) {
        this.planUid = planUid;
    }

    public Date getPlanDate() {
        return planDate;
    }

    public void setPlanDate(Date planDate) {
        this.planDate = planDate;
    }

    public Integer getPushUid() {
        return pushUid;
    }

    public void setPushUid(Integer pushUid) {
        this.pushUid = pushUid;
    }

    public Date getPushDate() {
        return pushDate;
    }

    public void setPushDate(Date pushDate) {
        this.pushDate = pushDate;
    }

    public Date getFinishDate() {
        return finishDate;
    }

    public void setFinishDate(Date finishDate) {
        this.finishDate = finishDate;
    }

    public Integer getZpplanUid() {
        return zpplanUid;
    }

    public void setZpplanUid(Integer zpplanUid) {
        this.zpplanUid = zpplanUid;
    }

    public Date getZpplanDate() {
        return zpplanDate;
    }

    public void setZpplanDate(Date zpplanDate) {
        this.zpplanDate = zpplanDate;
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

    public Integer getSh() {
        return sh;
    }

    public void setSh(Integer sh) {
        this.sh = sh;
    }

    public Integer getInvoice() {
        return invoice;
    }

    public void setInvoice(Integer invoice) {
        this.invoice = invoice;
    }

    public String getSysbz() {
        return sysbz;
    }

    public void setSysbz(String sysbz) {
        this.sysbz = sysbz == null ? null : sysbz.trim();
    }

    public String getParentht() {
        return parentht;
    }

    public void setParentht(String parentht) {
        this.parentht = parentht == null ? null : parentht.trim();
    }

    public Integer getDeji() {
        return deji;
    }

    public void setDeji(Integer deji) {
        this.deji = deji;
    }

    public Integer getBatchId() {
        return batchId;
    }

    public void setBatchId(Integer batchId) {
        this.batchId = batchId;
    }

    public Integer getBatchFlag() {
        return batchFlag;
    }

    public void setBatchFlag(Integer batchFlag) {
        this.batchFlag = batchFlag;
    }

    public Integer getBatchCount() {
        return batchCount;
    }

    public void setBatchCount(Integer batchCount) {
        this.batchCount = batchCount;
    }

    public Integer getUpperWeight() {
        return upperWeight;
    }

    public void setUpperWeight(Integer upperWeight) {
        this.upperWeight = upperWeight;
    }

    public Integer getUpperwCuid() {
        return upperwCuid;
    }

    public void setUpperwCuid(Integer upperwCuid) {
        this.upperwCuid = upperwCuid;
    }

    public Date getUpperwDate() {
        return upperwDate;
    }

    public void setUpperwDate(Date upperwDate) {
        this.upperwDate = upperwDate;
    }
}