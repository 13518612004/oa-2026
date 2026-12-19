package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.zhl.oa.mapper.*;
import com.zhl.oa.mapper.custom.*;
import com.zhl.oa.model.*;
import com.zhl.oa.service.DepotService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;

import java.math.BigDecimal;
import java.util.*;

/**
 * 仓库service
 * @author zhangl
 * @date 20211216
 */
public class DepotServiceImpl implements DepotService {

  private ProductMapperCustom productMapperCustom;
  private KuoutMapper kuoutMapper;
  private KuoutMapperCustom kuoutMapperCustom;
  private KuoutlistMapper kuoutlistMapper;
  private KuMapperCustom kuMapperCustom;
  private KuMapper kuMapper;
  private Kuoutlist2Mapper kuoutlist2Mapper;
  private BigDecimal myZero = new BigDecimal(0);
  private SortonehyMapperCustom sortonehyMapperCustom;
  private Kuoutlist2MapperCustom kuoutlist2MapperCustom;
  private GateMapper gateMapper;
  private SortonehyMapper sortonehyMapper;
  private SysSdkBillfieldvalueMapper sysSdkBillfieldvalueMapper;

  public SysSdkBillfieldvalueMapper getSysSdkBillfieldvalueMapper() {
    return sysSdkBillfieldvalueMapper;
  }

  public void setSysSdkBillfieldvalueMapper(SysSdkBillfieldvalueMapper sysSdkBillfieldvalueMapper) {
    this.sysSdkBillfieldvalueMapper = sysSdkBillfieldvalueMapper;
  }

  public GateMapper getGateMapper() {
    return gateMapper;
  }

  public void setGateMapper(GateMapper gateMapper) {
    this.gateMapper = gateMapper;
  }

  public SortonehyMapper getSortonehyMapper() {
    return sortonehyMapper;
  }

  public void setSortonehyMapper(SortonehyMapper sortonehyMapper) {
    this.sortonehyMapper = sortonehyMapper;
  }

  public Kuoutlist2MapperCustom getKuoutlist2MapperCustom() {
    return kuoutlist2MapperCustom;
  }

  public void setKuoutlist2MapperCustom(Kuoutlist2MapperCustom kuoutlist2MapperCustom) {
    this.kuoutlist2MapperCustom = kuoutlist2MapperCustom;
  }

  public SortonehyMapperCustom getSortonehyMapperCustom() {
    return sortonehyMapperCustom;
  }

  public void setSortonehyMapperCustom(SortonehyMapperCustom sortonehyMapperCustom) {
    this.sortonehyMapperCustom = sortonehyMapperCustom;
  }

  public KuMapper getKuMapper() {
    return kuMapper;
  }

  public void setKuMapper(KuMapper kuMapper) {
    this.kuMapper = kuMapper;
  }

  public Kuoutlist2Mapper getKuoutlist2Mapper() {
    return kuoutlist2Mapper;
  }

  public void setKuoutlist2Mapper(Kuoutlist2Mapper kuoutlist2Mapper) {
    this.kuoutlist2Mapper = kuoutlist2Mapper;
  }

  public KuMapperCustom getKuMapperCustom() {
    return kuMapperCustom;
  }

  public void setKuMapperCustom(KuMapperCustom kuMapperCustom) {
    this.kuMapperCustom = kuMapperCustom;
  }

  public KuoutMapperCustom getKuoutMapperCustom() {
    return kuoutMapperCustom;
  }

  public void setKuoutMapperCustom(KuoutMapperCustom kuoutMapperCustom) {
    this.kuoutMapperCustom = kuoutMapperCustom;
  }

  public KuoutlistMapper getKuoutlistMapper() {
    return kuoutlistMapper;
  }

  public void setKuoutlistMapper(KuoutlistMapper kuoutlistMapper) {
    this.kuoutlistMapper = kuoutlistMapper;
  }

  public KuoutMapper getKuoutMapper() {
    return kuoutMapper;
  }

  public void setKuoutMapper(KuoutMapper kuoutMapper) {
    this.kuoutMapper = kuoutMapper;
  }

  public ProductMapperCustom getProductMapperCustom() {
    return productMapperCustom;
  }

  public void setProductMapperCustom(ProductMapperCustom productMapperCustom) {
    this.productMapperCustom = productMapperCustom;
  }

