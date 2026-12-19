package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

/**
 * SdTaskCustom
 * 
 * @author 张龙
 * 
 * @date 2019-03-12
 */
public class SdTaskCustom extends SdTask {

	/**
	 * zhangl, 2019年11月6日 <br>
	 * 合同明细id
	 */
	private int listId;

	/**
	 * 合同号
	 */
	private String contractNo;

	/**
	 * 工序单价
	 */
	private BigDecimal unitPay;

	/**
	 * 工序名称
	 */
	private String processName;

	/**
	 * 派工日期
	 */
	private Date pushDate;

	/**
	 * 班组名称
	 */
	private String teamName;

	/**
	 * 车型名称
	 */
	private String typeName;

	/**
	 * 排序字段
	 */
	private String orderBy;

	/**
	 * 排序方向
	 */
	private String ad;

	/**
	 * 工时信息字符串
	 */
	private String[] dataList;

	/**
	 * 登记日期
	 */
	private String recordDateStr;

	/**
	 * 车型Id
	 */
	private int typeId;

	/**
	 * 班组月工时费
	 */
	private BigDecimal totalMoney;

	/**
	 * 登记年月
	 */
	private String recordMonth;
	/**
	 * 登记日期起始
	 */
	private String beginRecordDate;
	/**
	 * 登记日期结束
	 */
	private String endRecordDate;

	/**
	 * userName
	 */
	private String userName;

	/**
	 * zhangl, 2019年4月24日 <br>
	 * 新旧标识
	 */
	private int trans;

	/**
	 * zhangl, 2019年4月27日 <br>
	 * 装轴明细
	 */
	private String[] zhouDetails;

	/**
	 * zhangl, 2019年10月30日 <br>
	 * 生产号
	 */
	private String prodNo;

	private String areaName;

	private int salesStatus;

	private Date ccrq;

	private List contractIds;
	private List processIds;

	private String title;
	private String unit;
	private BigDecimal price;
	private Integer count;
	private BigDecimal sdMoney;
	private String worker;
	private Double hour;
	private String sdRemark;

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getUnit() {
		return unit;
	}

	public void setUnit(String unit) {
		this.unit = unit;
	}

	public BigDecimal getPrice() {
		return price;
	}

	public void setPrice(BigDecimal price) {
		this.price = price;
	}

	public Integer getCount() {
		return count;
	}

	public void setCount(Integer count) {
		this.count = count;
	}

	public BigDecimal getSdMoney() {
		return sdMoney;
	}

	public void setSdMoney(BigDecimal sdMoney) {
		this.sdMoney = sdMoney;
	}

	public String getWorker() {
		return worker;
	}

	public void setWorker(String worker) {
		this.worker = worker;
	}

	public Double getHour() {
		return hour;
	}

	public void setHour(Double hour) {
		this.hour = hour;
	}

	public String getSdRemark() {
		return sdRemark;
	}

	public void setSdRemark(String sdRemark) {
		this.sdRemark = sdRemark;
	}

	public List getContractIds() {
		return contractIds;
	}

	public void setContractIds(List contractIds) {
		this.contractIds = contractIds;
	}

	public List getProcessIds() {
		return processIds;
	}

	public void setProcessIds(List processIds) {
		this.processIds = processIds;
	}

	/**
	 * zhangl, 2019年10月30日 <br>
	 * 离出车天数
	 */
	private int toKuoutDays;

	/**
	 * @return 传回 zhouDetails。
	 */
	public String[] getZhouDetails() {

		return zhouDetails;
	}

	/**
	 * @param zhouDetails
	 *          要设定的 zhouDetails。
	 */
	public void setZhouDetails(String[] zhouDetails) {

		this.zhouDetails = zhouDetails;
	}

	/**
	 * @return 传回 trans。
	 */
	public int getTrans() {

		return trans;
	}

	/**
	 * @param trans
	 *          要设定的 trans。
	 */
	public void setTrans(int trans) {

		this.trans = trans;
	}

	public String getUserName() {

		return userName;
	}

