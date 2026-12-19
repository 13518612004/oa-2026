package com.zhl.oa.model;

import java.math.BigDecimal;
import java.util.List;

/**
 * 合同详情.
 * 
 * <pre>
 * 历史纪录：
 * 2019年8月5日 张龙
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
public class SdContractListCustom extends SdContractList {

	private List<SdYssyCustom> yssyList;
	private Integer sid;
	private String contractIdStr;
	private String bgzc;
	private String spUids;

	private Integer yl;
	private Integer sl;
	private Integer tl;

	// 变更最后日期
	private String bgrqBegin;
	private String bgrqEnd;

	// 投降状态
	private String giveup;

	private String yearMonth;
	private double priceNum;

	// 是否审批人
	private boolean isSp;
	// 库龄
	private String kl;
	// 结算状态 1未 2结算 3开出门证
	private Integer js;

	// 出门证状态，1：未开 2：已开
	private Integer cmz;

	// 明细状态 0： 待审  1：通过 -1：不过 -2：合同作废
	private Integer lstatus;

	// 调车状态 0：未调 1：调完 2：审核中
	private Integer tcStatus;

	/**
	 * 装配计划人
	 */
	private Integer zpplanUid;

	/**
	 * zhangl, 2019年11月24日 <br>
	 * 生产号
	 */
	private String prodNo;

	/**
	 * zhangl, 2019年11月23日 <br>
	 * contract状态
	 */
	private Integer cstatus;

	/**
	 * zhangl, 2019年11月19日 <br>
	 * 合同新增日期起始
	 */
	private String htrqBegin;

	/**
	 * zhangl, 2019年11月19日 <br>
	 * 合同新增日期截止
	 */
	private String htrqEnd;

	/**
	 * zhangl, 2019年11月19日 <br>
	 * 生产进度
	 */
	private String scjd;

	/**
	 * zhangl, 2019年11月19日 <br>
	 * 工序名称
	 */
	private String pname;

	/**
	 * zhangl, 2019年11月19日 <br>
	 * 工序id
	 */
	private int process;
	/**
	 * zhangl, 2019年11月19日 <br>
	 * 入库状态
	 */
	private int kuin;

	/**
	 * zhangl, 2019年11月19日 <br>
	 * 生产进度
	 */
	private int degree;

	/**
	 * zhangl, 2019年11月7日 <br>
	 * 离出车天数
	 */
	private int lcc;

	/**
	 * zhangl, 2019年9月24日 <br>
	 * 修改或变更时的合同明细id
	 */
	private int updateListId;

	/**
	 * zhangl, 2019年9月19日 <br>
	 * 审批流程名称
	 */
	private String spLname;

	/**
	 * zhangl, 2019年9月19日 <br>
	 * 审批流顺序
	 */
	private int spOrd;

	/**
	 * zhangl, 2019年9月18日 <br>
	 * 合同总状态
	 */
	private String conStatus;

	/**
	 * zhangl, 2019年9月16日 <br>
	 * 审批人
	 */
	private String spName;

	/**
	 * zhangl, 2019年9月3日 <br>
	 * 备注类型
	 */
	private int type;

	/**
	 * zhangl, 2019年8月30日 <br>
	 * 备注信息
	 */
	private String remark;

	/**
	 * zhangl, 2019年8月30日 <br>
	 * 差价
	 */
	private int cprice;

	/**
	 * zhangl, 2019年8月30日 <br>
	 * 备注列表
	 */
	private List<String> bzList;

	/**
	 * zhangl, 2019年8月30日 <br>
	 * 差价列表
	 */
	private List<Integer> cpriceList;

	/**
	 * zhangl, 2019年8月26日 <br>
	 * 提报修改/变更人名称
	 */
	private String updateUser;

	/**
	 * zhangl, 2019年8月24日 <br>
	 * 1：变更 2：修改
	 */
	private int flag;

	/**
	 * zhangl, 2019年8月21日 <br>
	 * 合同日期字符
	 */
	private String htrqStr;

	/**
	 * zhangl, 2019年8月21日 <br>
	 * 出车日期字符
	 */
	private String ccrqStr;

	/**
	 * zhangl, 2019年8月19日 <br>
	 * sd_contract_list.id
	 */
	private int listId;

	/**
	 * zhangl, 2019年8月17日 <br>
	 * 区域id-区域编号
	 */
	private String aid;

	/**
	 * zhangl, 2019年8月10日 <br>
	 * 单位（客户）名称
	 */
	private String companyName;

	/**
	 * zhangl, 2019年8月10日 <br>
	 * 个人客户信息
	 */
	private String lxrxx;

	/**
	 * zhangl, 2019年8月10日 <br>
	 * 销售人员
	 */
	private String salesUser;

	/**
	 * zhangl, 2019年8月10日 <br>
	 * 创建人员
	 */
	private String createUser;

	/**
	 * zhangl, 2019年8月10日 <br>
	 * 合同号
	 */
	private String contractNo;

	/**
	 * zhangl, 2019年8月11日 <br>
	 * 销售区域
	 */
	private String areaName;

	/**
	 * zhangl, 2019年8月12日 <br>
	 * 挂车样式
	 */
	private String n1;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n2;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n3;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n4;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n5;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n6;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n7;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n8;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n9;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n10;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n11;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n12;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n13;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n14;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n15;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n16;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n17;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n18;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n19;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n20;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n21;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n22;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n23;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n24;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n25;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n26;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n27;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n28;
	/**
	 * zhangl, 2019年8月10日 <br>
	 * 
	 */
	private String n29;

	private String n30; // 20210624 add
	private String n31; // 20210624 add

	/**
	 * n32:轴数;n33:挡泥板;n34:锁具数量;n35:后卸货平台;n36:悬挂;n37:货箱类型
	 * 20210927 add
	 */
	private String n32;
	private String n33;
	private String n34;
	private String n35;
	private String n36;
	private String n37;

	/**
	 * 20211118add
	 */
	private String n38;
	private String n39;
	private String n40;
	private String n41;
	private String n42;
	private String n43;
	private String n44;
	private String n45;
	private String n46;
	private String n47;

	private String n48;

	private String n49;
	private String n50;
	private String n51;
	private String n52;
	private String n53;
	private String n54;
	private String n55;
	private String n56;
	private String n57;
	private String n58;
	// 批量单主表对应的数量
	private Integer batchCount;
	private Integer invId;
	private Integer invoice;
	private Integer jsType;
	private String title;
	private BigDecimal taxAmount;


	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public BigDecimal getTaxAmount() {
		return taxAmount;
	}

	public void setTaxAmount(BigDecimal taxAmount) {
		this.taxAmount = taxAmount;
	}

	public Integer getJsType() {
		return jsType;
	}

	public void setJsType(Integer jsType) {
		this.jsType = jsType;
	}

	public Integer getInvoice() {
		return invoice;
	}

	public void setInvoice(Integer invoice) {
		this.invoice = invoice;
	}

	public Integer getInvId() {
		return invId;
	}

	public void setInvId(Integer invId) {
		this.invId = invId;
	}

	public Integer getBatchCount() {
		return batchCount;
	}

	public void setBatchCount(Integer batchCount) {
		this.batchCount = batchCount;
	}

	/**
	 * 车型
	 * 20211220 add
	 */
	private String typeName;

	/**
	 * 已选定金（aa-bb，cc-dd）
	 */
	private String yxdj;
  /**
   * 终检贴20211220
   */
	private int xxt;

	/**
	 * 应收账款
	 */
	private BigDecimal ys; // 20220118 add
	/**
	 * 预收使用id
	 */
	private Integer yssyId; // 20220118 add

	// 实收金额
	private BigDecimal ssje;
	// 开票金额
	private BigDecimal kpje;
	// 结算备注
	private String jsBz;
	private String ptype;
	// 签署标识：0个人 1公司
	private int signType;
	private int qualityJd;
	private int finalQuality;

	public int getQualityJd() {
		return qualityJd;
	}

	public void setQualityJd(int qualityJd) {
		this.qualityJd = qualityJd;
	}

	public int getFinalQuality() {
		return finalQuality;
	}

	public void setFinalQuality(int finalQuality) {
		this.finalQuality = finalQuality;
	}

	public int getSignType() {
		return signType;
	}

	public void setSignType(int signType) {
		this.signType = signType;
	}

	public String getPtype() {
		return ptype;
	}

	public void setPtype(String ptype) {
		this.ptype = ptype;
	}

	public BigDecimal getSsje() {
		return ssje;
	}

	public void setSsje(BigDecimal ssje) {
		this.ssje = ssje;
	}

	public BigDecimal getKpje() {
		return kpje;
	}

	public void setKpje(BigDecimal kpje) {
		this.kpje = kpje;
	}

	public String getJsBz() {
		return jsBz;
	}

	public void setJsBz(String jsBz) {
		this.jsBz = jsBz;
	}

	public Integer getYssyId() {
		return yssyId;
	}

	public void setYssyId(Integer yssyId) {
		this.yssyId = yssyId;
	}

	public BigDecimal getYs() {
		return ys;
	}

	public void setYs(BigDecimal ys) {
		this.ys = ys;
	}

	public int getXxt() {
		return xxt;
	}

	public void setXxt(int xxt) {
		this.xxt = xxt;
	}

	public String getTypeName() {
		return typeName;
	}

	public void setTypeName(String typeName) {
		this.typeName = typeName;
	}

	public String getYxdj() {
		return yxdj;
	}

	public void setYxdj(String yxdj) {
		this.yxdj = yxdj;
	}

	/**
	 * @return 传回 companyName。
	 */
	public String getCompanyName() {

		return companyName;
	}

	/**
	 * @param companyName
	 *          要设定的 companyName。
	 */
	public void setCompanyName(String companyName) {

		this.companyName = companyName;
	}

	/**
	 * @return 传回 lxrxx。
	 */
	public String getLxrxx() {

		return lxrxx;
	}

	/**
	 * @param lxrxx
	 *          要设定的 lxrxx。
	 */
	public void setLxrxx(String lxrxx) {

		this.lxrxx = lxrxx;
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
	 * @return 传回 createUser。
	 */
	public String getCreateUser() {

		return createUser;
	}

	/**
	 * @param createUser
	 *          要设定的 createUser。
	 */
	public void setCreateUser(String createUser) {

		this.createUser = createUser;
	}

	/**
	 * @return 传回 n1。
	 */
	public String getN1() {

		return n1;
	}

	/**
	 * @param n1
	 *          要设定的 n1。
	 */
	public void setN1(String n1) {

		this.n1 = n1;
	}

	/**
	 * @return 传回 n2。
	 */
	public String getN2() {

		return n2;
	}

	/**
	 * @param n2
	 *          要设定的 n2。
	 */
	public void setN2(String n2) {

		this.n2 = n2;
	}

	/**
	 * @return 传回 n3。
	 */
	public String getN3() {

		return n3;
	}

	/**
	 * @param n3
	 *          要设定的 n3。
	 */
	public void setN3(String n3) {

		this.n3 = n3;
	}

	/**
	 * @return 传回 n4。
	 */
	public String getN4() {

		return n4;
	}

	/**
	 * @param n4
	 *          要设定的 n4。
	 */
	public void setN4(String n4) {

		this.n4 = n4;
	}

	/**
	 * @return 传回 n5。
	 */
	public String getN5() {

		return n5;
	}

	/**
	 * @param n5
	 *          要设定的 n5。
	 */
	public void setN5(String n5) {

		this.n5 = n5;
	}

	/**
	 * @return 传回 n6。
	 */
	public String getN6() {

		return n6;
	}

	/**
	 * @param n6
	 *          要设定的 n6。
	 */
	public void setN6(String n6) {

		this.n6 = n6;
	}

	/**
	 * @return 传回 n7。
	 */
	public String getN7() {

		return n7;
	}

	/**
	 * @param n7
	 *          要设定的 n7。
	 */
	public void setN7(String n7) {

		this.n7 = n7;
	}

	/**
	 * @return 传回 n8。
	 */
	public String getN8() {

		return n8;
	}

	/**
	 * @param n8
	 *          要设定的 n8。
	 */
	public void setN8(String n8) {

		this.n8 = n8;
	}

	/**
	 * @return 传回 n9。
	 */
	public String getN9() {

		return n9;
	}

	/**
	 * @param n9
	 *          要设定的 n9。
	 */
	public void setN9(String n9) {

		this.n9 = n9;
	}

	/**
	 * @return 传回 n10。
	 */
	public String getN10() {

		return n10;
	}

	/**
	 * @param n10
	 *          要设定的 n10。
	 */
	public void setN10(String n10) {

		this.n10 = n10;
	}

	/**
	 * @return 传回 n11。
	 */
	public String getN11() {

		return n11;
	}

	/**
	 * @param n11
	 *          要设定的 n11。
	 */
	public void setN11(String n11) {

		this.n11 = n11;
	}

	/**
	 * @return 传回 n12。
	 */
	public String getN12() {

		return n12;
	}

	/**
	 * @param n12
	 *          要设定的 n12。
	 */
	public void setN12(String n12) {

		this.n12 = n12;
	}

	/**
	 * @return 传回 n13。
	 */
	public String getN13() {

		return n13;
	}

	/**
	 * @param n13
	 *          要设定的 n13。
	 */
	public void setN13(String n13) {

		this.n13 = n13;
	}

	/**
	 * @return 传回 n14。
	 */
	public String getN14() {

		return n14;
	}

	/**
	 * @param n14
	 *          要设定的 n14。
	 */
	public void setN14(String n14) {

		this.n14 = n14;
	}

	/**
	 * @return 传回 n15。
	 */
	public String getN15() {

		return n15;
	}

	/**
	 * @param n15
	 *          要设定的 n15。
	 */
	public void setN15(String n15) {

		this.n15 = n15;
	}

	/**
	 * @return 传回 n16。
	 */
	public String getN16() {

		return n16;
	}

	/**
	 * @param n16
	 *          要设定的 n16。
	 */
	public void setN16(String n16) {

		this.n16 = n16;
	}

	/**
	 * @return 传回 n17。
	 */
	public String getN17() {

		return n17;
	}

	/**
	 * @param n17
	 *          要设定的 n17。
	 */
	public void setN17(String n17) {

		this.n17 = n17;
	}

	/**
	 * @return 传回 n18。
	 */
	public String getN18() {

		return n18;
	}

	/**
	 * @param n18
	 *          要设定的 n18。
	 */
	public void setN18(String n18) {

		this.n18 = n18;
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
	 * @return 传回 n19。
	 */
	public String getN19() {

		return n19;
	}

	/**
	 * @param n19
	 *          要设定的 n19。
	 */
	public void setN19(String n19) {

		this.n19 = n19;
	}

	/**
	 * @return 传回 n20。
	 */
	public String getN20() {

		return n20;
	}

	/**
	 * @param n20
	 *          要设定的 n20。
	 */
	public void setN20(String n20) {

		this.n20 = n20;
	}

	/**
	 * @return 传回 n21。
	 */
	public String getN21() {

		return n21;
	}

	/**
	 * @param n21
	 *          要设定的 n21。
	 */
	public void setN21(String n21) {

		this.n21 = n21;
	}

	/**
	 * @return 传回 n22。
	 */
	public String getN22() {

		return n22;
	}

	/**
	 * @param n22
	 *          要设定的 n22。
	 */
	public void setN22(String n22) {

		this.n22 = n22;
	}

	/**
	 * @return 传回 n23。
	 */
	public String getN23() {

		return n23;
	}

	/**
	 * @param n23
	 *          要设定的 n23。
	 */
	public void setN23(String n23) {

		this.n23 = n23;
	}

	/**
	 * @return 传回 n24。
	 */
	public String getN24() {

		return n24;
	}

	/**
	 * @param n24
	 *          要设定的 n24。
	 */
	public void setN24(String n24) {

		this.n24 = n24;
	}

	/**
	 * @return 传回 n25。
	 */
	public String getN25() {

		return n25;
	}

	/**
	 * @param n25
	 *          要设定的 n25。
	 */
	public void setN25(String n25) {

		this.n25 = n25;
	}

	/**
	 * @return 传回 n26。
	 */
	public String getN26() {

		return n26;
	}

	/**
	 * @param n26
	 *          要设定的 n26。
	 */
	public void setN26(String n26) {

		this.n26 = n26;
	}

	/**
	 * @return 传回 n27。
	 */
	public String getN27() {

		return n27;
	}

	/**
	 * @param n27
	 *          要设定的 n27。
	 */
	public void setN27(String n27) {

		this.n27 = n27;
	}

	/**
	 * @return 传回 n28。
	 */
	public String getN28() {

		return n28;
	}

	/**
	 * @param n28
	 *          要设定的 n28。
	 */
	public void setN28(String n28) {

		this.n28 = n28;
	}

	/**
	 * @return 传回 n29。
	 */
	public String getN29() {

		return n29;
	}

	/**
	 * @param n29
	 *          要设定的 n29。
	 */
	public void setN29(String n29) {

		this.n29 = n29;
	}

	/**
	 * @return 传回 contractNo。
	 */
	public String getContractNo() {

		return contractNo;
	}

	/**
	 * @param contractNo
	 *          要设定的 contractNo。
	 */
	public void setContractNo(String contractNo) {

		this.contractNo = contractNo;
	}

	public Integer getCmz() {
		return cmz;
	}

	public void setCmz(Integer cmz) {
		this.cmz = cmz;
	}

	/**
	 * @return 传回 aid。
	 */
	public String getAid() {

		return aid;
	}

	/**
	 * @param aid
	 *          要设定的 aid。
	 */
	public void setAid(String aid) {

		this.aid = aid;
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
	 * @return 传回 htrqStr。
	 */
	public String getHtrqStr() {

		return htrqStr;
	}

	/**
	 * @param htrqStr
	 *          要设定的 htrqStr。
	 */
	public void setHtrqStr(String htrqStr) {

		this.htrqStr = htrqStr;
	}

	/**
	 * @return 传回 ccrqStr。
	 */
	public String getCcrqStr() {

		return ccrqStr;
	}

	/**
	 * @param ccrqStr
	 *          要设定的 ccrqStr。
	 */
	public void setCcrqStr(String ccrqStr) {

		this.ccrqStr = ccrqStr;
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
	 * @return 传回 updateUser。
	 */
	public String getUpdateUser() {

		return updateUser;
	}

	/**
	 * @param updateUser
	 *          要设定的 updateUser。
	 */
	public void setUpdateUser(String updateUser) {

		this.updateUser = updateUser;
	}

	/**
	 * @return 传回 bzList。
	 */
	public List<String> getBzList() {

		return bzList;
	}

	/**
	 * @param bzList
	 *          要设定的 bzList。
	 */
	public void setBzList(List<String> bzList) {

		this.bzList = bzList;
	}

	/**
	 * @return 传回 cpriceList。
	 */
	public List<Integer> getCpriceList() {

		return cpriceList;
	}

	/**
	 * @param cpriceList
	 *          要设定的 cpriceList。
	 */
	public void setCpriceList(List<Integer> cpriceList) {

		this.cpriceList = cpriceList;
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
	 * @return 传回 cprice。
	 */
	public int getCprice() {

		return cprice;
	}

	/**
	 * @param cprice
	 *          要设定的 cprice。
	 */
	public void setCprice(int cprice) {

		this.cprice = cprice;
	}

	/**
	 * @return 传回 type。
	 */
	public int getType() {

		return type;
	}

	/**
	 * @param type
	 *          要设定的 type。
	 */
	public void setType(int type) {

		this.type = type;
	}

	/**
	 * @return 传回 spName。
	 */
	public String getSpName() {

		return spName;
	}

	/**
	 * @param spName
	 *          要设定的 spName。
	 */
	public void setSpName(String spName) {

		this.spName = spName;
	}

	/**
	 * @return 传回 conStatus。
	 */
	public String getConStatus() {

		return conStatus;
	}

	/**
	 * @param conStatus
	 *          要设定的 conStatus。
	 */
	public void setConStatus(String conStatus) {

		this.conStatus = conStatus;
	}

	/**
	 * @return 传回 spOrd。
	 */
	public int getSpOrd() {

		return spOrd;
	}

	/**
	 * @param spOrd
	 *          要设定的 spOrd。
	 */
	public void setSpOrd(int spOrd) {

		this.spOrd = spOrd;
	}

	/**
	 * @return 传回 spLname。
	 */
	public String getSpLname() {

		return spLname;
	}

	/**
	 * @param spLname
	 *          要设定的 spLname。
	 */
	public void setSpLname(String spLname) {

		this.spLname = spLname;
	}

	/**
	 * @return 传回 updateListId。
	 */
	public int getUpdateListId() {

		return updateListId;
	}

	/**
	 * @param updateListId
	 *          要设定的 updateListId。
	 */
	public void setUpdateListId(int updateListId) {

		this.updateListId = updateListId;
	}

	/**
	 * @return 传回 lcc。
	 */
	public int getLcc() {

		return lcc;
	}

	/**
	 * @param lcc
	 *          要设定的 lcc。
	 */
	public void setLcc(int lcc) {

		this.lcc = lcc;
	}

	/**
	 * @return 传回 process。
	 */
	public int getProcess() {

		return process;
	}

	/**
	 * @param process
	 *          要设定的 process。
	 */
	public void setProcess(int process) {

		this.process = process;
	}

	/**
	 * @return 传回 kuin。
	 */
	public int getKuin() {

		return kuin;
	}

	/**
	 * @param kuin
	 *          要设定的 kuin。
	 */
	public void setKuin(int kuin) {

		this.kuin = kuin;
	}

	/**
	 * @return 传回 degree。
	 */
	public int getDegree() {

		return degree;
	}

	/**
	 * @param degree
	 *          要设定的 degree。
	 */
	public void setDegree(int degree) {

		this.degree = degree;
	}

	/**
	 * @return 传回 pname。
	 */
	public String getPname() {

		return pname;
	}

	/**
	 * @param pname
	 *          要设定的 pname。
	 */
	public void setPname(String pname) {

		this.pname = pname;
	}

	/**
	 * @return 传回 htrqBegin。
	 */
	public String getHtrqBegin() {

		return htrqBegin;
	}

	/**
	 * @param htrqBegin
	 *          要设定的 htrqBegin。
	 */
	public void setHtrqBegin(String htrqBegin) {

		this.htrqBegin = htrqBegin;
	}

	/**
	 * @return 传回 htrqEnd。
	 */
	public String getHtrqEnd() {

		return htrqEnd;
	}

	/**
	 * @param htrqEnd
	 *          要设定的 htrqEnd。
	 */
	public void setHtrqEnd(String htrqEnd) {

		this.htrqEnd = htrqEnd;
	}

	/**
	 * @return 传回 scjd。
	 */
	public String getScjd() {

		return scjd;
	}

	/**
	 * @param scjd
	 *          要设定的 scjd。
	 */
	public void setScjd(String scjd) {

		this.scjd = scjd;
	}

	/**
	 * @return 传回 cstatus。
	 */
	public Integer getCstatus() {

		return cstatus;
	}

	/**
	 * @param cstatus
	 *          要设定的 cstatus。
	 */
	public void setCstatus(Integer cstatus) {

		this.cstatus = cstatus;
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

	public String getN30() {
		return n30;
	}

	public void setN30(String n30) {
		this.n30 = n30;
	}

	public String getN31() {
		return n31;
	}

	public void setN31(String n31) {
		this.n31 = n31;
	}

	public Integer getZpplanUid() {
		return zpplanUid;
	}

	public void setZpplanUid(Integer zpplanUid) {
		this.zpplanUid = zpplanUid;
	}

	public Integer getTcStatus() {
		return tcStatus;
	}

	public void setTcStatus(Integer tcStatus) {
		this.tcStatus = tcStatus;
	}

	public Integer getLstatus() {
		return lstatus;
	}

	public void setLstatus(Integer lstatus) {
		this.lstatus = lstatus;
	}

	public String getN32() {
		return n32;
	}

	public void setN32(String n32) {
		this.n32 = n32;
	}

	public String getN33() {
		return n33;
	}

	public void setN33(String n33) {
		this.n33 = n33;
	}

	public String getN34() {
		return n34;
	}

	public void setN34(String n34) {
		this.n34 = n34;
	}

	public String getN35() {
		return n35;
	}

	public void setN35(String n35) {
		this.n35 = n35;
	}

	public String getN36() {
		return n36;
	}

	public void setN36(String n36) {
		this.n36 = n36;
	}

	public String getN37() {
		return n37;
	}

	public void setN37(String n37) {
		this.n37 = n37;
	}

	public String getN38() {
		return n38;
	}

	public void setN38(String n38) {
		this.n38 = n38;
	}

	public String getN39() {
		return n39;
	}

	public void setN39(String n39) {
		this.n39 = n39;
	}

	public String getN40() {
		return n40;
	}

	public void setN40(String n40) {
		this.n40 = n40;
	}

	public String getN41() {
		return n41;
	}

	public void setN41(String n41) {
		this.n41 = n41;
	}

	public String getN42() {
		return n42;
	}

	public void setN42(String n42) {
		this.n42 = n42;
	}

	public String getN43() {
		return n43;
	}

	public void setN43(String n43) {
		this.n43 = n43;
	}

	public String getN44() {
		return n44;
	}

	public void setN44(String n44) {
		this.n44 = n44;
	}

	public String getN45() {
		return n45;
	}

	public void setN45(String n45) {
		this.n45 = n45;
	}

	public String getN46() {
		return n46;
	}

	public void setN46(String n46) {
		this.n46 = n46;
	}

	public Integer getJs() {
		return js;
	}

	public void setJs(Integer js) {
		this.js = js;
	}

	public String getN47() {
		return n47;
	}

	public void setN47(String n47) {
		this.n47 = n47;
	}

	public String getKl() {
		return kl;
	}

	public void setKl(String kl) {
		this.kl = kl;
	}

	public boolean isSp() {
		return isSp;
	}

	public void setSp(boolean sp) {
		isSp = sp;
	}

	public double getPriceNum() {
		return priceNum;
	}

	public void setPriceNum(double priceNum) {
		this.priceNum = priceNum;
	}

	public String getN48() {
		return n48;
	}

	public void setN48(String n48) {
		this.n48 = n48;
	}

	public String getGiveup() {
		return giveup;
	}

	public void setGiveup(String giveup) {
		this.giveup = giveup;
	}

	public String getYearMonth() {
		return yearMonth;
	}

	public void setYearMonth(String yearMonth) {
		this.yearMonth = yearMonth;
	}

	public String getBgrqBegin() {
		return bgrqBegin;
	}

	public void setBgrqBegin(String bgrqBegin) {
		this.bgrqBegin = bgrqBegin;
	}

	public String getBgrqEnd() {
		return bgrqEnd;
	}

	public void setBgrqEnd(String bgrqEnd) {
		this.bgrqEnd = bgrqEnd;
	}

	public String getN49() {
		return n49;
	}

	public void setN49(String n49) {
		this.n49 = n49;
	}

	public String getN50() {
		return n50;
	}

	public void setN50(String n50) {
		this.n50 = n50;
	}

	public String getN51() {
		return n51;
	}

	public void setN51(String n51) {
		this.n51 = n51;
	}

	public String getN52() {
		return n52;
	}

	public void setN52(String n52) {
		this.n52 = n52;
	}

	public String getN53() {
		return n53;
	}

	public void setN53(String n53) {
		this.n53 = n53;
	}

	public String getN54() {
		return n54;
	}

	public void setN54(String n54) {
		this.n54 = n54;
	}

	public String getN55() {
		return n55;
	}

	public void setN55(String n55) {
		this.n55 = n55;
	}

	public String getN56() {
		return n56;
	}

	public void setN56(String n56) {
		this.n56 = n56;
	}

	public String getN57() {
		return n57;
	}

	public void setN57(String n57) {
		this.n57 = n57;
	}

	public String getN58() {
		return n58;
	}

	public void setN58(String n58) {
		this.n58 = n58;
	}

	@Override
	public String getBgzc() {
		return bgzc;
	}

	@Override
	public void setBgzc(String bgzc) {
		this.bgzc = bgzc;
	}

	public String getSpUids() {
		return spUids;
	}

	public void setSpUids(String spUids) {
		this.spUids = spUids;
	}

	public Integer getSid() {
		return sid;
	}

	public void setSid(Integer sid) {
		this.sid = sid;
	}

	public Integer getYl() {
		return yl;
	}

	public void setYl(Integer yl) {
		this.yl = yl;
	}

	public Integer getSl() {
		return sl;
	}

	public void setSl(Integer sl) {
		this.sl = sl;
	}

	public Integer getTl() {
		return tl;
	}

	public void setTl(Integer tl) {
		this.tl = tl;
	}

	public String getContractIdStr() {
		return contractIdStr;
	}

	public void setContractIdStr(String contractIdStr) {
		this.contractIdStr = contractIdStr;
	}

	public List<SdYssyCustom> getYssyList() {
		return yssyList;
	}

	public void setYssyList(List<SdYssyCustom> yssyList) {
		this.yssyList = yssyList;
	}
}