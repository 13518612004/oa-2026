/**
 * 
 */
package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * SdContractCustom
 * 
 * @author 张龙<br>
 *         2019-03-07
 *
 */
/**
 * TODO: 填入Class说明.
 * 
 * <pre>
 * 历史纪录：
 * 2019年7月15日 张龙
 * 	新建档案
 * </pre>
 * 
 * @author
 * 
 *         <pre>
 * SD
 * 	张龙
 * PG
 *	张龙
 * UT
 *
 * MA
 *         </pre>
 * 
 * @version $Rev$
 *
 *          <p/>
 *          $Id$
 *
 */
public class SdContractCustom extends SdContract {


  private String wjBegin;
  private String wjEnd;
  private String kpBegin;
  private String kpEnd;
  private String jsBegin;
  private String jsEnd;
  private String title;
  private String zzr;

	// 库龄
	private Integer kl;
  private String total;
  private String strUid;
  private SdRoles roles;
  private List<String> roleList;
  private List<String> yearMonths;
	private String comp;
	private BigDecimal price;
	private BigDecimal jpj;
	private BigDecimal yhj;
	private BigDecimal cjj;
	private BigDecimal khfl;
	private String saleUser;
	private Integer yssyId;
	private BigDecimal dj;
	private BigDecimal ysMoney;
	// 类型
  private String ptype;
  private String vin;
  // 上户
  private Integer sh;
  private Integer sid;

	/**
	 * 装配计划人
	 */
	private String zpplanName;

  /**
   * sql片段
   */
  private String sqlPart;

  /**
   * 轮胎数量
   */
  private Integer ltsl;

  /**
   * 轮圈数量
   */
  private Integer gqsl;

	/**
	 * 工序id
	 */
	private Integer processId;

	/**
	 * 工序名称
	 */
	private String processName;

	/**
	 * 配置名称（车桥、板簧等）
	 */
	private String pzName;

	/**
	 * zhangl, 2019年12月9日 <br>
	 * 合同版本
	 */
	private Integer version;

	/**
	 * zhangl, 2019年12月7日 <br>
	 * 有权限
	 */
	private boolean hasRole;

	/**
	 * zhangl, 2019年12月7日 <br>
	 * 区域ids
	 */
	private List<String> areaIds;

	/**
	 * zhangl, 2019年12月7日 <br>
	 * 销售人员
	 */
	private String salesUser;

	/**
	 * zhangl, 2019年11月30日 <br>
	 * 样车： 0:否 1：是
	 */
	private String yc;

	/**
	 * zhangl, 2019年11月29日 <br>
	 * 仓库名称
	 */
	private String ku;

	/**
	 * zhangl, 2019年11月29日 <br>
	 * 客户区域
	 */
	private String khqy;

	/**
	 * zhangl, 2019年11月29日 <br>
	 * 客户（汽贸）名称
	 */
	private String companyName;
	private int company;

	/**
	 * zhangl, 2019年11月28日 <br>
	 * 库龄区间begin
	 */
	private Integer klBegin;

	/**
	 * zhangl, 2019年11月28日 <br>
	 * 库龄区间end
	 */
	private Integer klEnd;

	/**
	 * zhangl, 2019年11月28日 <br>
	 * 库龄
	 */
	private String kuling;

	/**
	 * 出车天数 20201024 add
	 */
	private String ccling;

	private List list;

	/**
	 * 结算日期 220629
	 */
	private Date jsDate;
	// 合同号列表
	private List contractNos;
	// 战区
	private String zzone;
	// 年份
	private String year;
	// 客户返利
	private BigDecimal khflm;
	// 个人返利
	private BigDecimal grflm;
	// 审批人
	private String spUid;
	// 出库日期
	private Date ckDate;
	// 漆面
	private String qm;
	private String yyDate;
	private String tcType;
	// 预约状态
	private int yyStatus;

	private String signStatus;
	private String signRemark;
	private String signText;
	private String customerType;
	private String signUrl;
	private Date startTime;
	private Date finishTime;
	// 大梁信息 上8:115 下10:140 立板5:不开孔
	private String dlxx;

	private Double salesTypeNum;

	public Double getSalesTypeNum() {
		return salesTypeNum;
	}

	public void setSalesTypeNum(Double salesTypeNum) {
		this.salesTypeNum = salesTypeNum;
	}

	public String getDlxx() {
		return dlxx;
	}

	public void setDlxx(String dlxx) {
		this.dlxx = dlxx;
	}