	public void setUserName(String userName) {

		this.userName = userName;
	}

	public String getRecordMonth() {

		return recordMonth;
	}

	public void setRecordMonth(String recordMonth) {

		this.recordMonth = recordMonth;
	}

	public String getBeginRecordDate() {

		return beginRecordDate;
	}

	public void setBeginRecordDate(String beginRecordDate) {

		this.beginRecordDate = beginRecordDate;
	}

	public String getEndRecordDate() {

		return endRecordDate;
	}

	public void setEndRecordDate(String endRecordDate) {

		this.endRecordDate = endRecordDate;
	}

	public BigDecimal getTotalMoney() {

		return totalMoney;
	}

	public void setTotalMoney(BigDecimal totalMoney) {

		this.totalMoney = totalMoney;
	}

	public int getTypeId() {

		return typeId;
	}

	public void setTypeId(int typeId) {

		this.typeId = typeId;
	}

	public String[] getDataList() {

		return dataList;
	}

	public void setDataList(String[] dataList) {

		this.dataList = dataList;
	}

	public String getRecordDateStr() {

		return recordDateStr;
	}

	public void setRecordDateStr(String recordDateStr) {

		this.recordDateStr = recordDateStr;
	}

	public String getContractNo() {

		return contractNo;
	}

	public void setContractNo(String contractNo) {

		this.contractNo = contractNo;
	}

	public BigDecimal getUnitPay() {

		return unitPay;
	}

	public void setUnitPay(BigDecimal unitPay) {

		this.unitPay = unitPay;
	}

	public Date getPushDate() {

		return pushDate;
	}

	public void setPushDate(Date pushDate) {

		this.pushDate = pushDate;
	}

	public String getTeamName() {

		return teamName;
	}

	public void setTeamName(String teamName) {

		this.teamName = teamName;
	}

	public String getOrderBy() {

		return orderBy;
	}

	public void setOrderBy(String orderBy) {

		this.orderBy = orderBy;
	}

	public String getAd() {

		return ad;
	}

	public void setAd(String ad) {

		this.ad = ad;
	}

	public String getProcessName() {

		return processName;
	}

	public void setProcessName(String processName) {

		this.processName = processName;
	}

	public String getTypeName() {

		return typeName;
	}

	public void setTypeName(String typeName) {

		this.typeName = typeName;
	}

	/**
	 * @return 传回 prodNo。
	 */
	public String getProdNo() {

		return prodNo;
	}

	/**
	 * @param prodNo
	 *          要设定的 prodNo。
	 */
	public void setProdNo(String prodNo) {

		this.prodNo = prodNo;
	}

	/**
	 * @return 传回 areaName。
	 */
	public String getAreaName() {

		return areaName;
	}

	/**
	 * @param areaName
	 *          要设定的 areaName。
	 */
	public void setAreaName(String areaName) {

		this.areaName = areaName;
	}

	/**
	 * @return 传回 salesStatus。
	 */
	public int getSalesStatus() {

		return salesStatus;
	}

	/**
	 * @param salesStatus
	 *          要设定的 salesStatus。
	 */
	public void setSalesStatus(int salesStatus) {

		this.salesStatus = salesStatus;
	}

	/**
	 * @return 传回 ccrq。
	 */
	public Date getCcrq() {

		return ccrq;
	}

	/**
	 * @param ccrq
	 *          要设定的 ccrq。
	 */
	public void setCcrq(Date ccrq) {

		this.ccrq = ccrq;
	}

	/**
	 * @return 传回 toKuoutDays。
	 */
	public int getToKuoutDays() {

		return toKuoutDays;
	}

	/**
	 * @param toKuoutDays
	 *          要设定的 toKuoutDays。
	 */
	public void setToKuoutDays(int toKuoutDays) {

		this.toKuoutDays = toKuoutDays;
	}

	/**
	 * @return 传回 listId。
	 */
	public int getListId() {

		return listId;
	}

	/**
	 * @param listId
	 *          要设定的 listId。
	 */
	public void setListId(int listId) {

		this.listId = listId;
	}

}