  /**
   * 根据条件查询物料信息
   * @param productCustom
   * @return
   */
  @Override
  public Map queryPtByParams(ProductCustom productCustom) {
    LogUtil.debug("============PageSize："+productCustom.getPageSize());
    LogUtil.debug("============getPageIndex："+productCustom.getPageIndex());

//    (pageSize * (pageIndex - 1) + 1) and pageSize*pageIndex

    List<ProductCustom> productList = this.productMapperCustom.selectByParams(productCustom);
    PageModel pageModel = this.productMapperCustom.selectByParamsPage(productCustom);
    pageModel.setPageSize(productCustom.getPageSize());
    Map<String, Object> prodMap = new HashMap<>();
    prodMap.put("productList", productList);
    prodMap.put("pageModel", pageModel);
    return prodMap;
  }

  /**
   * 查询物料总库存
   * @param ord
   * @return
   */
  @Override
  public List<ProductCustom> queryKuSumById(int ord) {
    return this.productMapperCustom.selectKuSumById(ord);
  }

  /**
   * 新建出库申请
   * @param kuoutCustom
   * @return
   */
  @Override
  public BaseResult createKuout(KuoutCustom kuoutCustom) {
    BaseResult br = new BaseResult(false);
    try {
      kuoutCustom.setTitle(kuoutCustom.getTitle() + kuoutCustom.getConNO());
      kuoutCustom.setDate3(kuoutCustom.getDate7());
      kuoutCustom.setComplete1(CodeUtil.ONE);
      kuoutCustom.setOrder1(CodeUtil.ZERO); // 默认
      kuoutCustom.setDel(CodeUtil.ONE);
//      kuoutCustom.setKg(63); // TODO: 暂时不写， 库管员审批完后显示
//
//      String currentDateStr = "CK_" + DateUtil.formatDateUnPattern();
//      String ckbh = this.getKuoutMapperCustom().selectMaxCkbh(currentDateStr);
//      String s = this.getKuoutMapperCustom().selectMaxCkbh(DateUtil.formatDateUnPattern());
//      kuoutCustom.setCkbh(this.queryMaxCkbh());
      kuoutCustom.setCkbh(OaUtil.generateNo(this.getKuoutMapperCustom().selectMaxCkbh(DateUtil.formatDateUnPattern()), "CK_"));
      kuoutCustom.setStatus(CodeUtil.FOUR); // 4待审 0不过
      kuoutCustom.setSort1(CodeUtil.FOUR); // 4直接出库 出库类型
      kuoutCustom.setSource(CodeUtil.ZERO); // 默认
      kuoutCustom.setAreaid(CodeUtil.ZERO); // 默认
      kuoutCustom.setFromid(CodeUtil.ZERO); // 默认
      kuoutCustom.setIsminuskuout(CodeUtil.ZERO); // 默认
//      kuoutCustom.setZdy5(1052);  // 领料单位
//      kuoutCustom.setZdy6(1052);  // 领料单位
      this.getKuoutMapper().insert(kuoutCustom);

      LogUtil.debug("出库主表id："+kuoutCustom.getOrd());
      if (kuoutCustom.getOrd() != null) {
        this.createKuoutlist(kuoutCustom);
        br.setMsg(PropUtil.getMsg("M031"));
        br.setStatus(true);
      }
      else {
        br.setMsg(PropUtil.getMsg("M027", "出库主表"));
        throw new Exception(br.getMsg());
      }
    }
    catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
    }
    return br;
  }

  // 获取最大出库编号
  private String queryMaxCkbh() {
    String currentDateStr = "CK_" + DateUtil.formatDateUnPattern();
    String ckbh = this.getKuoutMapperCustom().selectMaxCkbh(currentDateStr);
    LogUtil.debug("当前编号："+ckbh);
    if (null == ckbh) {
      ckbh =  currentDateStr + "001";
    }
    else {
      int no = (Integer.valueOf(StringUtils.right(ckbh, 3))) + 1;
//      StringUtils.leftPad(no+"",3, "0");
      ckbh = currentDateStr + StringUtils.leftPad(no+"",3, "0");;
    }
    return ckbh;
  }


  /**
   * 新增出库明细表
   * @param kuoutCustom
   */
  private void createKuoutlist(KuoutCustom kuoutCustom) {
    // 申请数量list
    List sqcounts = kuoutCustom.getSqcounts();
    // 物料单位list
    List punits = kuoutCustom.getPunits();
    // 物料id list
    List<Integer> pids = kuoutCustom.getPids();

    for (int i = 0; i < sqcounts.size(); i++) {
      if (StringUtils.isNotEmpty(sqcounts.get(i).toString())) {
        Kuoutlist kuoutlist = new Kuoutlist();
        kuoutlist.setKuout(kuoutCustom.getOrd());
        kuoutlist.setOrd(Integer.valueOf(pids.get(i).toString()));
        kuoutlist.setNum1(new BigDecimal(sqcounts.get(i).toString()));
        BigDecimal zero = new BigDecimal(CodeUtil.ZERO);
        kuoutlist.setNum2(zero);
        kuoutlist.setNum3(zero);
        kuoutlist.setNum4(zero);
        kuoutlist.setUnit(Integer.valueOf(punits.get(i).toString()));
        kuoutlist.setBz(1015); // 默认
        kuoutlist.setDate7(new Date());
        kuoutlist.setOrder1(CodeUtil.ZERO);
        kuoutlist.setDel(CodeUtil.ONE);
        kuoutlist.setMoney1(zero);
        kuoutlist.setCompany(CodeUtil.ZERO);
        kuoutlist.setIntro(zero);
        kuoutlist.setZdy5(CodeUtil.ZERO);
        kuoutlist.setZdy6(CodeUtil.ZERO);
        kuoutlist.setProductattr1(CodeUtil.ZERO);
        kuoutlist.setProductattr2(CodeUtil.ZERO);

        this.getKuoutlistMapper().insert(kuoutlist);
      }
    }
  }

  /**
   * 查询出库主表
   * @param kuoutCustom
   * @return
   */
  @Override
  public List<KuoutCustom> queryKuoutList(KuoutCustom kuoutCustom) {
    kuoutCustom.setRoleList(OaUtil.parseStringToList(kuoutCustom.getRoleStr()));
    kuoutCustom.setDel(CodeUtil.ONE);
    LogUtil.debug("查询权限 ："+kuoutCustom.getRoleStr());
    return StringUtils.isEmpty(kuoutCustom.getRoleStr()) ? null : this.getKuoutMapperCustom().selectKuoutList(kuoutCustom);
  }

  /**
   * 查询出库和申请明细
   * @param kuoutCustom
   * @return
   */
  @Override
  public Map<String, Object> queryKuoutSqDetail(KuoutCustom kuoutCustom) {
    LogUtil.debug("出库Id："+kuoutCustom.getOrd());
    kuoutCustom.setDel(CodeUtil.ONE);
    kuoutCustom.setRoleList(OaUtil.parseStringToList(kuoutCustom.getRoleStr()));

    LogUtil.debug("getComplete1>>>:"+kuoutCustom.getComplete1());
    LogUtil.debug("getStatus>>>:"+kuoutCustom.getStatus());
    List<KuoutCustom> kuoutCustoms = this.getKuoutMapperCustom().selectKuoutList(kuoutCustom);

    Map<String, Object> mapData = new HashMap<>();
    if (kuoutCustoms.size() == 1) {
      KuoutCustom kuoutCustom1 = kuoutCustoms.get(0);
      List<KuoutCustom> kuoutSqList = this.getKuoutMapperCustom().selectKuoutSqDetails(kuoutCustom1.getOrd());
      mapData.put("kuout", kuoutCustom1);
      mapData.put("kuoutSqList", kuoutSqList);
    }
    return mapData;
  }

  /**
   * 初始化出库审批数据
   * @param kuoutCustom
   * @return
   */
  @Override
  public Map<String, Object> queryKuoutForSp(KuoutCustom kuoutCustom) {

    kuoutCustom.setDel(CodeUtil.ONE);
    kuoutCustom.setRoleList(OaUtil.parseStringToList(kuoutCustom.getRoleStr()));
    List<KuoutCustom> kuoutCustoms = this.getKuoutMapperCustom().selectKuoutList(kuoutCustom);

    Map<String, Object> mapData = new HashMap<>();
    if (kuoutCustoms.size() == 1) {
      KuoutCustom kuoutCustom1 = kuoutCustoms.get(0);
      List<KuoutCustom> kuoutSqList = this.getKuoutMapperCustom().selectKuoutSqDetails(kuoutCustom1.getOrd());
      // 查询当前库存
      for (KuoutCustom kc: kuoutSqList
           ) {
        kc.setMyList(this.getKuoutMapperCustom().selectSumKuByOrd(kc.getpId()));
      }
      mapData.put("kuout", kuoutCustom1);
      mapData.put("kuoutSqList", kuoutSqList);
    }

    return mapData;
  }

  /**
   * 审批出库（出库）
   * @param kuoutCustom
   * @return
   */
  @Override
  public BaseResult createSpKuout(KuoutCustom kuoutCustom) {

    BaseResult br = new BaseResult(false);
    LogUtil.debug(kuoutCustom.getOrd());
    LogUtil.debug(kuoutCustom.getCateout());
    LogUtil.debug(kuoutCustom.getPids().size());
    LogUtil.debug(kuoutCustom.getSpCounts().size());
    // 未删除的
    kuoutCustom.setDel(CodeUtil.ONE);
    try {
        // 查询出库主表
        Kuout kuout = this.getKuoutMapper().selectByPrimaryKey(kuoutCustom.getOrd());

        if (kuout != null) {

          // 修改出库主表
          kuout.setDate5(kuoutCustom.getDate5());
          // 库管意见
          kuout.setIntro2(kuoutCustom.getIntro2());
          // 新增库管
          kuout.setKg(kuoutCustom.getCateout());

          // 审批结果为“同意”后进行出库操作
          if (kuoutCustom.getSpjg() == CodeUtil.THREE) {
            // 审批状态
            kuout.setComplete1(kuoutCustom.getSpjg());
            // 审核完毕（。）
            kuout.setStatus(CodeUtil.ONE);
            // 出库审批人
            kuout.setCateout(kuoutCustom.getCateout());

            this.getKuoutMapper().updateByPrimaryKey(kuout);

            // 出库标题相关 2022-11-26
            this.createKuoutInfo(kuout.getOrd(), kuout.getCateid(), kuout.getZdy5(), kuout.getZdy6());

            // 查询出库申请表
            List<KuoutCustom> kuoutSqList = this.getKuoutMapperCustom().selectKuoutSqDetails(kuout.getOrd());
            // 审批数
            List<Double> spCounts = kuoutCustom.getSpCounts();
            // 物料id
            List<Integer> spPids = kuoutCustom.getPids();
            // 指定出库数据
            List<String> yzds = kuoutCustom.getYzd();

            double kuoutSum = 0;

            // 遍历申请明细
            for (KuoutCustom kc : kuoutSqList) {
              // 遍历审批出库数量大于零的物料
              for (int i = 0; i < spPids.size(); i++) {
                if (kc.getpId().equals(spPids.get(i))) {
                  // 出库数量
                  double kuoutCount = spCounts.get(i);
                  // 如果审批数量为零，则跳过  // 新增出库数量零的判断20220624
                  if (kuoutCount == 0) {break;}
                  kuoutSum += kuoutCount;

                  // 出库已指定数据
                  String yzd = yzds.get(i);
                  // 先进先出操作明细
                  double kcqs = (yzd.length() > 1) ? this.zhidingKuOut(kc, kuoutCustom, yzd, kuout, kuoutCount) : this.firstInfirstOut(kc, kuoutCustom, kuout, kuoutCount);
                  // 库存不足
                  if (kcqs > 0) {
                    throw new Exception(String.format("(%s)库存不足", kc.getpName()));
                  }
                }
              }
            }
            if (kuoutSum == 0){
              // 出库数量为零
              br.setMsg(PropUtil.getMsg("M033"));
            }
          }
          else {
            kuout.setComplete1(CodeUtil.TWO);
            kuout.setStatus(CodeUtil.MINUS_ONE);
            this.kuoutMapper.updateByPrimaryKey(kuout);
            LogUtil.debug("否决出库。。。。");
            br.setMsg("否决出库");
            br.setStatus(true);
          }
          // 操作成功
          br.setMsg((br.getMsg() == null) ? PropUtil.getMsg("M031") : br.getMsg());
          br.setStatus(true);
        }
        else {
          br.setMsg(PropUtil.getMsg("996"));
        }

    }
    catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
    }
    return br;
  }

  @Override
  public void createKuoutInfoForTest(Integer kuoutId, Integer cateid, Integer lldw, Integer lltype) {
    this.createKuoutInfo(kuoutId, cateid, lldw, lltype);
  }

  /**
   * 出库信息（领料人、领料单位、领料类型）
   * @param kuoutId 出库id
   * @param cateid  领料人
   * @param lldw    领料单位
   * @param lltype  领料类型
   */
  private void createKuoutInfo(Integer kuoutId, Integer cateid, Integer lldw, Integer lltype){

    Gate gate = this.gateMapper.selectByPrimaryKey(cateid);
    Sortonehy sortLldw = this.sortonehyMapper.selectByPrimaryKey(lldw);
    Sortonehy sortLltype = this.sortonehyMapper.selectByPrimaryKey(lltype);
    SysSdkBillfieldvalue sysBill = new SysSdkBillfieldvalue();
    int billType = 62001;
    // 领料人
    int lyId = 590;
    // 领料单位
    int dwId = 594;
    // 出库类型
    int lxId = 595;

    // 新增领用人
    sysBill.setBilltype(billType);
    sysBill.setBilllisttype(CodeUtil.ZERO);
    sysBill.setBillid(kuoutId);
    sysBill.setListid(CodeUtil.ZERO);
    sysBill.setFieldid(lyId);
    sysBill.setInheritid(lyId);
    sysBill.setValue(gate.getName());
    this.sysSdkBillfieldvalueMapper.insert(sysBill);
    // 新增领料单位
    sysBill.setBilltype(billType);
    sysBill.setBilllisttype(CodeUtil.ZERO);
    sysBill.setBillid(kuoutId);
    sysBill.setListid(CodeUtil.ZERO);
    sysBill.setFieldid(dwId);
    sysBill.setInheritid(dwId);
    sysBill.setValue(sortLldw.getSort1());
    this.sysSdkBillfieldvalueMapper.insert(sysBill);

    // 新增出库类型
    sysBill.setBilltype(billType);
    sysBill.setBilllisttype(CodeUtil.ZERO);
    sysBill.setBillid(kuoutId);
    sysBill.setListid(CodeUtil.ZERO);
    sysBill.setFieldid(lxId);
    sysBill.setInheritid(lxId);
    sysBill.setValue(sortLltype.getSort1());
    this.sysSdkBillfieldvalueMapper.insert(sysBill);
  }

  /**
   * 先进先出操作明细
   * @param kc
   * @param kuoutCustom
   * @param kuout
   * @param kuoutCount
   * @return 库存不足数量
   */
  private double firstInfirstOut(KuoutCustom kc, KuoutCustom kuoutCustom, Kuout kuout, double kuoutCount) {
    // 查询库存列表
    List<Ku> kuList = this.getKuMapperCustom().selectByPid(kc.getpId());
    for (Ku ku : kuList) {
      // 当前库存
      double curKc = ku.getNum2().doubleValue();
      // 出库分支数
      double kuoutCount2 = (curKc >= kuoutCount) ? kuoutCount : curKc;
      // 220422update 剩余库存=当前库存-出库分支数
      this.geKuoutlist2(kc, kuoutCustom, kuout, ku, kuoutCount2);

      // 若该批次库存数不够，则进入下次循环
      kuoutCount -= curKc;
      if (kuoutCount <= 0) {
        break;
      }
    }
    return kuoutCount;
  }

  private double zhidingKuOut(KuoutCustom kc, KuoutCustom kuoutCustom, String yzd, Kuout kuout, double kuoutCount) throws Exception {
    // 查询库存列表
    List<Ku> kuList = this.getKuMapperCustom().selectByPid(kc.getpId());

    // 已指定格式："kuId&count;kuId&count;"
    String[] yzds = yzd.split(";");
    // 指定已出库数量
    double yckCount = 0;
    for (int i = 0; i < yzds.length; i++) {
      String[] kuoutInfo = yzds[i].split("&");
      Integer kuId = Integer.valueOf(kuoutInfo[0]);
      Double outCount = Double.valueOf(kuoutInfo[1]);
      // 出库指定数大于零的
      if (outCount > 0) {
        for (Ku ku : kuList) {
          if (ku.getId().equals(kuId)) {
            double curKc = ku.getNum2().doubleValue();
            // 出库分支数
            if (curKc >= outCount) {
              double kuoutCount2 = (curKc >= outCount) ? outCount : curKc;
              yckCount += kuoutCount2;
              this.geKuoutlist2(kc, kuoutCustom, kuout, ku, kuoutCount2);
            } else {
              throw new Exception(String.format("指定[%d]库存数不足", ku.getOrd()));
            }
          }
        }
      }
    }
    return (kuoutCount - yckCount);




//    for (Ku ku : kuList) {
//      // 当前库存
//      double curKc = ku.getNum2().doubleValue();
//      // 出库分支数
//      double kuoutCount2 = (curKc >= kuoutCount) ? kuoutCount : curKc;
//      // 220422update 剩余库存=当前库存-出库分支数
//      this.geKuoutlist2(kc, kuoutCustom, kuout, ku, kuoutCount2);
//
//      // 若该批次库存数不够，则进入下次循环
//      kuoutCount -= curKc;
//      if (kuoutCount <= 0) {
//        break;
//      }
//    }
//    return kuoutCount;
  }


  private void geKuoutlist2(KuoutCustom kc, KuoutCustom kuoutCustom, Kuout kuout, Ku ku, double kuoutCount2) {

    ku.setNum2(ku.getNum2().subtract(new BigDecimal(kuoutCount2)));
    this.getKuMapper().updateByPrimaryKey(ku);
    Kuoutlist2 kuoutlist2 = new Kuoutlist2();
    // pid
    kuoutlist2.setOrd(ku.getOrd());
    // 单位
    kuoutlist2.setUnit(ku.getUnit());
    // 成本价
    kuoutlist2.setPrice1(ku.getPrice1());
    kuoutlist2.setPrice2(myZero);
    // 出库明细数
    kuoutlist2.setNum1(new BigDecimal(kuoutCount2));
    kuoutlist2.setNum2(myZero);
    kuoutlist2.setNum3(myZero);
    // 成本总价
    kuoutlist2.setMoney1(kuoutlist2.getPrice1().multiply(kuoutlist2.getNum1()));
    kuoutlist2.setM2Orderid(CodeUtil.ZERO);
    kuoutlist2.setPricemonth(myZero);
    kuoutlist2.setAssistnum(myZero);
    kuoutlist2.setBz(CodeUtil.F5);
    kuoutlist2.setJs(myZero);
    kuoutlist2.setPh(ku.getPh());
    kuoutlist2.setXlh(ku.getXlh());
    kuoutlist2.setCompany(CodeUtil.ZERO);
    kuoutlist2.setContract(CodeUtil.ZERO);
    kuoutlist2.setContractlist(CodeUtil.ZERO);
    // 出库主表id
    kuoutlist2.setKuout(kuout.getOrd());
    // 出库申请明细id
    kuoutlist2.setKuoutlist(Integer.valueOf(kc.getKlId()));
    kuoutlist2.setArea(CodeUtil.ZERO);
    kuoutlist2.setTrade(CodeUtil.ZERO);
    // 库存id
    kuoutlist2.setKu(ku.getId());
    // 仓库id
    kuoutlist2.setCk(ku.getCk());
    // 采购id
    kuoutlist2.setCaigoulist(ku.getCaigoulist());
    // 入库id
    kuoutlist2.setKuinlist(ku.getKuinlist());
    // 供应商id
    kuoutlist2.setGys(ku.getGys());
    // 审批日期 == kuout.date5
    kuoutlist2.setDate1(kuoutCustom.getDate5());
    // 操作日期
    kuoutlist2.setDate7(kuoutCustom.getDate7());
    //删除 1正常
    kuoutlist2.setDel(CodeUtil.ONE);
    // 审批人员（出库人员）
    kuoutlist2.setAddcate(kuoutCustom.getCateout());
    kuoutlist2.setMxid(CodeUtil.ZERO);
    // 直接出库
    kuoutlist2.setSort1(CodeUtil.FOUR);
    kuoutlist2.setIsminus(CodeUtil.ZERO);
    // 库存编号（暂为空）
    kuoutlist2.setStorecode("");
    // 核算数量
    kuoutlist2.setCostnum(myZero);
    // 核算成本
    kuoutlist2.setCostmoney(kuoutlist2.getMoney1());
    // 核算状态
    kuoutlist2.setCoststatus(CodeUtil.ZERO);
    kuoutlist2.setProductattr1(CodeUtil.ZERO);
    kuoutlist2.setProductattr2(CodeUtil.ZERO);
    // 最终成本
    kuoutlist2.setFinamoney(kuoutlist2.getMoney1());
    this.getKuoutlist2Mapper().insert(kuoutlist2);
  }

  /**
   * 计算有效出库
   * @param kuoutCustom
   * @return
   */
  private Map<String, Object> calcOutCount(KuoutCustom kuoutCustom) {

    List<Double> spCounts = kuoutCustom.getSpCounts();
    List<Integer> spPids = kuoutCustom.getPids();

    for (int i = 0; i < spCounts.size(); i++) {
      if (spCounts.get(i) <= 0) {
        spCounts.remove(i);
        spPids.remove(i);
      }
    }

    Map<String, Object> myData = new HashMap<>();
    myData.put("flag", (spCounts.size() > 0));
    myData.put("spCounts", spCounts);
    myData.put("spPids", spPids);

    return myData;
  }

  /**
   * 查询出库类别
   * @return
   */
  @Override
  public List<Sortonehy> queryOutType() {
    return this.sortonehyMapperCustom.selectOutType();
  }

  /**
   * 查询出库明细
   * @param kuoutlist2Custom
   * @return Map<String, Object>
   */
  @Override
  public Map<String, Object> queryKuoutDetail(Kuoutlist2Custom kuoutlist2Custom) {
    LogUtil.debug(kuoutlist2Custom);
    List<Map<String, Object>> kuoutDetails = this.kuoutlist2MapperCustom.selectKuoutDetail(kuoutlist2Custom);
    PageModel pageModel = new PageModel(kuoutlist2Custom.getPageSize());
    pageModel = this.kuoutlist2MapperCustom.selectKuoutDetailPageModel(kuoutlist2Custom);
    pageModel.setPageSize(kuoutlist2Custom.getPageSize());
    Map<String, Object> map = new HashMap<>();
    map.put("kuoutDetails", kuoutDetails);
    map.put("pageModel", pageModel);

    LogUtil.debug("数据串："+JSON.toJSONString(map));
    LogUtil.debug(Base64.getEncoder().encodeToString(JSON.toJSONString(map).getBytes()));
    return map;
  }

  @Override
  public JSONArray queryKuoutDetailDownload(Kuoutlist2Custom kuoutlist2Custom) {
    kuoutlist2Custom.setPageSize(9999999);
    kuoutlist2Custom.setPageIndex(1);
    List<Map<String, Object>> kuoutDetails = this.kuoutlist2MapperCustom.selectKuoutDetail(kuoutlist2Custom);
    ArrayList<Map<String, Object>> kuoutList = new ArrayList<Map<String, Object>>();
    int serNum = 1;
    for (Map<String, Object> m: kuoutDetails
         ) {
      LinkedHashMap<String, Object> linkMap = new LinkedHashMap<String, Object>();
      linkMap.put("serNum", serNum++);
      linkMap.put("qrdate", DateUtil.formatDate((Date)m.get("qrdate")));
      linkMap.put("pname", m.get("pname"));
      linkMap.put("type1", m.get("type1"));
      linkMap.put("sort1", m.get("sort1"));
      linkMap.put("num1", m.get("num1"));
      linkMap.put("price1", NumUtil.fmtBigDecimal2(m.get("price1")));
      linkMap.put("money1", NumUtil.fmtBigDecimal2(m.get("money1")));
      linkMap.put("ph", m.get("ph"));
      linkMap.put("ck", m.get("ck"));
      linkMap.put("lldw", m.get("lldw"));

      kuoutList.add(linkMap);
    }

    HashMap<String, Object> dataMap = new HashMap<>();
    dataMap.put("sheetData", kuoutList);
    dataMap.put("sheetHeader", Arrays.asList("序号,出库日期,名称,型号,单位,数量,单价,总价,批号,仓库,领料单位".split(",")));
    dataMap.put("sheetFilter", Arrays.asList("serNum,qrdate,pname,type1,sort1,num1,price1,money1,ph,ck,lldw".split(",")));
    List<Map> list = new ArrayList<>();
    list.add(dataMap);
    JSONArray jsonArray = JSONArray.parseArray(JSON.toJSONString(list));
    LogUtil.debug("------------");
    LogUtil.debug(jsonArray);
    return  jsonArray;
//    return '['+JSONObject.fromObject(dataMap).toString() + ']';
  }

  /**
   * 根据物料ord查询库存信息
   * @param ord
   * @return
   */
  @Override
  public List<KuCustom> queryKuInfo(Integer ord) {
    return this.kuMapperCustom.selectByPord(ord);
  }

  public static void main(String[] args) {

//    System.out.println(StringUtils.leftPad("15",3, "0"));

    String a = "2022-05-06";
    String time = DateUtil.formatTime();
    String datetime = String.format("%s %s", a, time);
    System.out.println(datetime);
    System.out.println(DateUtil.parseDateTime(datetime));
  }
}