	public Date getStartTime() {
		return startTime;
	}

	public void setStartTime(Date startTime) {
		this.startTime = startTime;
	}

	public Date getFinishTime() {
		return finishTime;
	}

	public void setFinishTime(Date finishTime) {
		this.finishTime = finishTime;
	}

	public String getSignUrl() {
		return signUrl;
	}

	public void setSignUrl(String signUrl) {
		this.signUrl = signUrl;
	}

	public String getCustomerType() {
		return customerType;
	}

	public void setCustomerType(String customerType) {
		this.customerType = customerType;
	}

	public String getSignText() {
		return signText;
	}

	public void setSignText(String signText) {
		this.signText = signText;
	}

	public String getSignStatus() {
		return signStatus;
	}

	public void setSignStatus(String signStatus) {
		this.signStatus = signStatus;
	}

	public String getSignRemark() {
		return signRemark;
	}

	public void setSignRemark(String signRemark) {
		this.signRemark = signRemark;
	}

	public int getYyStatus() {
		return yyStatus;
	}

	public void setYyStatus(int yyStatus) {
		this.yyStatus = yyStatus;
	}

	public String getYyDate() {
		return yyDate;
	}

	public void setYyDate(String yyDate) {
		this.yyDate = yyDate;
	}

	public String getTcType() {
		return tcType;
	}

	public void setTcType(String tcType) {
		this.tcType = tcType;
	}

	public String getQm() {
		return qm;
	}

	public void setQm(String qm) {
		this.qm = qm;
	}

	public Date getCkDate() {
    return ckDate;
  }

  public void setCkDate(Date ckDate) {
    this.ckDate = ckDate;
  }

  public String getSpUid() {
		return spUid;
	}

	public void setSpUid(String spUid) {
		this.spUid = spUid;
	}

	public String getYear() {
		return year;
	}

	public void setYear(String year) {
		this.year = year;
	}

	public BigDecimal getKhflm() {
		return khflm;
	}

	public void setKhflm(BigDecimal khflm) {
		this.khflm = khflm;
	}

	public BigDecimal getGrflm() {
		return grflm;
	}

	public void setGrflm(BigDecimal grflm) {
		this.grflm = grflm;
	}

	public String getZzone() {
		return zzone;
	}

	public void setZzone(String zzone) {
		this.zzone = zzone;
	}

	public List getContractNos() {
		return contractNos;
	}

	public void setContractNos(List contractNos) {
		this.contractNos = contractNos;
	}

	public Date getJsDate() {
		return jsDate;
	}

	public void setJsDate(Date jsDate) {
		this.jsDate = jsDate;
	}

	/**
	 * zhangl, 2019年8月10日 <br>
	 * 审批未通过
	 */
	public static final int WTG = -1;

	/**
	 * 待审批
	 */
	public static final int DSP = 0;
	/**
	 * 审批已通过
	 */
	public static final int SPTG = 1;
	/**
	 * 下计划完成
	 */
	public static final int JHWC = 2;

	/**
	 * 派工完成
	 */
	public static final int PGWC = 3;

	/**
	 * 生产完成
	 */
	public static final int SCWC = 4;

	/**
	 * 排序（计划日期）
	 */
	public static final String PLAN_DATE = "plan_date";

	/**
	 * 排序（派工日期）
	 */
	public static final String PUSH_DATE = "push_date";

	/**
	 * zhangl, 2019年4月15日 <br>
	 * 入库状态：已入库
	 */
	public static final int KUIN_IN = 1;

	/**
	 * zhangl, 2019年7月15日 <br>
	 * 不包含单车
	 */
	public static final int NOT_D = 1;

	/**
	 * zhangl, 2019年11月6日 <br>
	 * 合同明细id
	 */
	private int listId;

	/**
	 * 车型名称
	 */
	private String typeName;

	/**
	 * 样式名称
	 */
	private String styleName;

	/**
	 * 已下计划天数
	 */
	private long planDays;

	/**
	 * 合同id集合
	 */
	private String[] contractIds;

	/**
	 * 合同号字符串
	 */
	private String contractIdsStr;

	/**
	 * 计划开始日期
	 */
	private String planBeginDate;

	/**
	 * 计划结束日期
	 */
	private String planEndDate;

	/**
	 * 派工开始日期
	 */
	private String pushBeginDate;

	/**
	 * 结束日期
	 */
	private String pushEndDate;

	/**
	 * 计划人
	 */
	private String planName;

	/**
	 * 派工人
	 */
	private String pushName;

	/**
	 * 排序字段
	 */
	private String orderBy;

	/**
	 * 排序方向
	 */
	private String ad;

	/**
	 * 下计划日期
	 */
	private String planDateStr;

	/**
	 * 派工日期str
	 */
	private String pushDateStr;

	/**
	 * 入库状态 0：未出库 1：已入库
	 */
	private Integer kuin;

	/**
	 * zhangl, 2019年4月14日 <br>
	 * 入库日期子串（yyyy-MM-dd)
	 */
	private String kuinDateStr;

	/**
	 * zhangl, 2019年4月14日 <br>
	 * 产品id
	 */
	private Integer ord;

	/**
	 * zhangl, 2019年5月2日 <br>
	 * 入库人员
	 */
	private String kuinName;

	/**
	 * zhangl, 2019年5月23日 <br>
	 * 销售年月
	 */
	private String yearMonth;

	/**
	 * zhangl, 2019年5月27日 <br>
	 * 销售区域名称
	 */
	private String areaName;
	private int jlgq;
	private String ggxx;
	/**
	 * zhangl, 2019年5月29日 <br>
	 * 调车备注
	 */
	private String remark;

	/**
	 * zhangl, 2019年6月3日 <br>
	 * 库存数
	 */
	private int num2;

	/**
	 * zhangl, 2019年6月24日 <br>
	 * 销售提成核算截止日期
	 */
	private String calcDate;

	/**
	 * zhangl, 2019年6月29日 <br>
	 * 入库天数
	 */
	private int dayCount;

	/**
	 * zhangl, 2019年7月15日 <br>
	 * 是否包含单车
	 */
	private int notD;

	/**
	 * zhangl, 2019年10月27日 <br>
	 * 距离出车天数
	 */
	private int toKuoutDays;

	/**
	 * zhangl, 2019年10月27日 <br>
	 * 出车日期
	 */
	private Date ccrq;

	/**
	 * zhangl, 2019年10月28日 <br>
	 * 合同号int List
	 */
	private ArrayList<Integer> intContIds;

	/**
	 * zhangl, 2019年10月28日 <br>
	 * 入库起始日期
	 */
	private String kuinBeginDate;

	/**
	 * zhangl, 2019年10月28日 <br>
	 * 入库截止日期
	 */
	private String kuinEndDate;

	/**
	 * zhangl, 2019年10月28日 <br>
	 * 标识
	 */
	private int flag;

	/**
	 * 出库日期
	 * 20210722 zhl
	 */
	private String kuoutDateStr;

	/**
	 * 车厢颜色、大梁颜色、车型名称
	 */
	private String cxys;
	private String dlys;

	public String getCxys() {
		return cxys;
	}

	public void setCxys(String cxys) {
		this.cxys = cxys;
	}

	public String getDlys() {
		return dlys;
	}

	public void setDlys(String dlys) {
		this.dlys = dlys;
	}

	public String getKuoutDateStr() {
		return kuoutDateStr;
	}

	public void setKuoutDateStr(String kuoutDateStr) {
		this.kuoutDateStr = kuoutDateStr;
	}

	/**
	 * @return 传回 notD。
	 */
	public int getNotD() {

		return notD;
	}

	/**
	 * @param notD
	 *          不包含单车。
	 */
	public void setNotD(int notD) {

		this.notD = notD;
	}

	/**
	 * @return 传回 dayCount。
	 */
	public int getDayCount() {

		return dayCount;
	}

	public String getZpplanName() {
		return zpplanName;
	}

	public void setZpplanName(String zpplanName) {
		this.zpplanName = zpplanName;
	}

	/**
	 * @param dayCount
	 *          要设定的 dayCount。
	 */
	public void setDayCount(int dayCount) {

		this.dayCount = dayCount;
	}

	/**
	 * @return 传回 calcDate。
	 */
	public String getCalcDate() {

		return calcDate;
	}

	/**
	 * @param calcDate
	 *          要设定的 calcDate。
	 */
	public void setCalcDate(String calcDate) {

		this.calcDate = calcDate;
	}

	/**
	 * @return 传回 num2。
	 */
	public int getNum2() {

		return num2;
	}

	/**
	 * @param num2
	 *          要设定的 num2。
	 */
	public void setNum2(int num2) {

		this.num2 = num2;
	}

	/**
	 * @return 传回 remark。
	 */
	public String getRemark() {

		return remark;
	}

	/**
	 * @param remark
	 *          要设定的 remark。
	 */
	public void setRemark(String remark) {

		this.remark = remark;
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
	 * @return 传回 yearMonth。
	 */
	public String getYearMonth() {

		return yearMonth;
	}

	/**
	 * @param yearMonth
	 *          要设定的 yearMonth。
	 */
	public void setYearMonth(String yearMonth) {

		this.yearMonth = yearMonth;
	}

	/**
	 * @return 传回 kuinName。
	 */
	public String getKuinName() {

		return kuinName;
	}

	/**
	 * @param kuinName
	 *          要设定的 kuinName。
	 */
	public void setKuinName(String kuinName) {

		this.kuinName = kuinName;
	}

	/**
	 * @return 传回 ord。
	 */
	public Integer getOrd() {

		return ord;
	}

	/**
	 * @param ord
	 *          要设定的 ord。
	 */
	public void setOrd(Integer ord) {

		this.ord = ord;
	}

	/**
	 * @return 传回 kuin。
	 */
	public Integer getKuin() {

		return kuin;
	}

	/**
	 * @return 传回 kuinDateStr。
	 */
	public String getKuinDateStr() {

		return kuinDateStr;
	}

	/**
	 * @param kuinDateStr
	 *          要设定的 kuinDateStr。
	 */
	public void setKuinDateStr(String kuinDateStr) {

		this.kuinDateStr = kuinDateStr;
	}

	/**
	 * @param kuin
	 *          要设定的 kuin。
	 */
	public void setKuin(Integer kuin) {

		this.kuin = kuin;
	}

	public String getPushDateStr() {

		return pushDateStr;
	}

	public void setPushDateStr(String pushDateStr) {

		this.pushDateStr = pushDateStr;
	}

	public String getPlanDateStr() {

		return planDateStr;
	}

	public void setPlanDateStr(String planDateStr) {

		this.planDateStr = planDateStr;
	}

	public String getContractIdsStr() {

		return contractIdsStr;
	}

	public void setContractIdsStr(String contractIdsStr) {

		this.contractIdsStr = contractIdsStr;
	}

	public String getAd() {

		return ad;
	}

	public void setAd(String ad) {

		this.ad = ad;
	}

	public String getPlanName() {

		return planName;
	}

	public void setPlanName(String planName) {

		this.planName = planName;
	}

	public String getPushName() {

		return pushName;
	}

	public void setPushName(String pushName) {

		this.pushName = pushName;
	}

	public String getOrderBy() {

		return orderBy;
	}

	public void setOrderBy(String orderBy) {

		this.orderBy = orderBy;
	}

	public String getPlanBeginDate() {

		return planBeginDate;
	}

	public void setPlanBeginDate(String planBeginDate) {

		this.planBeginDate = planBeginDate;
	}

	public String getPlanEndDate() {

		return planEndDate;
	}

	public void setPlanEndDate(String planEndDate) {

		this.planEndDate = planEndDate;
	}

	public String getPushBeginDate() {

		return pushBeginDate;
	}

	public void setPushBeginDate(String pushBeginDate) {

		this.pushBeginDate = pushBeginDate;
	}

	public String getPushEndDate() {

		return pushEndDate;
	}

	public void setPushEndDate(String pushEndDate) {

		this.pushEndDate = pushEndDate;
	}

	public long getPlanDays() {

		return planDays;
	}

	public String[] getContractIds() {

		return contractIds;
	}

	public void setContractIds(String[] contractIds) {

		this.contractIds = contractIds;
	}

	public void setPlanDays(long planDays) {

		this.planDays = planDays;
	}

	public String getTypeName() {

		return typeName;
	}

	public void setTypeName(String typeName) {

		this.typeName = typeName;
	}

	/**
	 * @return 距离出车天数。
	 */
	public int getToKuoutDays() {

		return toKuoutDays;
	}

	/**
	 * @param toKuoutDays
	 *          距离出车天数。
	 */
	public void setToKuoutDays(int toKuoutDays) {

		this.toKuoutDays = toKuoutDays;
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
	 * @return 传回 intContIds。
	 */
	public ArrayList<Integer> getIntContIds() {

		return intContIds;
	}

	/**
	 * @param intContIds
	 *          要设定的 intContIds。
	 */
	public void setIntContIds(ArrayList<Integer> intContIds) {

		this.intContIds = intContIds;
	}

	/**
	 * @return 传回 kuinBeginDate。
	 */
	public String getKuinBeginDate() {

		return kuinBeginDate;
	}

	/**
	 * @param kuinBeginDate
	 *          要设定的 kuinBeginDate。
	 */
	public void setKuinBeginDate(String kuinBeginDate) {

		this.kuinBeginDate = kuinBeginDate;
	}

	/**
	 * @return 传回 kuinEndDate。
	 */
	public String getKuinEndDate() {

		return kuinEndDate;
	}

	/**
	 * @param kuinEndDate
	 *          要设定的 kuinEndDate。
	 */
	public void setKuinEndDate(String kuinEndDate) {

		this.kuinEndDate = kuinEndDate;
	}

	/**
	 * @return 传回 flag。
	 */
	public int getFlag() {

		return flag;
	}

	/**
	 * @param flag
	 *          要设定的 flag。
	 */
	public void setFlag(int flag) {

		this.flag = flag;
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

	/**
	 * @return 传回 klBegin。
	 */
	public Integer getKlBegin() {

		return klBegin;
	}

	/**
	 * @param klBegin
	 *          要设定的 klBegin。
	 */
	public void setKlBegin(Integer klBegin) {

		this.klBegin = klBegin;
	}

	/**
	 * @return 传回 klEnd。
	 */
	public Integer getKlEnd() {

		return klEnd;
	}

	/**
	 * @param klEnd
	 *          要设定的 klEnd。
	 */
	public void setKlEnd(Integer klEnd) {

		this.klEnd = klEnd;
	}

	/**
	 * @return 传回 kuling。
	 */
	public String getKuling() {

		return kuling;
	}

	/**
	 * @param kuling
	 *          要设定的 kuling。
	 */
	public void setKuling(String kuling) {

		this.kuling = kuling;
	}

	/**
	 * @return 传回 ku。
	 */
	public String getKu() {

		return ku;
	}

	/**
	 * @param ku
	 *          要设定的 ku。
	 */
	public void setKu(String ku) {

		this.ku = ku;
	}

	/**
	 * @return 传回 khqy。
	 */
	public String getKhqy() {

		return khqy;
	}

	/**
	 * @param khqy
	 *          要设定的 khqy。
	 */
	public void setKhqy(String khqy) {

		this.khqy = khqy;
	}

	/**
	 * @return 传回 yc。
	 */
	public String getYc() {

		return yc;
	}

	/**
	 * @param yc
	 *          要设定的 yc。
	 */
	public void setYc(String yc) {

		this.yc = yc;
	}

	/**
	 * @return 传回 salesUser。
	 */
	public String getSalesUser() {

		return salesUser;
	}

	/**
	 * @param salesUser
	 *          要设定的 salesUser。
	 */
	public void setSalesUser(String salesUser) {

		this.salesUser = salesUser;
	}

	/**
	 * @return 传回 hasRole。
	 */
	public boolean isHasRole() {

		return hasRole;
	}

	public String getCcling() {
		return ccling;
	}

	public void setCcling(String ccling) {
		this.ccling = ccling;
	}

	/**
	 * @param hasRole
	 *          要设定的 hasRole。
	 */
	public void setHasRole(boolean hasRole) {

		this.hasRole = hasRole;
	}

	/**
	 * @return 传回 areaIds。
	 */
	public List<String> getAreaIds() {

		return areaIds;
	}

	/**
	 * @param areaIds
	 *          要设定的 areaIds。
	 */
	public void setAreaIds(List<String> areaIds) {

		this.areaIds = areaIds;
	}

	/**
	 * @return 传回 version。
	 */
	public Integer getVersion() {

		return version;
	}

	/**
	 * @param version
	 *          要设定的 version。
	 */
	public void setVersion(Integer version) {

		this.version = version;
	}

	public Integer getProcessId() {
		return processId;
	}

	public void setProcessId(Integer processId) {
		this.processId = processId;
	}

	public String getProcessName() {
		return processName;
	}

	public void setProcessName(String processName) {
		this.processName = processName;
	}

	public String getPzName() {
		return pzName;
	}

	public void setPzName(String pzName) {
		this.pzName = pzName;
	}

	public Integer getLtsl() {
		return ltsl;
	}

	public void setLtsl(Integer ltsl) {
		this.ltsl = ltsl;
	}

	public Integer getGqsl() {
		return gqsl;
	}

	public void setGqsl(Integer gqsl) {
		this.gqsl = gqsl;
	}

  public String getSqlPart() {
    return sqlPart;
  }

  public void setSqlPart(String sqlPart) {
    this.sqlPart = sqlPart;
  }

	public BigDecimal getPrice() {
		return price;
	}

	public void setPrice(BigDecimal price) {
		this.price = price;
	}

	public BigDecimal getJpj() {
		return jpj;
	}

	public void setJpj(BigDecimal jpj) {
		this.jpj = jpj;
	}

	public BigDecimal getYhj() {
		return yhj;
	}

	public void setYhj(BigDecimal yhj) {
		this.yhj = yhj;
	}

	public BigDecimal getCjj() {
		return cjj;
	}

	public void setCjj(BigDecimal cjj) {
		this.cjj = cjj;
	}

	public BigDecimal getKhfl() {
		return khfl;
	}

	public void setKhfl(BigDecimal khfl) {
		this.khfl = khfl;
	}

	public String getSaleUser() {
		return saleUser;
	}

	public void setSaleUser(String saleUser) {
		this.saleUser = saleUser;
	}

	public Integer getYssyId() {
		return yssyId;
	}

	public void setYssyId(Integer yssyId) {
		this.yssyId = yssyId;
	}

	public BigDecimal getDj() {
		return dj;
	}

	public void setDj(BigDecimal dj) {
		this.dj = dj;
	}

	public BigDecimal getYsMoney() {
		return ysMoney;
	}

	public void setYsMoney(BigDecimal ysMoney) {
		this.ysMoney = ysMoney;
	}

	public String getCompanyName() {
		return companyName;
	}

	public void setCompanyName(String companyName) {
		this.companyName = companyName;
	}

	public List getList() {
		return list;
	}

	public void setList(List list) {
		this.list = list;
	}

	public String getComp() {
		return comp;
	}

	public void setComp(String comp) {
		this.comp = comp;
	}

  public String getTotal() {
    return total;
  }

  public void setTotal(String total) {
    this.total = total;
  }

  public String getPtype() {
    return ptype;
  }

  public void setPtype(String ptype) {
    this.ptype = ptype;
  }

	public Integer getSh() {
		return sh;
	}

	public void setSh(Integer sh) {
		this.sh = sh;
	}

	public Integer getSid() {
		return sid;
	}

	public void setSid(Integer sid) {
		this.sid = sid;
	}

	public SdRoles getRoles() {
		return roles;
	}

	public void setRoles(SdRoles roles) {
		this.roles = roles;
	}

  public List<String> getRoleList() {
    return roleList;
  }

  public void setRoleList(List<String> roleList) {
    this.roleList = roleList;
  }

  public String getStrUid() {
    return strUid;
  }

  public void setStrUid(String strUid) {
    this.strUid = strUid;
  }

	public Integer getKl() {
		return kl;
	}

	public void setKl(Integer kl) {
		this.kl = kl;
	}

	public List<String> getYearMonths() {
		return yearMonths;
	}

	public void setYearMonths(List<String> yearMonths) {
		this.yearMonths = yearMonths;
	}

	public int getCompany() {
		return company;
	}

	public void setCompany(int company) {
		this.company = company;
	}

	public int getJlgq() {
		return jlgq;
	}

	public void setJlgq(int jlgq) {
		this.jlgq = jlgq;
	}

	public String getGgxx() {
		return ggxx;
	}

	public void setGgxx(String ggxx) {
		this.ggxx = ggxx;
	}

	public String getStyleName() {
		return styleName;
	}

	public void setStyleName(String styleName) {
		this.styleName = styleName;
	}

	public String getVin() {
		return vin;
	}

	public void setVin(String vin) {
		this.vin = vin;
	}

  public String getWjBegin() {
    return wjBegin;
  }

  public void setWjBegin(String wjBegin) {
    this.wjBegin = wjBegin;
  }

  public String getWjEnd() {
    return wjEnd;
  }

  public void setWjEnd(String wjEnd) {
    this.wjEnd = wjEnd;
  }

	public String getKpBegin() {
		return kpBegin;
	}

	public void setKpBegin(String kpBegin) {
		this.kpBegin = kpBegin;
	}

	public String getKpEnd() {
		return kpEnd;
	}

	public void setKpEnd(String kpEnd) {
		this.kpEnd = kpEnd;
	}

	public String getJsBegin() {
		return jsBegin;
	}

	public void setJsBegin(String jsBegin) {
		this.jsBegin = jsBegin;
	}

	public String getJsEnd() {
		return jsEnd;
	}

	public void setJsEnd(String jsEnd) {
		this.jsEnd = jsEnd;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getZzr() {
		return zzr;
	}

	public void setZzr(String zzr) {
		this.zzr = zzr;
	}
}
