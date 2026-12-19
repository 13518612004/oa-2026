
// ~ Package Declaration
// ==================================================

package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.mapper.*;
import com.zhl.oa.mapper.custom.*;
import com.zhl.oa.model.*;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.ContractService;
import com.zhl.oa.tools.*;
import com.zhl.oa.utils.*;
import com.zhl.oa.utils.eqb.SendRequest;
import org.apache.commons.lang3.StringUtils;
import org.apache.poi.ss.usermodel.Workbook;
import org.springframework.beans.BeanUtils;
import org.springframework.util.CollectionUtils;

import java.io.FileOutputStream;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.time.*;
import java.time.format.DateTimeFormatter;
import java.util.*;

// ~ Comments
// ==================================================

/**
 * 合同类.
 *
 * <pre>
 * 历史纪录：
 * 2019年7月25日 张龙
 * 	新建档案
 * </pre>
 *
 * @author <pre>
 * SD
 * 	张龙
 * PG
 * 	张龙
 * UT
 *
 * MA
 *         </pre>
 * @version $Rev$
 * <p>
 * <p/>
 * $Id$
 */
public class ContractServiceImpl implements ContractService {

  // ~ Static Fields
  // ==================================================

  public static final int invoiceApplyModel = PropUtil.getInt("img.model.invoiceApply");

  // ~ Fields
  // ==================================================

  private TelMapper telMapper;
  private TelMapperCustom telMapperCustom;
  private PersonMapperCustom personMapperCustom;
  private SdHtModelMapperCustom sdHtModelMapperCustom;
  private SdOptionMapper sdOptionMapper;
  private SdOptionMapperCustom sdOptionMapperCustom;
  private SdYwqyMapperCustom sdYwqyMapperCustom;
  private SdContractListMapper sdContractListMapper;
  private SdContractListMapperCustom sdContractListMapperCustom;
  private SdContractMapper sdContractMapper;
  private SdContractMapperCustom sdContractMapperCustom;
  private SdXpbzMapper sdXpbzMapper;
  private SdSpListMapperCustom sdSpListMapperCustom;
  private GateMapperCustom gateMapperCustom;
  private SdSpDetailMapper sdSpDetailMapper;
  private SdGgxxMapperCustom sdGgxxMapperCustom;
  private SdContractBgMapper sdContractBgMapper;
  private SdContractBgMapperCustom sdContractBgMapperCustom;
  private SdFieldsMapperCustom sdFieldsMapperCustom;
  private SdPlanTicheMapper sdPlanTicheMapper;
  private SdPlanTicheMapperCustom sdPlanTicheMapperCustom;
  private SdGgxxLogMapper sdGgxxLogMapper;
  private SdYsMapper sdYsMapper;
  private SdYssyMapper sdYssyMapper;
  private SdYssyListMapper sdYssyListMapper;
  private SdYssyMapperCustom sdYssyMapperCustom;
  private SdSwitchMapper sdSwitchMapper;
  private SdSwitchMapperCustom sdSwitchMapperCustom;
  private SdTcMapper sdTcMapper;
  private SdTcMapperCustom sdTcMapperCustom;
  private SdYssyListMapperCustom sdYssyListMapperCustom;
  private SdBankMapperCustom sdBankMapperCustom;
  private SdYsMapperCustom sdYsMapperCustom;
  private SdTaskMapperCustom sdTaskMapperCustom;
  private SdGgxxMapper sdGgxxMapper;
  private CommonService commonService;
  private SdPassMapperCustom sdPassMapperCustom;
  private SdPassMapper sdPassMapper;
  private SdSurrenderMapper sdSurrenderMapper;
  private SdSurrenderMapperCustom sdSurrenderMapperCustom;
  private SdAppProcessMapper sdAppProcessMapper;
  private SdAppProcessMapperCustom sdAppProcessMapperCustom;
  private SdStModelMapperCustom sdStModelMapperCustom;
  private SdXpbzMapperCustom sdXpbzMapperCustom;
  private SdImagesMapperCustom sdImagesMapperCustom;
  private SdImagesMapper sdImagesMapper;
  private SdZppgdMapper sdZppgdMapper;
  private SdZppgdMapperCustom sdZppgdMapperCustom;
  private SdTcyyMapper sdTcyyMapper;
  private SdTcyyMapperCustom sdTcyyMapperCustom;
  private SdContractSignLogMapper sdContractSignLogMapper;
  private SdContractSignLogMapperCustom sdContractSignLogMapperCustom;
  private SdContractDispatchMapper sdContractDispatchMapper;
  private SdContractDispatchMapperCustom sdContractDispatchMapperCustom;
  private SdCarTypeMapper sdCarTypeMapper;
  private SdTcyyPlanMapperCustom sdTcyyPlanMapperCustom;
  private SdTcyyPlanMapper sdTcyyPlanMapper;
  private SdContractDisSpMapper sdContractDisSpMapper;
  private SdContractDisSpMapperCustom sdContractDisSpMapperCustom;
  private InvoiceApplyMapper invoiceApplyMapper;
  private InvoiceApplyMapperCustom invoiceApplyMapperCustom;
  private InvoiceApplySpMapperCustom invoiceApplySpMapperCustom;
  private InvoiceApplySpMapper invoiceApplySpMapper;
  private IncomServiceImpl incomService;

// ~ Constructors
  // ==================================================

  // ~ Methods
  // ==================================================


  public IncomServiceImpl getIncomService() {
    return incomService;
  }

  public void setIncomService(IncomServiceImpl incomService) {
    this.incomService = incomService;
  }

  public static int getInvoiceApplyModel() {
    return invoiceApplyModel;
  }

  public InvoiceApplySpMapper getInvoiceApplySpMapper() {
    return invoiceApplySpMapper;
  }

  public void setInvoiceApplySpMapper(InvoiceApplySpMapper invoiceApplySpMapper) {
    this.invoiceApplySpMapper = invoiceApplySpMapper;
  }

  public InvoiceApplySpMapperCustom getInvoiceApplySpMapperCustom() {
    return invoiceApplySpMapperCustom;
  }

  public void setInvoiceApplySpMapperCustom(InvoiceApplySpMapperCustom invoiceApplySpMapperCustom) {
    this.invoiceApplySpMapperCustom = invoiceApplySpMapperCustom;
  }

  public InvoiceApplyMapper getInvoiceApplyMapper() {
    return invoiceApplyMapper;
  }

  public void setInvoiceApplyMapper(InvoiceApplyMapper invoiceApplyMapper) {
    this.invoiceApplyMapper = invoiceApplyMapper;
  }

  public InvoiceApplyMapperCustom getInvoiceApplyMapperCustom() {
    return invoiceApplyMapperCustom;
  }

  public void setInvoiceApplyMapperCustom(InvoiceApplyMapperCustom invoiceApplyMapperCustom) {
    this.invoiceApplyMapperCustom = invoiceApplyMapperCustom;
  }

  public SdContractDisSpMapperCustom getSdContractDisSpMapperCustom() {
    return sdContractDisSpMapperCustom;
  }

  public void setSdContractDisSpMapperCustom(SdContractDisSpMapperCustom sdContractDisSpMapperCustom) {
    this.sdContractDisSpMapperCustom = sdContractDisSpMapperCustom;
  }

  public SdContractDisSpMapper getSdContractDisSpMapper() {
    return sdContractDisSpMapper;
  }

  public void setSdContractDisSpMapper(SdContractDisSpMapper sdContractDisSpMapper) {
    this.sdContractDisSpMapper = sdContractDisSpMapper;
  }

  public SdTcyyPlanMapper getSdTcyyPlanMapper() {
    return sdTcyyPlanMapper;
  }

  public void setSdTcyyPlanMapper(SdTcyyPlanMapper sdTcyyPlanMapper) {
    this.sdTcyyPlanMapper = sdTcyyPlanMapper;
  }

  public SdTcyyPlanMapperCustom getSdTcyyPlanMapperCustom() {
    return sdTcyyPlanMapperCustom;
  }

  public void setSdTcyyPlanMapperCustom(SdTcyyPlanMapperCustom sdTcyyPlanMapperCustom) {
    this.sdTcyyPlanMapperCustom = sdTcyyPlanMapperCustom;
  }

  public TelMapper getTelMapper() {
    return telMapper;
  }

  public void setTelMapper(TelMapper telMapper) {
    this.telMapper = telMapper;
  }

  public SdCarTypeMapper getSdCarTypeMapper() {
    return sdCarTypeMapper;
  }

  public void setSdCarTypeMapper(SdCarTypeMapper sdCarTypeMapper) {
    this.sdCarTypeMapper = sdCarTypeMapper;
  }

  public SdContractDispatchMapper getSdContractDispatchMapper() {
    return sdContractDispatchMapper;
  }

  public void setSdContractDispatchMapper(SdContractDispatchMapper sdContractDispatchMapper) {
    this.sdContractDispatchMapper = sdContractDispatchMapper;
  }

  public SdContractDispatchMapperCustom getSdContractDispatchMapperCustom() {
    return sdContractDispatchMapperCustom;
  }

  public void setSdContractDispatchMapperCustom(SdContractDispatchMapperCustom sdContractDispatchMapperCustom) {
    this.sdContractDispatchMapperCustom = sdContractDispatchMapperCustom;
  }

  public SdContractSignLogMapperCustom getSdContractSignLogMapperCustom() {
    return sdContractSignLogMapperCustom;
  }

  public void setSdContractSignLogMapperCustom(SdContractSignLogMapperCustom sdContractSignLogMapperCustom) {
    this.sdContractSignLogMapperCustom = sdContractSignLogMapperCustom;
  }

  public SdContractSignLogMapper getSdContractSignLogMapper() {
    return sdContractSignLogMapper;
  }

  public void setSdContractSignLogMapper(SdContractSignLogMapper sdContractSignLogMapper) {
    this.sdContractSignLogMapper = sdContractSignLogMapper;
  }

  public SdTcyyMapper getSdTcyyMapper() {
    return sdTcyyMapper;
  }

  public void setSdTcyyMapper(SdTcyyMapper sdTcyyMapper) {
    this.sdTcyyMapper = sdTcyyMapper;
  }

  public SdTcyyMapperCustom getSdTcyyMapperCustom() {
    return sdTcyyMapperCustom;
  }

  public void setSdTcyyMapperCustom(SdTcyyMapperCustom sdTcyyMapperCustom) {
    this.sdTcyyMapperCustom = sdTcyyMapperCustom;
  }

  public SdZppgdMapperCustom getSdZppgdMapperCustom() {
    return sdZppgdMapperCustom;
  }

  public void setSdZppgdMapperCustom(SdZppgdMapperCustom sdZppgdMapperCustom) {
    this.sdZppgdMapperCustom = sdZppgdMapperCustom;
  }

  public SdZppgdMapper getSdZppgdMapper() {
    return sdZppgdMapper;
  }

  public void setSdZppgdMapper(SdZppgdMapper sdZppgdMapper) {
    this.sdZppgdMapper = sdZppgdMapper;
  }

  public SdImagesMapper getSdImagesMapper() {
    return sdImagesMapper;
  }

  public void setSdImagesMapper(SdImagesMapper sdImagesMapper) {
    this.sdImagesMapper = sdImagesMapper;
  }

  public SdImagesMapperCustom getSdImagesMapperCustom() {
    return sdImagesMapperCustom;
  }

  public void setSdImagesMapperCustom(SdImagesMapperCustom sdImagesMapperCustom) {
    this.sdImagesMapperCustom = sdImagesMapperCustom;
  }

  public SdXpbzMapperCustom getSdXpbzMapperCustom() {
    return sdXpbzMapperCustom;
  }

  public void setSdXpbzMapperCustom(SdXpbzMapperCustom sdXpbzMapperCustom) {
    this.sdXpbzMapperCustom = sdXpbzMapperCustom;
  }

  public SdStModelMapperCustom getSdStModelMapperCustom() {
    return sdStModelMapperCustom;
  }

  public void setSdStModelMapperCustom(SdStModelMapperCustom sdStModelMapperCustom) {
    this.sdStModelMapperCustom = sdStModelMapperCustom;
  }

  public SdAppProcessMapperCustom getSdAppProcessMapperCustom() {
    return sdAppProcessMapperCustom;
  }

  public void setSdAppProcessMapperCustom(SdAppProcessMapperCustom sdAppProcessMapperCustom) {
    this.sdAppProcessMapperCustom = sdAppProcessMapperCustom;
  }

  public SdSurrenderMapperCustom getSdSurrenderMapperCustom() {
    return sdSurrenderMapperCustom;
  }

  public void setSdSurrenderMapperCustom(SdSurrenderMapperCustom sdSurrenderMapperCustom) {
    this.sdSurrenderMapperCustom = sdSurrenderMapperCustom;
  }

  public SdAppProcessMapper getSdAppProcessMapper() {
    return sdAppProcessMapper;
  }

  public void setSdAppProcessMapper(SdAppProcessMapper sdAppProcessMapper) {
    this.sdAppProcessMapper = sdAppProcessMapper;
  }

  public SdSurrenderMapper getSdSurrenderMapper() {
    return sdSurrenderMapper;
  }

  public void setSdSurrenderMapper(SdSurrenderMapper sdSurrenderMapper) {
    this.sdSurrenderMapper = sdSurrenderMapper;
  }

  public SdPassMapper getSdPassMapper() {
    return sdPassMapper;
  }

  public void setSdPassMapper(SdPassMapper sdPassMapper) {
    this.sdPassMapper = sdPassMapper;
  }

  public SdPassMapperCustom getSdPassMapperCustom() {
    return sdPassMapperCustom;
  }

  public void setSdPassMapperCustom(SdPassMapperCustom sdPassMapperCustom) {
    this.sdPassMapperCustom = sdPassMapperCustom;
  }

  public CommonService getCommonService() {
    return commonService;
  }

  public void setCommonService(CommonService commonService) {
    this.commonService = commonService;
  }

  public SdGgxxMapper getSdGgxxMapper() {
    return sdGgxxMapper;
  }

  public void setSdGgxxMapper(SdGgxxMapper sdGgxxMapper) {
    this.sdGgxxMapper = sdGgxxMapper;
  }

  public SdYsMapperCustom getSdYsMapperCustom() {
    return sdYsMapperCustom;
  }

  public void setSdYsMapperCustom(SdYsMapperCustom sdYsMapperCustom) {
    this.sdYsMapperCustom = sdYsMapperCustom;
  }

  public SdBankMapperCustom getSdBankMapperCustom() {
    return sdBankMapperCustom;
  }

  public void setSdBankMapperCustom(SdBankMapperCustom sdBankMapperCustom) {
    this.sdBankMapperCustom = sdBankMapperCustom;
  }

  public SdYssyListMapperCustom getSdYssyListMapperCustom() {
    return sdYssyListMapperCustom;
  }

  public void setSdYssyListMapperCustom(SdYssyListMapperCustom sdYssyListMapperCustom) {
    this.sdYssyListMapperCustom = sdYssyListMapperCustom;
  }

  public SdTcMapper getSdTcMapper() {
    return sdTcMapper;
  }

  public void setSdTcMapper(SdTcMapper sdTcMapper) {
    this.sdTcMapper = sdTcMapper;
  }

  public SdTcMapperCustom getSdTcMapperCustom() {
    return sdTcMapperCustom;
  }

  public void setSdTcMapperCustom(SdTcMapperCustom sdTcMapperCustom) {
    this.sdTcMapperCustom = sdTcMapperCustom;
  }

  public SdYssyMapperCustom getSdYssyMapperCustom() {
    return sdYssyMapperCustom;
  }

  public void setSdYssyMapperCustom(SdYssyMapperCustom sdYssyMapperCustom) {
    this.sdYssyMapperCustom = sdYssyMapperCustom;
  }

  public SdSwitchMapper getSdSwitchMapper() {
    return sdSwitchMapper;
  }

  public void setSdSwitchMapper(SdSwitchMapper sdSwitchMapper) {
    this.sdSwitchMapper = sdSwitchMapper;
  }

  public SdSwitchMapperCustom getSdSwitchMapperCustom() {
    return sdSwitchMapperCustom;
  }

  public void setSdSwitchMapperCustom(SdSwitchMapperCustom sdSwitchMapperCustom) {
    this.sdSwitchMapperCustom = sdSwitchMapperCustom;
  }

  public SdYssyListMapper getSdYssyListMapper() {
    return sdYssyListMapper;
  }

  public void setSdYssyListMapper(SdYssyListMapper sdYssyListMapper) {
    this.sdYssyListMapper = sdYssyListMapper;
  }

  public SdYssyMapper getSdYssyMapper() {
    return sdYssyMapper;
  }

  public void setSdYssyMapper(SdYssyMapper sdYssyMapper) {
    this.sdYssyMapper = sdYssyMapper;
  }

  public SdYsMapper getSdYsMapper() {
    return sdYsMapper;
  }

  public void setSdYsMapper(SdYsMapper sdYsMapper) {
    this.sdYsMapper = sdYsMapper;
  }

  public SdGgxxLogMapper getSdGgxxLogMapper() {
    return sdGgxxLogMapper;
  }

  public void setSdGgxxLogMapper(SdGgxxLogMapper sdGgxxLogMapper) {
    this.sdGgxxLogMapper = sdGgxxLogMapper;
  }

  public SdPlanTicheMapper getSdPlanTicheMapper() {
    return sdPlanTicheMapper;
  }

  public void setSdPlanTicheMapper(SdPlanTicheMapper sdPlanTicheMapper) {
    this.sdPlanTicheMapper = sdPlanTicheMapper;
  }

  public SdPlanTicheMapperCustom getSdPlanTicheMapperCustom() {
    return sdPlanTicheMapperCustom;
  }

  public void setSdPlanTicheMapperCustom(SdPlanTicheMapperCustom sdPlanTicheMapperCustom) {
    this.sdPlanTicheMapperCustom = sdPlanTicheMapperCustom;
  }

  public SdFieldsMapperCustom getSdFieldsMapperCustom() {
    return sdFieldsMapperCustom;
  }

  public void setSdFieldsMapperCustom(SdFieldsMapperCustom sdFieldsMapperCustom) {
    this.sdFieldsMapperCustom = sdFieldsMapperCustom;
  }

  public SdContractBgMapper getSdContractBgMapper() {
    return sdContractBgMapper;
  }

  public void setSdContractBgMapper(SdContractBgMapper sdContractBgMapper) {
    this.sdContractBgMapper = sdContractBgMapper;
  }

  public SdContractBgMapperCustom getSdContractBgMapperCustom() {
    return sdContractBgMapperCustom;
  }

  public void setSdContractBgMapperCustom(SdContractBgMapperCustom sdContractBgMapperCustom) {
    this.sdContractBgMapperCustom = sdContractBgMapperCustom;
  }

  /**
   * @return 传回 sdContractMapperCustom。
   */
  public SdContractMapperCustom getSdContractMapperCustom() {

    return sdContractMapperCustom;
  }

  /**
   * @param sdContractMapperCustom 要设定的 sdContractMapperCustom。
   */
  public void setSdContractMapperCustom(SdContractMapperCustom sdContractMapperCustom) {

    this.sdContractMapperCustom = sdContractMapperCustom;
  }

  /**
   * @return 传回 sdGgxxMapperCustom。
   */
  public SdGgxxMapperCustom getSdGgxxMapperCustom() {

    return sdGgxxMapperCustom;
  }

  /**
   * @param sdGgxxMapperCustom 要设定的 sdGgxxMapperCustom。
   */
  public void setSdGgxxMapperCustom(SdGgxxMapperCustom sdGgxxMapperCustom) {

    this.sdGgxxMapperCustom = sdGgxxMapperCustom;
  }

  /**
   * @return 传回 sdSpDetailMapper。
   */
  public SdSpDetailMapper getSdSpDetailMapper() {

    return sdSpDetailMapper;
  }

  /**
   * @param sdSpDetailMapper 要设定的 sdSpDetailMapper。
   */
  public void setSdSpDetailMapper(SdSpDetailMapper sdSpDetailMapper) {

    this.sdSpDetailMapper = sdSpDetailMapper;
  }

  /**
   * @return 传回 sdSpListMapperCustom。
   */
  public SdSpListMapperCustom getSdSpListMapperCustom() {

    return sdSpListMapperCustom;
  }

  /**
   * @param sdSpListMapperCustom 要设定的 sdSpListMapperCustom。
   */
  public void setSdSpListMapperCustom(SdSpListMapperCustom sdSpListMapperCustom) {

    this.sdSpListMapperCustom = sdSpListMapperCustom;
  }

  /**
   * @return 传回 gateMapperCustom。
   */
  public GateMapperCustom getGateMapperCustom() {

    return gateMapperCustom;
  }

  /**
   * @param gateMapperCustom 要设定的 gateMapperCustom。
   */
  public void setGateMapperCustom(GateMapperCustom gateMapperCustom) {

    this.gateMapperCustom = gateMapperCustom;
  }

  /**
   * @return 传回 sdXpbzMapper。
   */
  public SdXpbzMapper getSdXpbzMapper() {

    return sdXpbzMapper;
  }

  /**
   * @param sdXpbzMapper 要设定的 sdXpbzMapper。
   */
  public void setSdXpbzMapper(SdXpbzMapper sdXpbzMapper) {

    this.sdXpbzMapper = sdXpbzMapper;
  }

  /**
   * @return 传回 sdContractListMapper。
   */
  public SdContractListMapper getSdContractListMapper() {

    return sdContractListMapper;
  }

  /**
   * @return 传回 sdOptionMapper。
   */
  public SdOptionMapper getSdOptionMapper() {

    return sdOptionMapper;
  }

  /**
   * @param sdOptionMapper 要设定的 sdOptionMapper。
   */
  public void setSdOptionMapper(SdOptionMapper sdOptionMapper) {

    this.sdOptionMapper = sdOptionMapper;
  }

  /**
   * @return 传回 sdContractMapper。
   */
  public SdContractMapper getSdContractMapper() {

    return sdContractMapper;
  }

  /**
   * @param sdContractMapper 要设定的 sdContractMapper。
   */
  public void setSdContractMapper(SdContractMapper sdContractMapper) {

    this.sdContractMapper = sdContractMapper;
  }

  /**
   * @param sdContractListMapper 要设定的 sdContractListMapper。
   */
  public void setSdContractListMapper(SdContractListMapper sdContractListMapper) {

    this.sdContractListMapper = sdContractListMapper;
  }

  /**
   * @return 传回 telMapperCustom。
   */
  public TelMapperCustom getTelMapperCustom() {

    return telMapperCustom;
  }

  /**
   * @return 传回 sdContractListMapperCustom。
   */
  public SdContractListMapperCustom getSdContractListMapperCustom() {

    return sdContractListMapperCustom;
  }

  /**
   * @param sdContractListMapperCustom 要设定的 sdContractListMapperCustom。
   */
  public void setSdContractListMapperCustom(SdContractListMapperCustom sdContractListMapperCustom) {

    this.sdContractListMapperCustom = sdContractListMapperCustom;
  }

  /**
   * @return 传回 sdYwqyMapperCustom。
   */
  public SdYwqyMapperCustom getSdYwqyMapperCustom() {

    return sdYwqyMapperCustom;
  }

  /**
   * @param sdYwqyMapperCustom 要设定的 sdYwqyMapperCustom。
   */
  public void setSdYwqyMapperCustom(SdYwqyMapperCustom sdYwqyMapperCustom) {

    this.sdYwqyMapperCustom = sdYwqyMapperCustom;
  }

  /**
   * @return 传回 sdHtModelMapperCustom。
   */
  public SdHtModelMapperCustom getSdHtModelMapperCustom() {

    return sdHtModelMapperCustom;
  }

  /**
   * @param sdHtModelMapperCustom 要设定的 sdHtModelMapperCustom。
   */
  public void setSdHtModelMapperCustom(SdHtModelMapperCustom sdHtModelMapperCustom) {

    this.sdHtModelMapperCustom = sdHtModelMapperCustom;
  }

  /**
   * @return 传回 sdOptionMapperCustom。
   */
  public SdOptionMapperCustom getSdOptionMapperCustom() {

    return sdOptionMapperCustom;
  }

  /**
   * @param sdOptionMapperCustom 要设定的 sdOptionMapperCustom。
   */
  public void setSdOptionMapperCustom(SdOptionMapperCustom sdOptionMapperCustom) {

    this.sdOptionMapperCustom = sdOptionMapperCustom;
  }

  /**
   * @param telMapperCustom 要设定的 telMapperCustom。
   */
  public void setTelMapperCustom(TelMapperCustom telMapperCustom) {

    this.telMapperCustom = telMapperCustom;
  }

  /**
   * @return 传回 personMapperCustom。
   */
  public PersonMapperCustom getPersonMapperCustom() {

    return personMapperCustom;
  }

  /**
   * @param personMapperCustom 要设定的 personMapperCustom。
   */
  public void setPersonMapperCustom(PersonMapperCustom personMapperCustom) {

    this.personMapperCustom = personMapperCustom;
  }

  public SdTaskMapperCustom getSdTaskMapperCustom() {
    return sdTaskMapperCustom;
  }

  public void setSdTaskMapperCustom(SdTaskMapperCustom sdTaskMapperCustom) {
    this.sdTaskMapperCustom = sdTaskMapperCustom;
  }

  /*
   * 2019年7月25日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#getCustomers(java.lang.Integer)
   */
  @Override
  public List<TelCustom> getCustomers(Integer uid) {

    return this.getTelMapperCustom().selectCustomer(uid + "");
  }

  @Override
  public List<TelCustom> getCustomersByName(String name) {
    return null;
  }

  /*
   * 2019年7月25日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#getPersons(java.lang.Integer)
   */
  @Override
  public List<PersonCustom> getPersons(Integer customerId) {

    return this.getPersonMapperCustom().selectPersons(customerId);
  }

  /*
   * 2019年7月30日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#getModelOptions(int)
   */
  @Override
  public Map<String, List<SdOptionCustom>> getModelOptions(int hid) {

    // 获取合同模板对应选项
    List<SdHtModelCustom> listModel = this.getSdHtModelMapperCustom().selectByHid(hid);

    SdOptionCustom optionCustom = new SdOptionCustom();
    optionCustom.setHid(hid);
    // 获取模板对应合同选项明细
    List<SdOptionCustom> selectOptions = this.getSdOptionMapperCustom().selectOptions(optionCustom);

    Map<String, List<SdOptionCustom>> optionsMap = new HashMap<>();
    // 根据选项id跟别获取选项明细
    for (SdHtModelCustom htModel : listModel) {

      int fid = htModel.getFid();

      // 选项明细
      List<SdOptionCustom> list = new ArrayList<>();

      for (SdOptionCustom options : selectOptions) {
        if (fid == options.getFid()) {
          list.add(options);
        }
      }

      optionsMap.put("f" + fid, list);
    }

    return optionsMap;
  }

  /*
   * 2019年8月1日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#getYwqy(int)
   */
  @Override
  public List<SdYwqyCustom> getYwqy(int uid) {

    return this.getSdYwqyMapperCustom().selectQy(uid);
  }

  /*
   * 2019年8月5日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#createContract(com.zhl.oa.model.SdContractListCustom)
   */
  @Override
  public Map<String, String> createContract(SdContractListCustom contractListCustom) {
    LogUtil.debug("合同明细：" + JSON.toJSONString(contractListCustom));
    Map<String, String> result = new HashMap<>();

    try {
      /**
       * 新增合同主表（sd_contract)
       */
      // 新增sd_contract
      SdContract contract = new SdContract();
      // 新旧车
      contract.setTrans(contractListCustom.getTrans());
      // 是否样车
      contract.setSalesStatus(contractListCustom.getSalesStatus());
      // 销售类型
      contract.setSalesType(contractListCustom.getSalesType());
      // 生产进度：0
      contract.setDegree(CodeUtil.ZERO);
      // 入库状态：未入库
      contract.setKuin(CodeUtil.ZERO);
      // 合同状态：待审批
      contract.setStatus(CodeUtil.ZERO);
      // 调车状态：未调车
      contract.setTcStatus(CodeUtil.ZERO);
      // 结算状态
      contract.setJs(CodeUtil.ONE);  // TODO: 261203 add

      // 删除状态：正常
      contract.setDel(CodeUtil.UN_DEL);
      // 创建人
      contract.setCreateUid(contractListCustom.getCreateUid());
      // 创建日期
      contract.setCreateDate(new Date());

      // 20260502新增批量单标识 head
      // 主订货单合同标识 1:主合同 2：子合同
      contract.setBatchFlag(CodeUtil.ONE);
      // 订单中合同数量
      contract.setBatchCount(contractListCustom.getCount());
      // 20260502新增批量单标识 end

      // 区域id和区域编号拆开
      String[] aids = contractListCustom.getAid().split("-");
      // 销售区域
      contract.setArea(Integer.valueOf(aids[0]));
      // 标识为需要生产登记
      contract.setDeji(CodeUtil.ONE);

      // 结算方式（是否开票） 
      contract.setJsType(contractListCustom.getJsType());
      // 结算完结 1:完成 2：未完成
      contract.setWj(CodeUtil.TWO);
      // 出库状态
      contract.setKuout(CodeUtil.ZERO);


      // 新增合同主表（sd_contract）
      this.getSdContractMapper().insertSelective(contract);
      /** 新增主表 完成 **/

      /** 新增合同明细 **/
      // 如果主表id为null，则抛出异常
      if (contract.getId() == null) {
        throw new RuntimeException("获取sd_contract.id失败！！！");
      }

      // 合同主表id
      contractListCustom.setContractId(contract.getId());

      // 销售区域
      contractListCustom.setArea(Integer.valueOf(aids[0]));

      // 获取序列号
      contractListCustom.setSerNum(this.generateNewSerNo(aids[1]));

      // 正式版本号为0
      contractListCustom.setVersion(CodeUtil.ZERO);
      // 临时版本号为1
      contractListCustom.setTempVer(CodeUtil.ONE);

      // 审批状态 0:待审批
      contractListCustom.setStatus(CodeUtil.ZERO);

      // 审批信息
      contractListCustom.setSpLid(CodeUtil.ONE);
      contractListCustom.setSpUid(CodeUtil.ZERO);

      // 如果新车就用新公告
      if (contractListCustom.getTrans() != null) { // 20210624 add
        if (contractListCustom.getTrans() == CodeUtil.ZERO) {
          // 新车公告 房间隔墙
          contractListCustom.setXsh(CodeUtil.ZERO);
          // 清空黄油嘴离地高度、前悬、轴距、行车证外形尺寸
          contractListCustom.setHyz(null);
          contractListCustom.setQx(null);
          contractListCustom.setZj(null);
          contractListCustom.setXcz(null);

          // 板簧选项null
          contractListCustom.setBhxz(null);
        }
        // 如果置换车，就根据实际选择的用新公告还是原车手续
        else if (contractListCustom.getTrans() == CodeUtil.ONE) {
          // 置换车 用新公告
          if (contractListCustom.getXsh() == 0) {
            // 前悬、轴距、行车证外形尺寸清空
            contractListCustom.setQx(null);
            contractListCustom.setZj(null);
            contractListCustom.setXcz(null);
          }

          // 新上户
          contractListCustom.setXsh(contractListCustom.getXsh());
        }
      }

      // 修改人
      contractListCustom.setUpdateUid(contractListCustom.getCreateUid());
      // 修改日期
      contractListCustom.setUpdateDate(new Date());

      // 现在原加配价和原成交价(20200329 add)
      contractListCustom.setYjpj(contractListCustom.getJpj());
      contractListCustom.setYcjj(contractListCustom.getCjj());

      // 若业务员选择的客户类型跟当前不同，则更新客户类型
      if (contractListCustom.getCustomerType() != null) {
        LogUtil.debug("客户类型为：" + contractListCustom.getCustomerType());
        Tel tel = this.telMapper.selectByPrimaryKey(contractListCustom.getCompany());
        if (!tel.getSort2().equals(Integer.valueOf(contractListCustom.getCustomerType()))) {
          LogUtil.debug("不等于啊 ！");
          Tel newTel = new Tel();
          newTel.setOrd(tel.getOrd());
          newTel.setSort2(Integer.valueOf(contractListCustom.getCustomerType()));
          newTel.setModifystamp(DateUtil.formatDateTimeM());
          this.updateTel(newTel);
        }
      }

      // 明细数量按照1计算 20261027
      contractListCustom.setCount(CodeUtil.ONE);

      // 新增合同明细表
      this.getSdContractListMapper().insertSelective(contractListCustom);
      // 新增合同明细 完成

      // 新增选配备注
      List<Integer> cpriceList = contractListCustom.getCpriceList();
      List<String> bzList = contractListCustom.getBzList();
      if (bzList.size() > 0) {
        int index = 1;
        for (int i = 0; i < bzList.size(); i++) {
          // 备注信息长度大于2才新增
          if (bzList.get(i).length() > 0) {
            SdXpbz xpbz = new SdXpbz();
            xpbz.setContListId(contractListCustom.getId());
            // 其它选装项
            xpbz.setVersion(CodeUtil.ONE);
            xpbz.setRemark(index + "、" + bzList.get(i));
            xpbz.setCreateUid(contractListCustom.getCreateUid());
            xpbz.setCreateDate(new Date());
            index++;

            // 加配价不为空时加
            if (cpriceList.size() > i) {
              xpbz.setCprice(cpriceList.get(i));
            }
            this.getSdXpbzMapper().insertSelective(xpbz);
          }
        }
      }

      // 销售状态为：已定0，添加定金
      if (contractListCustom.getSalesStatus() == CodeUtil.ZERO) {
        // 新增定金选项
        SdYssyCustom yssyCustom = new SdYssyCustom();
        yssyCustom.setYxdj(contractListCustom.getYxdj());
        yssyCustom.setDj(contractListCustom.getDj());
        yssyCustom.setContractId(contractListCustom.getContractId());
        yssyCustom.setCreateDate(contractListCustom.getCreateDate());
        yssyCustom.setType(CodeUtil.ONE); // 1:原车定金
        yssyCustom.setStatus(CodeUtil.ONE); // 1:财务待审
        yssyCustom.setStop(CodeUtil.ONE); // 1:正常
        yssyCustom.setYsStatus(CodeUtil.ONE); // 1:未结算 20220114 add
        yssyCustom.setCreateUid(contractListCustom.getCreateUid());
        BaseResult br = this.createDj(yssyCustom);
        if (!br.getStatus()) {
          throw new Exception(br.getMsg());
        }
      }
    } catch (Exception e) {
      LogUtil.debug("错误信息：" + e.getMessage());
      OaUtil.rollBack(e);
    }

    result.put("conListId", contractListCustom.getId() + "");
    result.put("contractId", contractListCustom.getContractId() + "");
    return result;
  }

  /**
   * 添加定金
   *
   * @param yssyCustom
   * @return
   */
  private BaseResult createDj(SdYssyCustom yssyCustom) throws Exception {

    BaseResult br = new BaseResult();
    // 已选定金“aa-bb,cc-dd”
    String yxdj = yssyCustom.getYxdj();
    if (StringUtils.isNotEmpty(yxdj)) {
      String[] yxdjArray = yxdj.split(",");
      List<Map<String, Object>> djList = new ArrayList<>();

      // 用于合计
      BigDecimal chooseDj = new BigDecimal(0);
      for (String djobject : yxdjArray) {
        if (djobject.contains("-")) {

          String[] ysArray = djobject.split("-");
          Integer ysId = Integer.valueOf(ysArray[0]);
          BigDecimal ysMoney = new BigDecimal(ysArray[1]);
          chooseDj = chooseDj.add(ysMoney);

          Map<String, Object> dj = new HashMap<>();
          dj.put("ysId", ysId);
          dj.put("ysMoney", ysMoney);
          djList.add(dj);
        } else {
          throw new Exception(PropUtil.getMsg("M021"));
        }
      }

      // 判断合计所选定金跟总定金相同，做新增定金添加动作
      if (chooseDj.compareTo(yssyCustom.getDj()) == 0) {

        SdYssy sdYssy = new SdYssy();
        // 合同id
        sdYssy.setContractId(yssyCustom.getContractId());
        // 金额
        sdYssy.setMoney(yssyCustom.getDj());
        // 类型：1、原车定金 2、调车定金 3、合同尾款 4、合同扣款
        sdYssy.setType(yssyCustom.getType());
        // 状态：-1：销售待审 1、财务待审 2、使用 3、结算 4、退回
        sdYssy.setStatus(yssyCustom.getStatus());
        // 是否挂起：1、正常 2、挂起
        sdYssy.setStop(yssyCustom.getStop());
        sdYssy.setYsStatus(CodeUtil.ONE); // 未结算
        sdYssy.setCreateUid(yssyCustom.getCreateUid());
        sdYssy.setCreateDate(yssyCustom.getCreateDate());
        sdYssy.setDel(CodeUtil.ONE); // 230311 add 默认为null无法查询
        // 增加使用人类型261128 1:销售 2：财务
        sdYssy.setUseType(CodeUtil.ONE);

        // 新增预收使用
        this.getSdYssyMapper().insertSelective(sdYssy);

        // 用于判断是否显示记账，如果多个明细中有一个是1，则显示需要记账
        int ysIsuse = 2;
        for (Map<String, Object> djObj : djList) {

          // 查询预收原数据，如果使用数小于等于
          Integer ysId = (int) (djObj.get("ysId"));
          BigDecimal ysMoney = (BigDecimal) djObj.get("ysMoney");
          if (ysMoney.compareTo(new BigDecimal(0)) == 0) {
            continue; // TODO:124
          }
          SdYs sdYs = this.getSdYsMapper().selectByPrimaryKey(ysId);
          if (sdYs != null && (ysMoney.compareTo(sdYs.getKymoney()) < 1)) {
            // 减掉已经使用的定金
            sdYs.setKymoney(sdYs.getKymoney().subtract(ysMoney));
            this.getSdYsMapper().updateByPrimaryKeySelective(sdYs);

            // 新增使用列表明细
            SdYssyList yssyList = new SdYssyList();
            yssyList.setYsId(sdYs.getId());
            yssyList.setYssyId(sdYssy.getId());
            yssyList.setMoney(ysMoney);
            yssyList.setIsuse(sdYs.getIsuse()); // 1：未记账 2：已记账
            yssyList.setCreateUid(yssyCustom.getCreateUid());
            yssyList.setCreateDate(new Date());
            yssyList.setContractId(sdYssy.getContractId()); // 20220114 add
            // 增加使用人类型261128 1:销售 2：财务
            yssyList.setUseType(CodeUtil.ONE);
            this.getSdYssyListMapper().insertSelective(yssyList);

            if (sdYs.getIsuse() == 1) {
              ysIsuse = 1;
            }
          } else {
            throw new Exception(PropUtil.getMsg("M021"));
          }
        }

        // 如果明细中有一个显示为未记账，则使用显示未记账
        sdYssy.setIsuse(ysIsuse);
        // 修改预收使用的记账状态
        this.getSdYssyMapper().updateByPrimaryKey(sdYssy);
      } else {
        throw new Exception(PropUtil.getMsg("M021"));
      }
    } else {
      throw new Exception(PropUtil.getMsg("M021"));
    }

    return br;
  }

  /**
   * <pre>
   * 2019年8月7日 zhangl
   * 	生成新的流水号（区域id+yyMM+三位流水）
   * </pre>
   *
   * @param areaNo
   * @return
   */
  private String generateNewSerNo(String areaNo) {

    String shortYear = DateUtil.formatShortYearMonth(new Date());
    String aid = areaNo + shortYear;

    String currentSerNo = this.getSdContractListMapperCustom().selectMaxSerNo(aid);
    String newSerNo = "";
    if (StringUtils.isEmpty(currentSerNo)) {
      newSerNo = aid + CodeUtil.ZERO_ZERO_ONE;
    } else {
      newSerNo = (Long.valueOf(currentSerNo) + 1) + "";
    }

    return newSerNo;
  }

  /**
   * @Description 根据合同号查询数据生成派工单
   * @Param conListId
   * @Return
   * @Date 2020-11-29 14:59
   * @Author
   */
  @Override
  public Map<String, Object> getDispatch(Integer conListId) {
    Map<String, Object> contractData = this.getSdContractListMapperCustom().selectForDispatch(conListId);

    // 查询选配备注信息
    if (contractData != null) {
      Map map = new HashMap();
      map.put("id", conListId);
      map.put("version", contractData.get("version"));
      contractData.put("xpbzList", this.getSdContractListMapperCustom().selectXpBzByParam(map));
    }

    return contractData;
  }

  /*
   * 2019年8月10日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#getContractDetail(int)
   */
  @Override
  public SdContractListCustom getContractDetail(int id) {

    return this.getSdContractListMapperCustom().selectContractById(id);
  }

  @Override
  public SdContractListCustom getContractSurrenderById(int id, int uid) {
    LogUtil.debug("参数Id：" + id);
    LogUtil.debug("参数uid：" + uid);
    //  TODO:无审批人
    SdContractListCustom sdContractList = this.getSdContractListMapperCustom().selectContractSurrenderById(id);
    LogUtil.debug("sdContractList查询列表:" + JSON.toJSONString(sdContractList));
    LogUtil.debug("审批人是：" + sdContractList.getSpUids());
    LogUtil.debug("是否审批：" + OaUtil.contains(sdContractList.getSpUids(), uid + ""));
    // 是否审批人
    sdContractList.setSp(OaUtil.contains(sdContractList.getSpUids(), uid + ""));

    return sdContractList;
  }

  /*
   * 2019年8月12日 zhangl
   *
   */

  /**
   * 2019年8月12日 zhangl
   *
   * @param user               登录者信息
   * @param status             审批状态
   * @param type               类型： 1：我审批 2：范围内查看
   * @param cstatus            合同主表状态
   * @param contractListCustom
   * @return
   */
  @Override
  public List<SdContractListCustom> getHtList(Gate user,
                                              Integer status,
                                              Integer type,
                                              Integer cstatus,
                                              Integer version,
                                              SdContractListCustom contractListCustom) {

    Map<String, Object> param = new HashMap<String, Object>();
    param.put("status", status); // 明细审批状态
    param.put("cstatus", cstatus); // 合同审批标识
    param.put("version", version); // 合同版本号

    LogUtil.debug("车架号：" + contractListCustom.getVin());
    param.put("vin", contractListCustom.getVin());

    LogUtil.debug("合同标识状态：" + contractListCustom.getCstatus());
    param.put("uid", user.getOrd()); // 登录者信息
    // 标识待我审批和查看
    param.put("type", type);

    // 按照条件查询
    param.put("serNum", contractListCustom.getSerNum());
    param.put("contractNo", contractListCustom.getContractNo());
    param.put("companyName", contractListCustom.getCompanyName());
    param.put("htrqBegin", contractListCustom.getHtrqBegin());
    param.put("htrqEnd", contractListCustom.getHtrqEnd());
    param.put("bgrqBegin", contractListCustom.getBgrqBegin());
    param.put("bgrqEnd", contractListCustom.getBgrqEnd());
    param.put("scjd", contractListCustom.getScjd());
    param.put("version", contractListCustom.getVersion());

//		if (StringUtils.isNotEmpty(contractListCustom.getScjd())) {
//		}

    LogUtil.debug("生产进度：" + contractListCustom.getScjd());
    LogUtil.debug("生产进度2：" + param.get("scjd"));
    LogUtil.debug("生产进度比对：" + param.get("scjd") == contractListCustom.getScjd());

    List<SdContractListCustom> htShowList = new ArrayList<SdContractListCustom>();

    // 待我审批
    if (type == 1) {
      int isNQ = 0;
      if (status == 0) {
        // 判断登录者是否为销售内勤
        if (OaUtil.contains(PropUtil.getString(CodeUtil.PROP_ROLE, "HT.NQ.SP"), user.getOrd() + "")) {
          isNQ = 1;
        }
      }
      param.put("isNQ", isNQ);

      // 标识待我审批和查看
      param.put("type", type);

      // 根据合同id降序
      param.put("orderBy", "l.ccrq");

      List<SdContractListCustom> htList = this.getSdContractListMapperCustom().selectHtList(param);
      htShowList = new ArrayList<SdContractListCustom>();

      // 合同查看范围 232025add
      String role = PropUtil.getString(CodeUtil.PROP_ROLE, "HT.CK." + user.getOrd());

      for (SdContractListCustom cont : htList) {
        // 审批人==登录人时，显示要审批的合同
        if (cont.getSpUid().equals(user.getOrd())
          || (cont.getSpUid() == 0
          && OaUtil.contains(PropUtil.getString(CodeUtil.PROP_ROLE, "HT.NQ.SP"), user.getOrd() + ""))) {
          // 如果查看范围部位零（全部），则按照权限范围显示
          if (role.equals(CodeUtil.ZERO_STR) || OaUtil.contains(role, cont.getSalesUid() + "")) {
            htShowList.add(cont);
          }
        }
      }
    }

    // 权限范围内查看
    else if (type == 2) {
      // 特殊权限设置(查看权限)
      String role = PropUtil.getString(CodeUtil.PROP_ROLE, "HT.CK." + user.getOrd());

      // 高层和全部查看的权限
      if (user.getSorce() == 0 || "0".equals(role)) { // 20210520 admin 改
        param.put("salesUids", null);
      }
      // 查看单个业务员的权限
      else {
        List<String> salesUids1 = new ArrayList<>();
        if (role != null && role.length() > 1) {
          salesUids1 = OaUtil.parseStringToList(role);
        }

        List<String> salesUids = new ArrayList<>(salesUids1);
        salesUids.add(String.valueOf(user.getOrd()));
        param.put("salesUids", salesUids);
      }

      LogUtil.debug(">>>>销售人员：" + param.get("salesUids"));
      // 若查看变更记录
      if (version == 1) {
        // 则按照审批通过日期降序排列
        param.put("orderBy", "b.tgdate desc");
        // 去除重复合同号
        List<SdContractListCustom> contractLists = this.getSdContractListMapperCustom().selectHtList(param);
        int x = 0;
        for (SdContractListCustom contractList : contractLists
        ) {
          boolean flag = true;
          for (SdContractListCustom newContractList : htShowList
          ) {
            LogUtil.debug(newContractList.getContractNo() + "-" + contractList.getContractNo());
            if (newContractList.getContractNo().equals(contractList.getContractNo())) {
              flag = false;
              break;
            }
          }
          if (flag) {
            htShowList.add(contractList);
            x++;
            LogUtil.debug("记录次数：" + x);
          }
        }

        LogUtil.debug("变更记录：" + JSONObject.toJSONString(htShowList));
      } else {
        // 根据合同出车日期升序
        param.put("orderBy", "l.ccrq");
        htShowList = this.getSdContractListMapperCustom().selectHtList(param);
      }
    }

    return htShowList;
  }

  /*
   * 2019年8月14日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#getContractListIds(int)
   */
  @Override
  public List<SdContractListCustom> getContractListIds(int hid) {

    return this.getSdContractListMapperCustom().selectContractListIdByHid(hid);
  }

  /*
   * 2019年8月19日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#updateContractList(com.zhl.oa.model.SdContractListCustom)
   */
  @Override
  public int updateContractList(SdContractListCustom contractListCustom) {

    LogUtil.debug("contractListCustom.id>>>>>>>>>>>>>>>>>>>>>" + contractListCustom.getId());
    LogUtil.debug("获取页面值：>>>>>>>>>>>>>>>>>>>>>" + JSON.toJSONString(contractListCustom));

    // 修改前的合同明细
    SdContractList contractList = this.getSdContractListMapper().selectByPrimaryKey(contractListCustom.getId());
    LogUtil.debug("contractListCustom.id>>>>>>>>>>>>>>>>>>>>>" + contractListCustom.getId());
    int code = 0;

    try {
      if (null != contractList) {

        // 变更
        if (contractListCustom.getFlag() == 1) {

          LogUtil.debug("审批状态：" + contractList.getStatus()); // TODO : 20211014
          LogUtil.debug("审批状态getSpUid：" + contractList.getSpUid()); // TODO : 20211014

          // 判断如果为生产退回，则主表状态改为审核通过。即按照合同通过后的变更处理
          if (null != contractList.getSpUid()) {
            if (contractList.getStatus() == CodeUtil.MINUS_ONE && contractList.getSpUid() == CodeUtil.MINUS_ONE) {
              // 修改合同
              SdContract contract = this.getSdContractMapper().selectByPrimaryKey(contractList.getContractId());
              LogUtil.debug("主表审批状态：" + contract.getStatus());
              contract.setStatus(CodeUtil.ONE); // 合同状态为通过
              this.getSdContractMapper().updateByPrimaryKey(contract);
            }
          }

          // 判断临时版本大于当前版本（即临时版本审核不过）,删除原变更内容，临时版本不变。
          if (contractList.getVersion() != contractList.getTempVer()) {
            SdXpbz sdXpbz = new SdXpbz();
            sdXpbz.setContListId(contractList.getId());
            sdXpbz.setVersion(contractList.getTempVer());
            // 删除审批不过的选配
            this.getSdContractListMapperCustom().deleteXpbz(sdXpbz);
            // 新增
            this.createXpbz(contractListCustom, contractList.getId(), contractList.getTempVer());
          } // 20231021 add
          else {
            // 临时版本号+1
            int newTempVer = contractList.getTempVer() + 1;
            // 新增选配备注
            this.createXpbz(contractListCustom, contractList.getId(), newTempVer);
            // 变更临时版本号
            contractList.setTempVer(newTempVer);
            // 变更记录表   TODO:批量单派工完毕后，变更审批需复制
            SdContractBg contractBg = new SdContractBg();
            contractBg.setContractId(contractList.getContractId());
            contractBg.setContListId(contractList.getId());
            contractBg.setVersion(newTempVer);
            contractBg.setType(CodeUtil.ONE); // 暂时设定为1：生产变更
            contractBg.setFqr(contractListCustom.getCreateUser());
            contractBg.setSqdate(new Date());
            // 新增变更记录表
            this.getSdContractBgMapper().insertSelective(contractBg);
          }

          // 修改合同明细变更
          this.updateConListBg(contractList, contractListCustom);
        }
        // 修改
        else if (contractListCustom.getFlag() == 2) {

          // 第一版审核不通过，修改时可以修改各种配置项
          if (contractList.getTempVer() == 1) {

            // 序列号 add 20211210
            contractListCustom.setSerNum(contractList.getSerNum());

            // 合同日期
            contractListCustom.setHtrq(DateUtil.parseDate(contractListCustom.getHtrqStr()));
            // 出车日期
            contractListCustom.setCcrq(DateUtil.parseDate(contractListCustom.getCcrqStr()));
            // 修改审批状态为:正在审批中
            contractListCustom.setStatus(CodeUtil.ZERO);
            // 设置审批为销售内勤
            contractListCustom.setSpLid(PropUtil.getInteger(CodeUtil.PROP_ROLE, "SP.TYPE.HT"));
            contractListCustom.setSpUid(CodeUtil.ZERO);

            LogUtil.debug("新旧：" + contractListCustom.getTrans());
            LogUtil.debug("销售方式：" + contractListCustom.getSalesType());
            LogUtil.debug("是否样车：" + contractListCustom.getSalesStatus());
            LogUtil.debug("新上户：" + contractListCustom.getXsh());
            LogUtil.debug("黄油嘴：" + contractListCustom.getHyz());

            // 如果改为新车，则不需要填写旧车必备的黄油嘴离地高、前悬、轴距、行车证外形尺寸
            if (contractListCustom.getTrans() != null && contractListCustom.getTrans() == CodeUtil.ZERO) {
              contractListCustom.setHyz(null);
              contractListCustom.setQx(null);
              contractListCustom.setZj(null);
              contractListCustom.setXcz(null);
              contractListCustom.setXsh(CodeUtil.ZERO);

              // 板簧选项为 null
              contractListCustom.setBhxz(null);
            }

            // 如果改为旧车并且是用新手续，前悬、轴距、行车证外形尺寸为null
            else if (contractListCustom.getXsh() != null && contractListCustom.getXsh() == CodeUtil.ZERO) {
              contractListCustom.setQx(null);
              contractListCustom.setZj(null);
              contractListCustom.setXcz(null);
            }

            // 修改日期
            contractListCustom.setUpdateDate(new Date());

            // 恢复原成交价和原加配价(20200329 add)
            contractListCustom.setYcjj(contractListCustom.getCjj());
            contractListCustom.setYjpj(contractListCustom.getJpj());
            // 变更时约定汇率为提交时的汇率(240121 add)
//            contractListCustom.setRate(contractListCustom.getRate());

            // 修改合同明细
            this.getSdContractListMapper().updateByPrimaryKeySelective(contractListCustom); // TODO:空值怎么处理

            // 修改合同
            SdContract contract = this.getSdContractMapper().selectByPrimaryKey(contractList.getContractId());
            contract.setTrans(contractListCustom.getTrans()); // 新旧
            contract.setSalesStatus(contractListCustom.getSalesStatus()); // 是否样车
            contract.setSalesType(contractListCustom.getSalesType()); // 销售方式
            this.getSdContractMapper().updateByPrimaryKeySelective(contract);
          }
          // 审核通过之后的变更修改
          else {
            // 修改合同明细变更
            this.updateConListBg(contractList, contractListCustom);
          }

          SdXpbz sdXpbz = new SdXpbz();
          sdXpbz.setContListId(contractList.getId());
          sdXpbz.setVersion(contractList.getTempVer());

          // 删除审批不过的选配
          this.getSdContractListMapperCustom().deleteXpbz(sdXpbz);

          // 新增
          this.createXpbz(contractListCustom, contractList.getId(), contractList.getTempVer());
        }
        code = contractList.getId();
      } else {
        // 该数据不存在！
        code = -1;
      }
    } catch (Exception e) {
      OaUtil.rollBack(e);
    }
    return code;
  }

  /**
   * <pre>
   * 2019年9月21日 zhangl
   * 	修改合同明细变更
   * </pre>
   *
   * @param contractList
   * @param contractListCustom
   */
  private void updateConListBg(SdContractList contractList, SdContractListCustom contractListCustom) {

    // 合同状态为待审批
    contractList.setStatus(CodeUtil.ZERO);

    // 设置审批为销售内勤
    contractList.setSpLid(PropUtil.getInteger(CodeUtil.PROP_ROLE, "SP.TYPE.HT"));
    contractList.setSpUid(CodeUtil.ZERO);

    // 加配价
    contractList.setJpj(contractListCustom.getJpj());
    // 优惠价
    contractList.setYhj(contractListCustom.getYhj());
    // 运费
    contractList.setYf(contractListCustom.getYf());
    // 成交价
    contractList.setCjj(contractListCustom.getCjj());
    // 修改人
    contractList.setUpdateUid(contractListCustom.getUpdateUid());
    // 修改日期
    contractList.setUpdateDate(new Date());
    // 修改变更暂存 231005add
    contractList.setBgzc(contractListCustom.getBgzc());

    this.getSdContractListMapper().updateByPrimaryKeySelective(contractList);
  }

  /**
   * 修改合同变更主表审批人
   *
   * @param contractList   合同明细信息
   * @param spDetailCustom 合同审批明细
   */
  private void upateSdContractBg(SdContractList contractList, SdSpDetailCustom spDetailCustom) {

    SdContractBg contractBg = new SdContractBg();
    contractBg.setContListId(contractList.getId());
    contractBg.setVersion(contractList.getTempVer());

    SdContractBg currContractBg = this.getSdContractBgMapperCustom().selectByConLIdAndVer(contractBg);

    // 1、审批通过：修改审批人
    if (spDetailCustom.getSpjg() == CodeUtil.ONE) {

      switch (contractList.getSpLid()) {
        case 1:  // 销售内勤
          currContractBg.setXsnq(spDetailCustom.getSpUser());
          break;

        case 2: // 销售总监
          currContractBg.setXszj(spDetailCustom.getSpUser());
          break;

        case 3: // 总经理
          currContractBg.setZjl(spDetailCustom.getSpUser());
          break;

        case 4: // 公告
          currContractBg.setGgry(spDetailCustom.getSpUser());
          break;

        case 5: // 生产
          currContractBg.setScry(spDetailCustom.getSpUser());
          break;
      }

      // 如果下级审批人为空，则审批结束
      if (StringUtils.isEmpty(spDetailCustom.getXjsp())) {
        currContractBg.setTgdate(new Date());
      }
    }
    // 清空审批人
    else if (spDetailCustom.getSpjg() == CodeUtil.TWO) {

      // 清空审批人
      currContractBg.setXsnq(null);
      currContractBg.setXszj(null);
      currContractBg.setZjl(null);
      currContractBg.setGgry(null);
      currContractBg.setScry(null);
    }
    this.getSdContractBgMapper().updateByPrimaryKey(currContractBg);
  }

  /**
   * <pre>
   * 2019年9月11日 zhangl
   * 	新增选配变更
   * </pre>
   *
   * @param contractListCustom
   * @return
   */
  private void createXpbz(SdContractListCustom contractListCustom, int listId, int version) {

    List<String> bzList = contractListCustom.getBzList();
    List<Integer> cpriceList = contractListCustom.getCpriceList();

    LogUtil.debug("bzList 》》》 " + bzList.size());
    LogUtil.debug("cpriceList 》》》 " + cpriceList.size());

    // 序号
    int serNum = 1;
    // 新增变更选配
    for (int i = 0; i < bzList.size(); i++) {

      // 当备注信息长度超过2时才记录
      if (bzList.get(i).length() > 0) {

        LogUtil.debug("I >>>>" + i);

        SdXpbz xpbz = new SdXpbz();
        xpbz.setContListId(listId);
        xpbz.setVersion(version);
        // 20231012 update
//        xpbz.setRemark(bzList.get(i));
        xpbz.setRemark(serNum + "、" + bzList.get(i));
        serNum++;

        if (i <= (cpriceList.size() - 1)) {
          xpbz.setCprice(cpriceList.get(i));
        }

        xpbz.setCreateDate(new Date());
        xpbz.setCreateUid(contractListCustom.getUpdateUid());

        // 新增选配备注信息
        this.getSdXpbzMapper().insertSelective(xpbz);

      }
    }
  }

  /**
   * <pre>
   * 2019年8月23日 zhangl
   * 	获取合同明细变更项
   * </pre>
   *
   * @param newContractList
   * @param contractList
   * @return
   */
  private String getDiff(SdContractList newContractList, SdContractList contractList) {

    String diff = "";

    // 合同明细项
    String[] newContractListA = newContractList.toString().split(",");
    String[] contractListA = contractList.toString().split(",");

    for (int i = 0; i < newContractListA.length; i++) {
      String newOptions = newContractListA[i];
      String options = contractListA[i];

      // 变更项
      if (!newOptions.equals(options)) {
        // diff += newOptions + ",";

        LogUtil.debug("这仨货：" + newOptions);
        // 格式 ：0:挂车样式:34
        String[] sanduan = newOptions.split(":");
        String head = sanduan[0];
        String body = sanduan[1];

        String foot = "";

        if (sanduan.length == 3) {
          foot = sanduan[2];
        }

        // 文本直接用
        if (head.contentEquals("0")) {

          LogUtil.debug("000000000000开头" + foot);
          diff += body + ":" + foot + "\n";
        }
        // 下拉选项
        else if (head.contentEquals("1") && (null != foot)) {
          // this.getSdContractListMapperCustom().select
          LogUtil.debug("1111111111开头" + foot);
          SdOption option = this.getSdOptionMapper().selectByPrimaryKey(Integer.valueOf(foot));
          diff += body + ":" + option.getPname() + "\n";
        }
        // 两项选择
        else if (head.contentEquals("2") && (null != body) && (null != foot)) {
          LogUtil.debug("2222222222开头" + foot);
          diff += PropUtil.getString(body + foot) + "\n";
        }
      }
    }

    LogUtil.debug("变更明细：" + diff);

    return diff;
  }

  /*
   * 2019年8月26日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#getConBg(int, int, int, int, int)
   */
  public Map<String, Object> getConBg(int version, int status, int id, int uid, int flag) {

    Map<String, Object> conBg = new HashMap<String, Object>();

    // 其它选装
    String qtxz = "";
    // 其它选装差价
    int qtxzcj = 0;

    // 变更记录
    String bgjl = "";
    // 变更记录差价
    int bgjlcj = 0;

    // 变更选装
    String bgxz = "";
    List<SdContractListCustom> bgxzList = new ArrayList<SdContractListCustom>();

    // 变更选装差价
    int bgxzcj = 0;

    List<SdContractListCustom> selectHtBg = this.getSdContractListMapperCustom().selectHtBg(id);

    // 变更记录明细（用于打印）
    List<Map<String, Object>> bgmxForP = new ArrayList<>();
    // 变更记录明细（用于打印）
    String bgjlmx = "";
    // 变更明细差价（用于打印）
    int bgmxcj = 0;

    for (int i = 0; i < selectHtBg.size(); i++) {

      SdContractListCustom conList = selectHtBg.get(i);

      LogUtil.debug("备注+差价：" + conList.getRemark() + "-" + conList.getCprice());

      int ver = conList.getVersion();

      // 其他选装
      if (ver == 1) {
        // 当前正式版本为0，即新合同未审批通过；并且为修改状态时
        if (version == 0 && flag == 2) {
          bgxzList.add(conList);
        }
        // 合同正常查看或者生效后的修改或变更，版本1的备注内容只显示文本
        else {
          qtxz += this.getBz(conList, uid);
          qtxzcj += conList.getCprice();
        }
      }

      // 变更选装(未通过的)
      else if ((version + 1) == ver) {

        bgxz += this.getBz(conList, uid);
        bgxzcj += conList.getCprice();

        // 判断是否是该版本的最后一条备注明细
        if ((i + 1) == selectHtBg.size()) {
          bgxz += "《第" + ver + "版变更》\n";
        }
      }


      // 变更记录（审批通过的）
      else {

        bgjl += this.getBz(conList, uid);
        bgjlmx += this.getBz(conList, uid) + "<br>";

        bgjlcj += conList.getCprice();
        bgmxcj += conList.getCprice();


        // 该版本结束
        if (((i + 1) < selectHtBg.size() && ver != selectHtBg.get(i + 1).getVersion()) || ((i + 1) == selectHtBg.size())) {

          LogUtil.debug("****合同明细id" + conList.getListId());
          LogUtil.debug("****合同版本" + conList.getVersion());
          LogUtil.debug("****变更记录明细：" + bgjlmx);

          // 查询变更记录主表
          SdContractBg contractBg = new SdContractBg();
          contractBg.setContListId(conList.getListId());
          contractBg.setVersion(conList.getVersion());
          SdContractBg sdContractBg = this.getSdContractBgMapperCustom().selectByConLIdAndVer(contractBg);

          Map<String, Object> map = new HashMap<>();
          map.put("bgjlmx", bgjlmx);
          map.put("bgmxcj", bgmxcj);
          map.put("contractBg", sdContractBg);
          bgmxForP.add(map);
          bgjlmx = "";
          bgmxcj = 0;

          bgjl += "《第" + ver + "版";
//
//          if (sdContractBg.getSqdate() != null) {
//            bgjl += "申请日期："+DateUtil.formatDate(sdContractBg.getSqdate())+"\n";
//          }

          if (sdContractBg != null && sdContractBg.getTgdate() != null) {
            bgjl += "(" + sdContractBg.getFqr() + DateUtil.formatDateUnPattern(sdContractBg.getTgdate()) + ")》\n";
          } else {
            bgjl += "》\n";
          }

//        } else if ((i + 1) == selectHtBg.size()) {
//          bgjl += "《第" + ver + "版变更》\n";
        }
      }
    }

    // 是否可以看价格标示
    boolean kjg = false;

    // 判断是否有权限查看价格
    if (OaUtil.containsRole("HT.XSJG", uid)) {
      kjg = true;

      if (qtxzcj > 0) {
        qtxz += "加配金额总计：" + MoneyToChineseUtils.formatCurrency(new BigDecimal(qtxzcj)) + "元";
      }
      if (bgxzcj > 0) {
        bgxz += "加配金额总计：" + MoneyToChineseUtils.formatCurrency(new BigDecimal(bgxzcj)) + "元";
      }
      if (bgjlcj > 0) {
        bgjl += "加配金额总计：" + MoneyToChineseUtils.formatCurrency(new BigDecimal(bgjlcj)) + "元";
      }
    }
    // 其他选装
    conBg.put("qtxz", qtxz);
    // 变更选装
    conBg.put("bgxz", bgxz);
    // 变更记录
    conBg.put("bgjl", bgjl);
    // 变更选装列表
    conBg.put("bgxzList", bgxzList);
    // 变更明细带价格
    conBg.put("bgmxForP", bgmxForP);
    // 是否看价格
    conBg.put("kjg", kjg);

    if (version > 0 && flag == 2) {
      // 历史总额
      conBg.put("lsze", qtxzcj + bgjlcj);

      LogUtil.debug("变更选装差价:" + bgxzcj);
      LogUtil.debug("加配价总额:" + conBg.get("jpjze"));
      LogUtil.debug("历史总额:" + conBg.get("lsze"));
    }
    return conBg;
  }

  /**
   * <pre>
   * 2019年9月3日 zhangl
   * 	根据权限是否显示金额
   * </pre>
   *
   * @param bgbz
   * @param uid
   * @return
   */
  private String getBz(SdContractListCustom bgbz, int uid) {

    String bz = "";
    bz += bgbz.getRemark();
    if (PropUtil.getString(CodeUtil.PROP_ROLE, "HT.XSJG").contains(String.valueOf(uid)) && bgbz.getCprice() != 0) {
      bz += "(" + bgbz.getCprice() + "元)";
    }

    bz += "\n";

    return bz;
  }

  /**
   * <pre>
   * 2019年8月7日 zhangl
   * 	生产最新合同号<br>
   * 1、普通格式：20190812001
   * 2、单车格式：D201908001
   * </pre>
   *
   * @param isDC 挂车类型
   * @return
   */
  private String generateNewContNo(boolean isDC) {

    // 挂车样式是否为单车，查询最新合同号
    String contHead = (isDC ? "D" : "") + DateUtil.formatDateUnPattern();
    String curContractNo = this.getSdContractListMapperCustom().selectMaxNo(contHead);
    LogUtil.debug("curContractNo >>>>>" + curContractNo);

    String newContractNo = "";
    // 系统中不存在对应编号时
    if (null == curContractNo) {
      newContractNo = contHead + CodeUtil.ZERO_ZERO_ONE;
    } else {

      // 单车合同号
      if (curContractNo.contains("D")) {
        newContractNo = curContractNo.substring(0, 3) + (Integer.valueOf(curContractNo.substring(3)) + 1);
      } else {
        // 正常车合同号
        newContractNo = curContractNo.substring(0, 2) + (Integer.valueOf(curContractNo.substring(2)) + 1);
      }
    }
    return newContractNo;
  }

  /*
   * 2019年9月18日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#getSpUsers(com.zhl.oa.model.SdContractListCustom)
   */
  @Override
  public List<Map<String, Object>> getSpUsers(SdContractListCustom contractDetail) {

    List<Map<String, Object>> spUsers = new ArrayList<>();
    LogUtil.debug("审批权限下的新旧：" + contractDetail.getTrans());
    // 外贸区审批
    if (contractDetail.getArea() == 1280) {
      // 当前为平邑恒大的合同，需要公告审批
      if (contractDetail.getCompany() == 35025) {
        // 合同号未生成前
        if (contractDetail.getVersion() == 0) {
          // 根据当前审批节点判断下级审批人
          switch (contractDetail.getSpOrd()) {
            case 1: // 当前销售内勤审批：下级审批人公告
              spUsers = this.getSpUsers("4");
              break;
          }
        }
        // 生成合同号后
        else {
          // 根据当前审批节点判断下级审批人
          switch (contractDetail.getSpOrd()) {
            case 1: // 当前销售内勤审批：下级审批人公告
              spUsers = this.getSpUsers("4");
              break;
            case 4: // 当前销售内勤审批：下级审批人生产
              spUsers = this.getSpUsers("5");
              break;
          }
        }
      }
      else {
        // 合同号未生成前
        if (contractDetail.getVersion() > 0) {
          // 根据当前审批节点判断下级审批人
          switch (contractDetail.getSpOrd()) {
            case 1: // 当前销售内勤审批：下级审批人生产
              spUsers = this.getSpUsers("5");
              break;
          }
        }
      }
    } else {
      // 当新车时，需要公告审批；反之，不需要
      if (contractDetail.getTrans() == CodeUtil.ZERO) {
        // 还没生成合同号，即合同还没有审批通过时 contractDetail.getContractNo() == null
        // 正式版本号为0，即合同还没有审批通过时
        if (contractDetail.getVersion() == 0) {

          // 根据当前审批节点判断下级审批人
          switch (contractDetail.getSpOrd()) {
            case 1: // 当前销售内勤审批：超权限到战区经理；不超到公告
              spUsers = this.getSpUsers("2");
              break;

            case 2: // 当前战区经理审批：超权限到销售副总监；不超到公告
              spUsers = this.getSpUsers("3,4");
              break;

            case 3: // 当前销售副总监审批：下级到公告
              spUsers = this.getSpUsers("4");
              break;
          }
        }
        // 正式版本号生成后，变更或修改的审批
        else {

          // 根据当前审批节点判断下级审批人
          switch (contractDetail.getSpOrd()) {
            case 1: // 当前销售内勤审批：超权限到战区经理；不超权限到公告
              spUsers = this.getSpUsers("2,4");
              break;

            case 2: // 当前战区经理审批：超权限到销售副总监；不超权限到公告
              spUsers = this.getSpUsers("3,4");
              break;

            case 3: // 当前销售副总监审批：下级到公告
              spUsers = this.getSpUsers("4");
              break;

            case 4: // 当前公告：下级到生产
              spUsers = this.getSpUsers("5");
              break;
          }
        }
      }
      // 旧车审批
      else {
        if (contractDetail.getVersion() == 0) {

          // 根据当前审批节点判断下级审批人
          switch (contractDetail.getSpOrd()) {
            case 1: // 当前销售内勤审批：超权限到战区经理；不超到公告
              spUsers = this.getSpUsers("2");
              break;

            case 2: // 当前战区经理审批：超权限到销售副总监；不超到公告
              spUsers = this.getSpUsers("3");
              break;
          }
        }
        // 正式版本号生成后，变更或修改的审批
        else {

          // 根据当前审批节点判断下级审批人
          switch (contractDetail.getSpOrd()) {
            case 1: // 当前销售内勤审批：超权限到战区经理；不超权限到公告
              spUsers = this.getSpUsers("2");
              break;

            case 2: // 当前战区经理审批：超权限到销售副总监；不超权限到公告
              spUsers = this.getSpUsers("3,5");
              break;

//          case 3: // 当前销售副总监审批：下级到公告
//            spUsers = this.getSpUsers("4");
//            break;

            case 3: // 当前公告：下级到生产
              spUsers = this.getSpUsers("5");
              break;
          }
        }
      }
    }
    return spUsers;
  }

  /**
   * <pre>
   * 2019年9月19日 zhangl
   * 	查询审批人员信息
   * </pre>
   *
   * @param ords
   * @return
   */
  private List<Map<String, Object>> getSpUsers(String ords) {

    Map<String, String> param = new HashMap<String, String>();
    param.put("spId", PropUtil.getString(CodeUtil.PROP_ROLE, "SP.TYPE.HT"));
    param.put("roles", ords);
    // 获取审批人员id串
    List<SdSpListCustom> list = this.getSdSpListMapperCustom().selectSpUsers(param);
    List<Map<String, Object>> spUsers = new ArrayList<>();

    // 根据不同审批阶段查询审批人信息
    for (SdSpListCustom sdSpListCustom : list) {
      List<Gate> users = this.getGateMapperCustom().selectByIds(sdSpListCustom.getRoles());
      for (Gate user : users) {
        Map<String, Object> map = new HashMap<String, Object>();
        map.put("spLid", sdSpListCustom.getId());
        map.put("spUid", user.getOrd());
        map.put("spName", user.getName());
        spUsers.add(map);
      }
    }

    return spUsers;
  }

  /*
   * 2019年9月19日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#createHtSp(com.zhl.oa.model.SdSpDetailCustom,
   * com.zhl.oa.model.SdGgxxCustom)
   */
  @Override
  public BaseResult createHtSp(SdSpDetailCustom spDetailCustom, SdGgxxCustom ggxxCustom) {
    BaseResult baseResult = new BaseResult();
    try {
      // 新增审批记录
      this.getSdSpDetailMapper().insertSelective(spDetailCustom);

      // 获取合同明细
      SdContractList sdContractList = this.getSdContractListMapper().selectByPrimaryKey(spDetailCustom.getOrd());

      // 合同临时版本大于1时，即为变更审批
      if (sdContractList.getTempVer() > 1) {
        // 修改合同变更主表审批人
        this.upateSdContractBg(sdContractList, spDetailCustom);
      }

      // 判断审批状态:若审批通过
      if (spDetailCustom.getSpjg() == CodeUtil.ONE) {

        LogUtil.debug("审批流程Id：" + sdContractList.getSpLid());

        // 内勤审批，修改提成系数 230216 add
        if (sdContractList.getSpLid() == 1) {
          SdContract contract = this.getSdContractMapper().selectByPrimaryKey(sdContractList.getContractId());
          contract.setPriceNum(spDetailCustom.getPriceNum());
          this.sdContractMapper.updateByPrimaryKey(contract);
        }
        // end 230216

        // 1、内勤审：当前审批阶段为销售内勤审批，并且还没有生成正式版本号。根据条件生成合同号
        if (sdContractList.getSpLid() == 1 && sdContractList.getVersion() == 0) {

          // 查询合同母表信息
          SdContract contract = this.getSdContractMapper().selectByPrimaryKey(sdContractList.getContractId());
          if (contract != null && contract.getContractNo() == null) {

            // 单车暂时不区分，新旧
            if (sdContractList.getGcys() != PropUtil.getInt("contract.type.dc")) {

              // TODO:20230602 修改除单车外的系数变更为1
              /*// 根据新旧状态及当前年月生成新旧车的折标系数
              String XJCode = "XJ"
                      + CodeUtil.POINT
                      + DateUtil.formatYearMonth(new Date())
                      + CodeUtil.POINT
                      + contract.getTrans();
              // 判断是否存在该code
              if (PropUtil.getString(XJCode) != null) {
                contract.setTransNum(PropUtil.getDouble(XJCode));
              } else {
                baseResult.setStatus(false);
                baseResult.setMsg(PropUtil.getMsg("M025"));
                throw new Exception();
              }*/
              contract.setTransNum(CodeUtil.D_ONE);
            } else {
              // 单车折标系数
              contract.setTransNum(PropUtil.getDouble("DC.ZB"));
            }

            // 根据销售方式生成折标系数
            // 如果为团购则读取内勤选择的团购折算系数

            // 230316 注释掉
            /*if (sdContractList.getSalesType() == 1) {
              LogUtil.debug("团购折算系数：" + spDetailCustom.getTgzs());
              contract.setSalesTypeNum(spDetailCustom.getTgzs());
            }
            // 读取预设的折算系数
            else {
              // 根据新旧状态及当前年月生成新旧车的折标系数
              String LXCode = "LX"
                      + CodeUtil.POINT
                      + DateUtil.formatYearMonth(new Date())
                      + CodeUtil.POINT
                      + contract.getSalesType();
              contract.setSalesTypeNum(PropUtil.getDouble(LXCode));
            }*/

            // 内勤选择车辆类型
            contract.setTypeId(spDetailCustom.getTypeId());

            // 获取新合同号
            contract
              .setContractNo(
                this.generateNewContNo(OaUtil.contains(PropUtil.getString("contract.type.dc"), sdContractList.getGcys() + "")));

            // 如果不是样车则生成合同有效年月；否则不生成合同生效年月
            if (contract.getSalesStatus() == CodeUtil.ZERO) {

              // 生成合同生效年月
              String contractNo = contract.getContractNo();
              // 根据合同号中是否“D”开头截取年月
              StringBuilder sb = new StringBuilder((contractNo.contains("D") ? contractNo.substring(1, 7)
                : contractNo.substring(0, 6)));
              sb.insert(4, "-");
              // 生成合同年月
              contract.setYearMonth(sb.toString());
            }
            // 修改总合同
            this.getSdContractMapper().updateByPrimaryKeySelective(contract);

            // 新增批量单子合同（关键字段）技术下派工单后生成最终版本 20260502
//          TODO: 新增子合同
            this.createBatchChildrenHtModel(contract, sdContractList);
            // 新增批量单子合同 20260502
          }
        }

       /* // 若当前审批人为“审核完毕人”，无论选择下级审批人选谁，都为审批通过 230205Add
        if (OaUtil.contains(ggxxCustom.getUpdateUid() + "", PropUtil.getString("HT.SHWB"))) {
          spDetailCustom.setXjsp("");
        }*/

        // 下级审批信息
        String xjsp = spDetailCustom.getXjsp();

        LogUtil.debug("下级审批人信息》》》》" + (xjsp.equals("")));

        // 下级审批人为空，即为审批通过
        if (StringUtils.isEmpty(xjsp)) {

          sdContractList.setStatus(CodeUtil.ONE); // 审批通过
          sdContractList.setSpLid(null);
          sdContractList.setSpUid(null);

          // 将原成交价和原加配价改成现价格（20200309 add）
          sdContractList.setYjpj(sdContractList.getJpj());
          sdContractList.setYcjj(sdContractList.getCjj());

          // 修改正式合同版本为当前临时版本
          sdContractList.setVersion(sdContractList.getTempVer());

          // 查询合同母表修改信息
          SdContract contract = this.getSdContractMapper().selectByPrimaryKey(sdContractList.getContractId());

          // 如果合同版本正式生效（即版本号=1），则合同总状态改为审批通过（即1）
          if (sdContractList.getVersion() == 1) {

            // 合同总状态改为审批通过
            contract.setStatus(CodeUtil.ONE);

            // 修改总合同
            this.getSdContractMapper().updateByPrimaryKeySelective(contract);
          }

        } else {
          String[] xjspArray = xjsp.split("-");
          sdContractList.setSpLid(Integer.valueOf(xjspArray[0]));
          sdContractList.setSpUid(Integer.valueOf(xjspArray[1]));
        }
      }
      // 判断审批状态:若审批不通过
      else if (spDetailCustom.getSpjg() == CodeUtil.TWO) {

        // 审批不通过
        sdContractList.setStatus(-1);
        // 若临时版本号大于1，审批不过，则状态变更为变更不过，否则为合同不过
//        sdContractList.setStatus((sdContractList.getTempVer() > 1 ? -2 : -1));
        sdContractList.setSpLid(null);
        sdContractList.setSpUid(null);

        // 恢复原成交价和原加配价(20200329 add)
        sdContractList.setCjj(sdContractList.getYcjj());
        sdContractList.setJpj(sdContractList.getYjpj());
      }

      // 修改合同状态
      this.getSdContractListMapper().updateByPrimaryKey(sdContractList);

      // 判断当前登录者是否为公告维护人员
      if (OaUtil.contains(PropUtil.getString(CodeUtil.PROP_ROLE, "HT.GG.RY"), ggxxCustom.getUpdateUid() + "")
        && ggxxCustom.getGgxh() != null) {

        SdGgxx ggxx = this.getSdGgxxMapperCustom().selectByContListId(sdContractList.getId());

        // 判断公告审批信息是否需要变更
        // 新增公告
        if (ggxx == null && StringUtils.isNotEmpty(ggxxCustom.getGgxh())) {
          LogUtil.debug("公告新增信息：>>>>" + ggxxCustom);
          ggxxCustom.setContListId(sdContractList.getId());
          ggxxCustom.setCreateUid(ggxxCustom.getUpdateUid());
          ggxxCustom.setCreateDate(new Date());
          // 清空变更人
          ggxxCustom.setUpdateUid(null);
          // 版本号
          ggxxCustom.setVersion(CodeUtil.ONE);
          // 审批状态
          ggxxCustom.setStatus(CodeUtil.ONE);
          // 取用新建人
          ggxxCustom.setSpUid(ggxxCustom.getCreateUid());
          ggxxCustom.setSpDate(new Date());
          ggxxCustom.setSpRemark("第一次录入，系统默认通过");

          this.getSdGgxxMapper().insert(ggxxCustom);
        } else {
          LogUtil.debug("公告修改信息：>>>>" + ggxxCustom);
          LogUtil.debug("公告getGgxh信息：>>>>" + ggxxCustom.getGgxh());

          // 比对公告信息中的每一项是否匹配
          if (ggxx != null) {
            int updateFlag = 0;
            updateFlag += this.compareVal(ggxx.getGgxh(), ggxxCustom.getGgxh().trim());
            updateFlag += this.compareVal(ggxx.getZj(), ggxxCustom.getZj().trim());
            updateFlag += this.compareVal(ggxx.getHx(), ggxxCustom.getHx().trim());
            updateFlag += this.compareVal(ggxx.getWxcc(), ggxxCustom.getWxcc().trim());
            updateFlag += this.compareVal(ggxx.getZbzl(), ggxxCustom.getZbzl().trim());
            updateFlag += this.compareVal(ggxx.getGgbz(), ggxxCustom.getGgbz().trim());
            updateFlag += this.compareVal(ggxx.getVin(), ggxxCustom.getVin().trim());

            // 当有数据变更时更新
            if (updateFlag > 0) {
              ggxxCustom.setUpdateDate(new Date());
              ggxxCustom.setId(ggxx.getId());
              baseResult = this.updateMyGGxx(ggxxCustom);
            }
          }
        }
      }

      LogUtil.debug("变更暂存" + "{}".equals(sdContractList.getBgzc()));
      // TODO: 更新变更项
      // 变更选项同步更新：临时版本大于1 && 变更暂存不能为空 && 审批结果为通过 && 下级审批为空 add231007  && 变更暂存不能为空
      if (sdContractList.getTempVer() > 1 && StringUtils.isNotEmpty(sdContractList.getBgzc()) && spDetailCustom.getSpjg() == CodeUtil.ONE
        && StringUtils.isEmpty(spDetailCustom.getXjsp()) && !"{}".equals(sdContractList.getBgzc())) {
        SdContractListCustom sdContractListBg = JSON.parseObject(sdContractList.getBgzc(), SdContractListCustom.class);
        // 判断出车日期是否为空，若不为空，则修改之
        if (sdContractListBg.getCcrqStr() != null) {
          sdContractListBg.setCcrq(DateUtil.parseDate(sdContractListBg.getCcrqStr()));
        }
        sdContractListBg.setId(sdContractList.getId());
        LogUtil.debug("合同选项变更：" + JSON.toJSONString(sdContractListBg));
        this.getSdContractListMapper().updateByPrimaryKeySelective(sdContractListBg);
      }

      baseResult.setMsg(PropUtil.getMsg("M026"));
    } catch (Exception e) {
      baseResult.setStatus(false);
      if (StringUtils.isEmpty(baseResult.getMsg())) {
        baseResult.setMsg(OaUtil.rollBack(e));
      }
    }
    return baseResult;
  }

  /**
   * 新增批量单子合同（关键字段）技术下派工单后生成最终版本
   *
   * @param contract
   */
  private void createBatchChildrenHtModel(SdContract contract, SdContractList contractList) throws Exception {

    // 1、查询合同主表
    SdContract sdContract = this.sdContractMapper.selectByPrimaryKey(contract.getId());

    if (sdContract != null) {
      // 更新BatchId
      sdContract.setBatchId(sdContract.getId());
      this.sdContractMapper.updateByPrimaryKey(sdContract);

      LogUtil.debug("sdContract.getBatchCount() >>>>:" + sdContract.getBatchCount());
      LogUtil.debug("sdContract.getBatchCount() >>>>:" + sdContract.getBatchId());


      // 2、判断是否为批量单
      if (sdContract.getBatchFlag().equals(1) && sdContract.getBatchCount() > 1) {

        String areaNo = StringUtils.left(contractList.getSerNum(), 4);

        for (int i = 1; i < sdContract.getBatchCount(); i++) {
          SdContract newContract = new SdContract();
          // 主订单id
          newContract.setBatchId(sdContract.getId());
          newContract.setBatchCount(CodeUtil.ONE);
          // 子订单标识
          newContract.setBatchFlag(CodeUtil.TWO);
          newContract.setDel(CodeUtil.ONE);
          newContract.setTypeId(contract.getTypeId());
          newContract.setCreateDate(new Date());
          newContract.setCreateUid(contract.getCreateUid());
          // 合同号
          newContract.setContractNo(this.generateNewContNo(OaUtil.contains("D", sdContract.getContractNo())));

          // 新增合同主表
          this.sdContractMapper.insert(newContract);

          SdContractList newContractList = new SdContractList();
          newContractList.setContractId(newContract.getId());
          newContractList.setHtrq(contractList.getHtrq());
          newContractList.setCcrq(contractList.getCcrq());
          newContractList.setGcys(contractList.getGcys());
          newContractList.setSerNum(this.generateNewSerNo(areaNo));
          newContractList.setCompany(contractList.getCompany());
          newContractList.setCreateDate(new Date());
          newContractList.setCreateUid(contract.getCreateUid());
          this.sdContractListMapper.insert(newContractList);
        }
      }
    } else {
      throw new Exception("合同主表信息丢失，请联系管理员");
    }


  }

  /*
   * 2019年9月21日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#getGgxx(java.lang.Integer)
   */
  @Override
  public SdGgxxCustom getGgxx(Integer contListId) {

    return this.getSdGgxxMapperCustom().selectByContListId(contListId);
  }

  /*
   * 2019年12月6日 zhangl
   *
   * @see com.zhl.oa.service.ContractService#getKucun(com.zhl.oa.model.SdContractCustom)
   */
  @Override
  public List<SdContractCustom> getKucun(SdContractCustom contractCustom) {

    List<String> areaIds = new ArrayList<>();

    // 根据uid判断是否具有查看所有区域库存权限
    if (OaUtil.roleContains("KC.KQY", contractCustom.getCreateUid())) {
      contractCustom.setHasRole(true);
    } else {
      contractCustom.setHasRole(false);

      // 查询该uid所在的区域
      contractCustom.setAreaIds(this.getSdYwqyMapperCustom().selectAreaIds(contractCustom.getCreateUid()));

      // 读取查看区域的权限字符串
      String roleAreaStr = PropUtil.getString("KC.KQY.FW." + contractCustom.getCreateUid());

      // 将可查看区域的权限加到区域字符串中
      if (roleAreaStr != null) {
        String[] areas = roleAreaStr.split(",");
        List<String> currentAreaIds = contractCustom.getAreaIds();
        for (String areaId : areas
        ) {
          currentAreaIds.add(areaId);
        }

        contractCustom.setAreaIds(currentAreaIds);
      }
    }

    return this.getSdContractMapperCustom().selectKucun(contractCustom);
  }

  /**
   * 查询提车预约计划
   */
  public List<String> getTcyyPlan() {
// TODO:22
    // 定义星期对应的中文名称（索引1-7对应周一到周日）
//    String[] weekNames = {"", "周一", "周二", "周三", "周四", "周五", "周六", "周日"};
    String[] weekNames = {"", "一", "二", "三", "四", "五", "六", "日"};
    // 日期格式化器（指定格式为yyyy-MM-dd）
    DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
    // 获取当前日期
    LocalDate currentDate = LocalDate.now();

    ArrayList<String> dateList = new ArrayList<>();
    ArrayList<String> planList = new ArrayList<>();

    // 可预约天数
    int days = PropUtil.getInt("contract.zp.duration.yyts");

    // 循环生成未来7天的日期（包括今天）
    for (int i = 0; i < days; i++) {
      // 计算第i天的日期（i=0为今天，i=1为明天，以此类推）
      LocalDate targetDate = currentDate.plusDays(i);
      // 格式化日期为字符串
      String dateStr = targetDate.format(dateFormatter);
      // 获取星期几（DayOfWeek的getValue()返回1-7，对应周一到周日）
      DayOfWeek dayOfWeek = targetDate.getDayOfWeek();
      String weekStr = weekNames[dayOfWeek.getValue()];

      // 输出结果
      LogUtil.debug(dateStr + " " + weekStr);

//      dateList.add(dateStr);
//      planList.add(dateStr + " " + weekStr);

      // 装配产能
      double zpDuration = PropUtil.getDouble("contract.zp.duration.count");
      // 装配剩余
      double syDuration = 0;

      SdTcyyPlanCustom tcyyPlan = this.sdTcyyPlanMapperCustom.selectTcyyPlanCount(dateStr);
      if (tcyyPlan != null) {
        syDuration = tcyyPlan.getCapacity() - tcyyPlan.getYyPlan();
      } else {
        syDuration = zpDuration;

      }

      dateStr = DateUtil.formatDate(DateUtil.parseDate(dateStr)) + " " + weekStr + " " + (syDuration <= 0.5 ? "已满" : "余" + syDuration + "台");
      planList.add(dateStr);
    }

    return planList;
  }

  /*public static void main(String[] args) {
    // 定义星期对应的中文名称（索引1-7对应周一到周日）
    String[] weekNames = {"", "周一", "周二", "周三", "周四", "周五", "周六", "周日"};
    // 日期格式化器（指定格式为yyyy-MM-dd）
    DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
    // 获取当前日期
    LocalDate currentDate = LocalDate.now();

    ArrayList<String> dateList = new ArrayList<>();
    ArrayList<String> planList = new ArrayList<>();

    // 循环生成未来7天的日期（包括今天）
    for (int i = 0; i < 7; i++) {
      // 计算第i天的日期（i=0为今天，i=1为明天，以此类推）
      LocalDate targetDate = currentDate.plusDays(i+1);
      // 格式化日期为字符串
      String dateStr = targetDate.format(dateFormatter);
      // 获取星期几（DayOfWeek的getValue()返回1-7，对应周一到周日）
      DayOfWeek dayOfWeek = targetDate.getDayOfWeek();
      String weekStr = weekNames[dayOfWeek.getValue()];

      // 输出结果
      System.out.println(dateStr + " " + weekStr);

      dateList.add(dateStr);
      planList.add(dateStr + " " + weekStr);
    }
  }*/

  /**
   * 查询共享库存（手机）
   *
   * @param contractCustom
   * @return
   */
  @Override
  public List<SdContractCustom> getGxkc(SdContractCustom contractCustom) {
    return this.getSdContractMapperCustom().selectGxkc(contractCustom);
  }

  @Override
  public List<SdFields> getFieldsBySort() {
    return this.getSdFieldsMapperCustom().selectOderBySort();
  }

  @Override
  public List<SdContractCustom> getPzxx(SdContractCustom contractCustom) {
    // contractCustom.setPzName("bh");
    contractCustom.setSqlPart(" left join sd_option o on o.id = l." + contractCustom.getPzName());
    List<SdContractCustom> sdContractCustoms = this.getSdContractMapperCustom().selectPzxx(contractCustom);

    return sdContractCustoms;
  }

  /**
   * 根据合同号查询需要提车的信息
   *
   * @param contractNo
   * @return
   */
  @Override
  public List<Map<String, Object>> getForTiche(String contractNo) {
    LogUtil.debug("ServerLog:" + contractNo);
    return this.getSdContractMapperCustom().selectForTiche(contractNo);
  }

  /**
   * 新增提车计划
   *
   * @param planTicheCustom
   * @return
   */
  @Override
  public String creatPlanTiche(SdPlanTicheCustom planTicheCustom) {

    try {

      LogUtil.debug("提车明细：" + planTicheCustom.getTcmx());

      // 预提车日期格式转换
      planTicheCustom.setYtcrq(DateUtil.parseDate(planTicheCustom.getYtcrqStr()));
      // 提车申请状态
      planTicheCustom.setStatus(CodeUtil.ONE);
      // 提交日期
      planTicheCustom.setCreateDate(new Date());

      // 如果是单台提车，则只取底车
      if (planTicheCustom.getFyfs() == 1) {
        planTicheCustom.setTcmx((planTicheCustom.getTcmx().split(","))[0].split("-")[0]);
      } else {
        ArrayList tcList = new ArrayList();
        String[] tcArray = planTicheCustom.getTcmx().split(",");

        for (String tc : tcArray) {
          if (tc != "") {

            if ("自备".equals(tc)) {
              tcList.add(tc);
            } else if ((tc.split("-")).length == 2) {
              tcList.add((tc.split("-"))[0]);
            }
          }
        }

        if (tcList.size() > 0) {
          planTicheCustom.setTcmx(StringUtils.join(tcList, ","));
        } else {
          throw new Exception("【提车明细为空】！");
        }
      }


      SdPlanTiche sdPlanTiche = new SdPlanTiche();
      BeanUtils.copyProperties(planTicheCustom, sdPlanTiche);
      this.getSdPlanTicheMapper().insertSelective(sdPlanTiche);
      LogUtil.debug("新planId：" + sdPlanTiche.getId());

      return sdPlanTiche.getId() + "";
    } catch (Exception e) {
      return OaUtil.rollBack(e);
    }
  }

  @Override
  public List getTicheList(SdPlanTicheCustom planTicheCustom) {
    return this.getSdPlanTicheMapperCustom().selectTicheList(planTicheCustom);
  }

  /**
   * 修改公告信息
   *
   * @param sdGgxx
   * @return
   */
  @Override
  public BaseResult updateGgxx(SdGgxx sdGgxx) {

    BaseResult br = new BaseResult(true, "");

    try {

      br = this.updateMyGGxx(sdGgxx);

      SdGgxxCustom ggxxCustom = (SdGgxxCustom) this.getSdGgxxMapperCustom().selectByPrimaryKey(sdGgxx.getId());
      // 格式化日期
      ggxxCustom.setCreateDateStr(DateUtil.formatDateTime(ggxxCustom.getCreateDate()));
      ggxxCustom.setUpdateDateStr(DateUtil.formatDateTime(ggxxCustom.getUpdateDate()));

      Map<String, Object> data = new HashMap<>();
      data.put("sdGgxx", ggxxCustom);
      br.setData(data);
    } catch (Exception e) {
      String msg = OaUtil.rollBack(e);
      br.setStatus(false);
      br.setMsg(msg);
    }

    return br;
  }

  /**
   * 修改公告信息公用方法
   *
   * @param sdGgxx
   * @return
   */
  private BaseResult updateMyGGxx(SdGgxx sdGgxx) {
    BaseResult br = new BaseResult(true, "");
    SdGgxx oldSdGgxx = this.getSdGgxxMapperCustom().selectByPrimaryKey(sdGgxx.getId());

    SdGgxxLog gglog = new SdGgxxLog();
    BeanUtils.copyProperties(oldSdGgxx, gglog);

    gglog.setGgxxId(oldSdGgxx.getId());
    gglog.setDelUid(sdGgxx.getUpdateUid());
    gglog.setDelDate(sdGgxx.getUpdateDate());

    // 新增公告记录
    this.getSdGgxxLogMapper().insert(gglog);

    /**
     * 1、如果只改变vin不需要审批，直接生成新版本
     * 2、如果变更其他选项需要审批
     */

    int updateFlag = 0;
    updateFlag += this.compareVal(oldSdGgxx.getGgxh(), sdGgxx.getGgxh());
    updateFlag += this.compareVal(oldSdGgxx.getZj(), sdGgxx.getZj());
    updateFlag += this.compareVal(oldSdGgxx.getHx(), sdGgxx.getHx());
    updateFlag += this.compareVal(oldSdGgxx.getWxcc(), sdGgxx.getWxcc());
    updateFlag += this.compareVal(oldSdGgxx.getZbzl(), sdGgxx.getZbzl());
    updateFlag += this.compareVal(oldSdGgxx.getGgbz(), sdGgxx.getGgbz());

    // 上次变更或新增审批状态为通过时，vin变更，其他不变的情况，不需要审批
    if ((this.compareVal(oldSdGgxx.getVin(), sdGgxx.getVin()) == 1) && (updateFlag == 0) && (oldSdGgxx.getStatus() == 1)) {
      oldSdGgxx.setVin(sdGgxx.getVin());
      oldSdGgxx.setUpdateUid(sdGgxx.getUpdateUid());
      oldSdGgxx.setUpdateDate(sdGgxx.getUpdateDate());
      oldSdGgxx.setVersion(oldSdGgxx.getVersion() + 1);
      oldSdGgxx.setSpUid(sdGgxx.getUpdateUid());
      oldSdGgxx.setSpDate(sdGgxx.getUpdateDate());
      oldSdGgxx.setSpRemark("只变更VIN，系统默认通过！");

      // 新增公告信息主表
      this.getSdGgxxMapper().updateByPrimaryKey(oldSdGgxx);
      br.setMsg(PropUtil.getMsg("M029"));
    }
    // 需要审批
    else {
      sdGgxx.setId(oldSdGgxx.getId());
      sdGgxx.setContListId(oldSdGgxx.getContListId());
      sdGgxx.setStatus(CodeUtil.ZERO);
      sdGgxx.setVersion(oldSdGgxx.getVersion() + 1);
      sdGgxx.setCreateUid(oldSdGgxx.getCreateUid());
      sdGgxx.setCreateDate(oldSdGgxx.getCreateDate());
      this.getSdGgxxMapper().updateByPrimaryKey(sdGgxx);
      br.setMsg(PropUtil.getMsg("M030"));
    }

    return br;
  }

  /**
   * 比较两个值，不相同返回1，相同返回0；
   *
   * @param a
   * @param b
   * @return
   */
  private int compareVal(String a, String b) {
//    return a.equals(b) ? 0 : 1;
    return StringUtils.equals(a, b) ? 0 : 1;
  }


  /**
   * 修改公告信息
   *
   * @param //sdGgxx
   * @return
   */
 /* @Override
  public BaseResult updateGgxxSP(SdGgxx sdGgxx) {

    BaseResult br = new BaseResult(true, "公告变更成功");

    try {

      SdGgxx oldSdGgxx = this.getSdGgxxMapperCustom().selectByPrimaryKey(sdGgxx.getId());

      SdGgxxLog gglog = new SdGgxxLog();
      BeanUtils.copyProperties(oldSdGgxx, gglog);

      gglog.setCreateUid((oldSdGgxx.getUpdateUid() == null) ? oldSdGgxx.getCreateUid() : oldSdGgxx.getUpdateUid());
      gglog.setCreateDate((oldSdGgxx.getUpdateDate() == null) ? oldSdGgxx.getCreateDate() : oldSdGgxx.getUpdateDate());

      gglog.setDelUid(sdGgxx.getUpdateUid());
      gglog.setDelDate(new Date());

      // 新增公告记录
      this.getSdGgxxLogMapper().insertSelective(gglog);

      // 修改原公告信息
      this.getSdGgxxMapperCustom().updateByPrimaryKeySelective(sdGgxx);

      SdGgxxCustom ggxxCustom = (SdGgxxCustom) this.getSdGgxxMapperCustom().selectByPrimaryKey(sdGgxx.getId());
      // 格式化日期
      ggxxCustom.setCreateDateStr(DateUtil.formatDateTime(ggxxCustom.getCreateDate()));
      ggxxCustom.setUpdateDateStr(DateUtil.formatDateTime(ggxxCustom.getUpdateDate()));

      Map<String, Object> data = new HashMap<>();
      data.put("sdGgxx", ggxxCustom);
      br.setData(data);
    } catch (Exception e) {
      String msg = OaUtil.rollBack(e);
      br.setStatus(false);
      br.setMsg(msg);
    }

    return br;
  }*/
  @Override
  public SdPlanTicheCustom getTicheById(Integer id) {
    SdPlanTicheCustom planTicheCustom = this.getSdPlanTicheMapperCustom().selectById(id);
    String[] pxArray = new String[]{"底车", "二层", "三层", "四层"};

    String[] tcmxArray = planTicheCustom.getTcmx().split(",");

    List<String> tcmxList = new ArrayList<>();
    for (int i = 0; i < tcmxArray.length; i++) {
      tcmxList.add(pxArray[i] + "：" + tcmxArray[i]);
    }

    planTicheCustom.setTcmxList(tcmxList);
//    if (tcmxArray.length == 1) {
//      planTicheCustom.setTcmx("单台："+planTicheCustom.getTcmx());
//    }
//    else {
//
//    }

    return planTicheCustom;
  }

  /**
   * 新增装配下计划
   *
   * @param contract
   * @return
   */
  @Override
  public BaseResult createZpplan(SdContract contract) {
    BaseResult br = new BaseResult();

    try {
      SdContract sdContract = this.getSdContractMapper().selectByPrimaryKey(contract.getId());
      sdContract.setZpplanDate(new Date());
      sdContract.setZpplanUid(contract.getZpplanUid());

      this.getSdContractMapper().updateByPrimaryKey(sdContract);
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }

    return br;
  }

  /**
   * <pre>
   * description: 根据合同号查询调车信息
   * author: zhanglong
   * date: 2020/4/16 14:22
   *
   * </pre>
   *
   * @param contractNo
   * @return com.zhl.oa.model.SdContractListCustom
   **/
  @Override
  public SdContractListCustom getContForTc(String contractNo) {
    return this.getSdContractListMapperCustom().selectContForTc(contractNo);
  }

  /**
   * <pre>
   * description: 新增调车
   * author: zhanglong
   * date: 2020/4/19 16:12
   * </pre>
   *
   * @param switchCustom
   * @return com.zhl.oa.utils.BaseResult
   **/
  @Override
  public BaseResult createSwitch(SdSwitchCustom switchCustom) {
    BaseResult baseResult = new BaseResult();
    try {

      // 2、查询原合同配置
      SdContractList contractList = this.getSdContractListMapperCustom().selectContractListIdByContId(switchCustom.getContractId());

      // 3、修改合同调车状态为（审核中）
      SdContract sdContract = this.getSdContractMapper().selectByPrimaryKey(contractList.getContractId());

      // 调车前的调车状态
      Integer lastTcstatus = sdContract.getTcStatus();

      sdContract.setTcStatus(CodeUtil.TWO); // 审核中
      sdContract.setUpdateUid(switchCustom.getCreateUid());
      sdContract.setUpdateDate(switchCustom.getCreateDate());
      this.getSdContractMapper().updateByPrimaryKeySelective(sdContract);

      // 2-1、新增调车记录表
      switchCustom.setOldArea(contractList.getArea()); // 原销售区域
      switchCustom.setOldCompany(contractList.getCompany()); // 原客户
      switchCustom.setOldKhmc(contractList.getKhmc()); // 原个人
      switchCustom.setOldPerson(contractList.getPerson()); // 原联系人
      switchCustom.setOldTel(contractList.getKhdh()); // 原个人电话
      switchCustom.setOldDj(contractList.getDj()); // 原定金
      switchCustom.setOldFl(contractList.getKhfl()); // 原客户返利
      switchCustom.setOldGrfl(contractList.getGrfl()); // 原个人返利 20210531 add
      switchCustom.setLastSalesStatus(contractList.getSalesStatus()); // 原销售状态 0已售 1样车 20210531 add
      switchCustom.setLastTcstatus(lastTcstatus); // 上次调车状态
      switchCustom.setOldSaleUid(contractList.getSalesUid()); // 原销售人员
      switchCustom.setNewSaleUid(switchCustom.getCreateUid()); // 新销售人员
      switchCustom.setOldYearmonth(sdContract.getYearMonth()); // 原合同年月
      switchCustom.setStatus(CodeUtil.ONE); // 待审
      switchCustom.setCreateDate(new Date());

      // 如果原始定金为0，则原定金无需退回
      if (switchCustom.getOldDj() == null || switchCustom.getOldDj().compareTo(new BigDecimal(0)) == 0) {
        switchCustom.setBz(switchCustom.getBz() + "(原合同无定金)");
        switchCustom.setVersion(CodeUtil.TWO); // 无需退定金  1：自动退款 2：无需退款 3：手动退款
        // 新增调车申请
        this.getSdSwitchMapper().insertSelective(switchCustom);
      }
      // 原始定金存在
      else {

        // 1、修改原车（原调车）定金状态为销售待审及挂起状态
        SdYssyCustom paramYssyCustom = new SdYssyCustom();
        paramYssyCustom.setContractId(switchCustom.getContractId());
        paramYssyCustom.setStop(CodeUtil.ONE); // 正常
        paramYssyCustom.setYdjFlag(CodeUtil.ONE); // 查询资金类型为原定金或调车定金， 状态为财务待审或已确认
        SdYssyCustom yssyCustomOld = this.getSdYssyMapperCustom().selectYssyByParams(paramYssyCustom);

        if (yssyCustomOld != null) {
//          yssyCustomOld.setStop(CodeUtil.TWO); // 挂起  1:正常  2:挂起
//          yssyCustomOld.setStatus(CodeUtil.MINUS_ONE); // 销售待审   -1：销售待审 1：财务待审 2：已确认 3：已结算 4：退回
//          yssyCustomOld.setUpdateUid(switchCustom.getCreateUid());
//          yssyCustomOld.setUpdateDate(switchCustom.getCreateDate());

          switchCustom.setVersion(CodeUtil.ONE); // 自动退定金  1：自动退款 2：无需退款 3：手动退款
          // 新增调车申请
          this.getSdSwitchMapper().insertSelective(switchCustom);

          // 原定金跟调车id关联
          yssyCustomOld.setSwitchId(switchCustom.getId());
          this.getSdYssyMapper().updateByPrimaryKeySelective(yssyCustomOld);
        }
        // 查无资料，则需要手动退回定金
        else {
          switchCustom.setVersion(CodeUtil.THREE); // 手动退定金  1：自动退款 2：无需退款 3：手动退款 4：退款完毕
          // 新增调车申请
          this.getSdSwitchMapper().insertSelective(switchCustom);
        }
      }

      // 4、新增调车定金为销售待审
      SdYssyCustom yssyCustom = new SdYssyCustom();
      yssyCustom.setYxdj(switchCustom.getYxdj());
      yssyCustom.setDj(switchCustom.getNewDj());
      yssyCustom.setContractId(switchCustom.getContractId());
      yssyCustom.setCreateDate(switchCustom.getCreateDate());
      yssyCustom.setType(CodeUtil.TWO); // 1:调车定金
      yssyCustom.setStatus(CodeUtil.MINUS_ONE); // 销售待审： -1：销售待审 1：财务待审 2：已确认 3：已结算 4：退回
      yssyCustom.setStop(CodeUtil.ONE); // 正常： 1:正常  2:挂起
      yssyCustom.setCreateUid(switchCustom.getCreateUid());
      // 新增定金使用明细
      this.createDj(yssyCustom);

    } catch (Exception e) {
      baseResult.setStatus(false);
      baseResult.setMsg(OaUtil.rollBack(e));
    }

    return baseResult;
  }

  /**
   * <pre>
   * description: 查询调车列表
   * author: zhanglong
   * date: 2020/4/25 16:58
   * </pre>
   *
   * @param sdSwitchCustom
   * @return java.util.List<com.zhl.oa.model.SdSwitchCustom>
   **/
  @Override
  public List<SdSwitchCustom> getSwitchList(SdSwitchCustom sdSwitchCustom) {

    // 若查找状态为调车通过，则查询区间内的，默认查询三个月内的,合同号为空时
    if (sdSwitchCustom.getStatus() == 2 && StringUtils.isEmpty(sdSwitchCustom.getContractNo())) {
      if (StringUtils.isEmpty(sdSwitchCustom.getbSpdate())) {

        Calendar dateTime = Calendar.getInstance();
        int month = dateTime.get(Calendar.MONTH);
        month -= PropUtil.getInt("tctg.last.month");
        dateTime.set(Calendar.MONTH, month);
        dateTime.set(Calendar.DAY_OF_MONTH, 1);

        sdSwitchCustom.setbSpdate(DateUtil.formatDate(dateTime.getTime()));

      }
    }

    return this.getSdSwitchMapperCustom().selectSwitchList(sdSwitchCustom);
  }

  /**
   * <pre>
   * description: 根据id查询调车明细
   * author: zhanglong
   * date: 2020/4/26 11:16
   * </pre>
   *
   * @param id
   * @return com.zhl.oa.model.SdSwitchCustom
   **/
  @Override
  public SdSwitchCustom getSwitchDetail(Integer id) {
    return this.getSdSwitchMapperCustom().selectSwitchDetail(id);
  }

  /**
   * <pre>
   * description: 调车审批
   * author: zhanglong
   * date: 2020/4/28 10:53
   * </pre>
   *
   * @param switchCustom
   * @return com.zhl.oa.utils.BaseResult
   **/
  @Override
  public BaseResult updateSpSwitch(SdSwitchCustom switchCustom) {
    BaseResult baseResult = new BaseResult();
    Date currentDate = new Date();
    try {

      // 1、获取调车申请表（目前只支持调车通过）
      SdSwitch sdSwitch = this.getSdSwitchMapper().selectByPrimaryKey(switchCustom.getId());

      // 2、获取合同总表
      SdContract contract = this.getSdContractMapper().selectByPrimaryKey(sdSwitch.getContractId());

      // 设置调车申请表修改项
      sdSwitch.setStatus(switchCustom.getStatus()); // 通过  状态: 1:待审 2：通过 -1：不过
      sdSwitch.setSpUid(switchCustom.getSpUid()); // 审批人
      sdSwitch.setSpbz(switchCustom.getSpbz()); // 审批备注
      sdSwitch.setSpDate(currentDate);
      // 如果原区域下的是已定车，并且新区域跟原区域相同，则新合同生效年月按照老日期；反之，用新日期
      sdSwitch.setNewYearmonth((contract.getSalesStatus().equals(CodeUtil.ZERO) && sdSwitch.getNewArea().equals(sdSwitch.getOldArea()))
        ? sdSwitch.getOldYearmonth() : DateUtil.formatYearMonth(currentDate));

      // 修改调车申请表
      this.getSdSwitchMapper().updateByPrimaryKey(sdSwitch);

      // 设置合同主表修改项
      contract.setArea(sdSwitch.getNewArea()); // 销售区域
      contract.setTcStatus(CodeUtil.ONE); // 0:未调 1：已调 2：审批中
      contract.setSalesStatus(CodeUtil.ZERO); // 已定（调车需要定金）
      contract.setYearMonth(sdSwitch.getNewYearmonth()); // 合同生效日期为判定好的生效日期

      // 提成系数为内勤所选数值 230317 add
      contract.setPriceNum(switchCustom.getPriceNum());

      // 提交修改合同主表
      this.getSdContractMapper().updateByPrimaryKey(contract);

      // 3、获取合同明细表
      SdContractList sdContractList = this.getSdContractListMapperCustom().selectContractListIdByContId(contract.getId());
      // 设置修改明细
      sdContractList.setArea(sdSwitch.getNewArea()); // 销售区域
      sdContractList.setCompany(sdSwitch.getNewCompany()); // 客户
      sdContractList.setPerson(sdSwitch.getNewPerson()); // 联系人
      sdContractList.setKhmc(sdSwitch.getNewKhmc()); // 个人名称
      sdContractList.setKhdh(sdSwitch.getNewTel()); // 个人电话
      sdContractList.setDj(sdSwitch.getNewDj()); // 定金
      sdContractList.setKhfl(sdSwitch.getNewFl()); // 返利
      sdContractList.setGrfl(sdSwitch.getNewGrfl()); // 个人返利 20210531 add
      sdContractList.setSalesStatus(CodeUtil.ZERO); // 已定
      sdContractList.setSalesUid(sdSwitch.getCreateUid()); // 销售人员-->调车申请人
      // 修改合同明细表
      this.getSdContractListMapper().updateByPrimaryKey(sdContractList);

      // 判断原定金是否需要退回； 1：自动退定金
      if (sdSwitch.getVersion().equals(CodeUtil.ONE)) {

        // 4、根据调车id获取原来原车定金（调车定金）如果存在，则直接退回到客户名下
        SdYssyCustom yssyYcdj = this.getSdYssyMapperCustom().selectBySwitchId(sdSwitch.getId());

        // 如果不为空，则修改状态为财务审核
        if (yssyYcdj != null) {
          yssyYcdj.setStatus(CodeUtil.FOUR); // 退回
          yssyYcdj.setYsStatus(CodeUtil.THREE); // 已退回
          yssyYcdj.setStop(CodeUtil.TWO); // 挂起
          yssyYcdj.setThspUid(switchCustom.getSpUid());
          yssyYcdj.setThDate(currentDate);
          yssyYcdj.setThBz("新调车定金生效，系统退回原定金到客户名下。");
          yssyYcdj.setContractNo(contract.getContractNo()); // 记录退回定金的合同号
          this.getSdYssyMapper().updateByPrimaryKey(yssyYcdj);
          // 定金退回
          this.createBackDj(yssyYcdj);
        } else {
          throw new Exception("原车定金数据丢失，请联系管理员！");
        }
      }

      // 5、获取调车定金(销售待审、正常)
      SdYssyCustom paramYssyCustom = new SdYssyCustom();
      paramYssyCustom.setContractId(sdSwitch.getContractId());
      paramYssyCustom.setStatus(CodeUtil.MINUS_ONE); // -1：销售待审
      paramYssyCustom.setStop(CodeUtil.ONE); // 正常
      SdYssyCustom yssyTc = this.getSdYssyMapperCustom().selectYssyByParams(paramYssyCustom);
      if (yssyTc != null) {

        // 查询使用明细是否已记账
        List<SdYssyList> sdYssyLists = this.getSdYssyListMapperCustom().selectByYssyId(yssyTc.getId());

        boolean flag = false;
        for (SdYssyList list : sdYssyLists) {
          // 判断使用明细是否未记账
          if (list.getIsuse().equals(CodeUtil.ONE)) {
            flag = true;
          }
        }

        // 如果有一个是未记账的，则需要财务确认记账
        if (flag) {
          yssyTc.setStatus(CodeUtil.ONE); // 1：财务待审
          this.getSdYssyMapper().updateByPrimaryKey(yssyTc);
        }
        // 反之，都已记账。系统自动确认定金使用
        else {
          yssyTc.setStatus(CodeUtil.TWO); // 确认使用
          yssyTc.setQrspUid(switchCustom.getSpUid()); // 审批人
          yssyTc.setQrDate(currentDate);
          yssyTc.setQrBz("原定金已记账，系统自动确认使用。");
          this.getSdYssyMapper().updateByPrimaryKey(yssyTc);
        }
      } else {
        throw new Exception("调车定金数据丢失，请联系管理员！");
      }

      // 6、获取原来调车表(sd_tc)
      SdTcCustom sdTcCustom = this.getSdTcMapperCustom().selectByContractId(sdSwitch.getContractId());
      // 查询调车记录，如果有则修改，没有新增
      if (sdTcCustom != null) {
        sdTcCustom.setOldArea(sdSwitch.getOldArea());
        sdTcCustom.setNewArea(sdSwitch.getNewArea());
        sdTcCustom.setOldUid(sdSwitch.getOldSaleUid());
        sdTcCustom.setNewUid(sdSwitch.getNewSaleUid());
        sdTcCustom.setOldYearMonth(sdSwitch.getOldYearmonth());
        sdTcCustom.setNewYearMonth(sdSwitch.getNewYearmonth());
        sdTcCustom.setRemark(sdTcCustom.getRemark() + " || " + sdSwitch.getBz() + " 审批备注：" + sdSwitch.getSpbz());
        this.getSdTcMapper().updateByPrimaryKey(sdTcCustom);
      } else {

        SdTc sdTc = new SdTc();
        sdTc.setContractId(contract.getId());
        sdTc.setContractNo(contract.getContractNo());
        sdTc.setOldArea(sdSwitch.getOldArea());
        sdTc.setNewArea(sdSwitch.getNewArea());
        sdTc.setOldUid(sdSwitch.getOldSaleUid());
        sdTc.setNewUid(sdSwitch.getCreateUid());
        sdTc.setOldYearMonth(sdSwitch.getOldYearmonth());
        sdTc.setNewYearMonth(sdSwitch.getNewYearmonth());
        sdTc.setRemark(sdSwitch.getBz() + " 审批备注：" + sdSwitch.getSpbz());
        sdTc.setDel(CodeUtil.UN_DEL); // 正常
        sdTc.setCreateUid(switchCustom.getSpUid());
        sdTc.setCreateDate(currentDate);
        this.getSdTcMapper().insertSelective(sdTc);
        baseResult.setMsg(PropUtil.getMsg("M023", contract.getContractNo()));
      }

    } catch (Exception e) {
      LogUtil.debug("报错提示信息：" + e.getMessage());
      baseResult.setStatus(false);
      baseResult.setMsg(OaUtil.rollBack(e));
    }

    return baseResult;
  }

  /**
   * <pre>
   * description:
   * author: zhanglong
   * date: 2020/5/9 17:49
   * </pre>
   *
   * @param yssy
   * @return com.zhl.oa.utils.BaseResult
   **/
  private BaseResult createBackDj(SdYssyCustom yssy) throws RuntimeException {

    BaseResult baseResult = new BaseResult();

    // 根据预收是使用id获取使用明细
    List<SdYssyList> yssyLists = this.getSdYssyListMapperCustom().selectByYssyId(yssy.getId());

    // 如果使用明细不为空，则把定金明细退回到预收表中（即新增一条已记账预收）
    if (yssyLists != null) {

      for (SdYssyList list : yssyLists) {

        // 如果原定金记账状态为未记账，则提示需要先记账
        if (list.getIsuse().equals(CodeUtil.ONE)) {
          throw new RuntimeException("该车原定金未记账，请联系财务先记账！");
        }

        // 根据使用明细查预收
        SdYs sdYs = this.getSdYsMapper().selectByPrimaryKey(list.getYsId());
        if (sdYs != null) {
          /*SdYs backYs = new SdYs();
          backYs.setMoney(list.getMoney());
          backYs.setKymoney(list.getMoney());
          backYs.setType(sdYs.getType());
          backYs.setTitle(sdYs.getTitle() + "(系统退回定金)");
          backYs.setCompany(sdYs.getCompany());
          backYs.setZzr(sdYs.getZzr());
          backYs.setIndate(sdYs.getIndate());
          backYs.setAccount(sdYs.getAccount());
          backYs.setYssyListId(list.getId()); // 退回使用明细的id
          backYs.setIsuse(list.getIsuse()); // 已记账
          backYs.setStatus(CodeUtil.FOUR); // 已退回
          backYs.setRemark("系统退回合同（" + yssy.getContractNo() + "）定金。");
          backYs.setCreateUid(yssy.getThspUid());
          backYs.setCreateDate(yssy.getThDate());
          this.getSdYsMapper().insertSelective(backYs);*/

          // 修改定金退回 20200529 b
          // 原定金明细标识为退回状态
          list.setType1(CodeUtil.TWO);
          list.setUpdateUid(yssy.getThspUid());
          list.setUpdateDate(yssy.getThDate());
          this.getSdYssyListMapper().updateByPrimaryKey(list);

          // 退回可用定金并更新可用定金
          sdYs.setKymoney(sdYs.getKcmoney().add(list.getMoney()));
          String remark = sdYs.getRemark() + "##" + list.getContractId() + "退回定金" + list.getMoney() + ":" + DateUtil.formatDate(yssy.getThDate());
          sdYs.setRemark(remark);
          sdYs.setUpdateUid(yssy.getThspUid());
          sdYs.setUpdateDate(yssy.getThDate());
          this.getSdYsMapper().updateByPrimaryKeySelective(sdYs);
          // 修改定金退回 20200529 e
        } else {
          throw new RuntimeException("预收数据丢失，无法退回定金！");
        }
      }
    } else {
      throw new RuntimeException("预收明细丢失，无法退回定金！");
    }

    return baseResult;
  }

  /**
   * <pre>
   * description: 查询所有银行账号
   * author: zhanglong
   * date: 2020/5/12 16:09
   * </pre>
   *
   * @param
   * @return java.util.List<com.zhl.oa.model.SdBank>
   **/
  @Override
  public List<SdBank> getAllBank() {
    return this.getSdBankMapperCustom().selectAll();
  }

  /**
   * <pre>
   * description: 根据条件查询调车明细
   * author: zhanglong
   * date: 2020/5/12 11:16
   * </pre>
   *
   * @param switchCustom
   * @return java.util.List<com.zhl.oa.model.SdSwitchCustom>
   **/
  @Override
  public List<SdSwitchCustom> getSwitchByParams(SdSwitchCustom switchCustom) {
    return this.getSdSwitchMapperCustom().selectByParams(switchCustom);
  }

  /**
   * <pre>
   * description: 查询调车记录
   * author: zhanglong
   * date: 2020/5/25 9:29
   * </pre>
   *
   * @param contractId
   * @return java.util.List<com.zhl.oa.model.SdSwitchCustom>
   **/
  @Override
  public List<SdSwitchCustom> getSwitchLog(Integer contractId) {
    return this.getSdSwitchMapperCustom().selectSwitchLog(contractId);
  }

  /**
   * <pre>
   * description: 根据合同id查询定金
   * author: zhanglong
   * date: 2020/6/15 11:39
   * </pre>
   *
   * @param contractId
   * @return java.util.List<com.zhl.oa.model.SdYsCustom>
   **/
  @Override
  public List<SdYsCustom> getHtDj(int contractId) {
    return this.getSdYsMapperCustom().selectHtDj(contractId);
  }


  /**
   * 查询提车信息
   *
   * @param params
   * @return
   */
  @Override
  public List<Map<String, Object>> getTiCheInfo(Map<String, Object> params) {
    List<Map> ticheList = this.getSdContractMapperCustom().selectTicheList(params);
    LogUtil.debug("提车数量：" + ticheList.size());
    StringBuffer sb = new StringBuffer();
    StringBuffer sbInfo = new StringBuffer();
    for (Map tiche : ticheList) {
      List<Map> xpjList = this.getSdContractMapperCustom().selectXPJ((String) tiche.get("contractNo"));
      String msg = "";
      BigDecimal cost = new BigDecimal(0);
      for (int i = 0; i < xpjList.size(); i++) {
        Map xpj = xpjList.get(i);
        msg = xpj.get("title") + "\t" + xpj.get("pname") + "\t" + xpj.get("type") + "\t" + xpj.get("price") + "\t" + xpj.get("num1") + "\n";
        cost = cost.add(((BigDecimal) xpj.get("price")));
        sbInfo.append(msg);
      }
      String carInfo = tiche.get("area") + "\t" + tiche.get("company") + "\t" + ((tiche.get("trans").toString()).equals("0") ? '新' : '旧')
        + "\t" + tiche.get("contractNo") + "\t" + tiche.get("cjj") + "\t" + tiche.get("khfl") + "\t" + tiche.get("price")
        + "\t" + cost + "\t" + tiche.get("outdate") + "\n";
      //System.out.println(carInfo + " 明细"+msg);
      sb.append(carInfo);

    }
    System.out.println(sb);
    System.out.println(sbInfo);

    return null;
  }

  @Override
  public List<SdTask> getZhuangpei(SdTaskCustom sdTaskCustom) {

    // 查询装配包含的工序
    sdTaskCustom.setProcessIds(OaUtil.parseStringToList(PropUtil.getString("task.checkin.process")));

    return this.getSdTaskMapperCustom().selectZhuangpei(sdTaskCustom);
  }

  /**
   * 查询公告待审列表
   *
   * @param sdGgxxCustom
   * @return
   */
  @Override
  public List<SdGgxxCustom> queryGGSpList(SdGgxxCustom sdGgxxCustom) {
    return this.getSdGgxxMapperCustom().selectDSList(sdGgxxCustom);
  }

  /**
   * 查询公告审核记录明细
   *
   * @param sdGgxxCustom
   * @return
   */
  @Override
  public List<SdGgxxCustom> queryGGSpDetail(SdGgxxCustom sdGgxxCustom) {
    return this.getSdGgxxMapperCustom().selectDSDetail(sdGgxxCustom);
  }

  /**
   * 公告审批
   *
   * @param sdGgxxCustom
   * @return
   */
  @Override
  public BaseResult updateGGSp(SdGgxxCustom sdGgxxCustom) {
    BaseResult bs = new BaseResult();
    try {
      SdGgxx sdGgxx = this.getSdGgxxMapper().selectByPrimaryKey(sdGgxxCustom.getId());
      sdGgxx.setStatus(sdGgxxCustom.getStatus());
      sdGgxx.setSpRemark(sdGgxxCustom.getSpRemark());
      sdGgxx.setSpUid(sdGgxxCustom.getSpUid());
      sdGgxx.setSpDate(sdGgxxCustom.getSpDate());

      this.getSdGgxxMapper().updateByPrimaryKey(sdGgxx);
      bs.setMsg(PropUtil.getMsg("M031"));
    } catch (Exception e) {
      bs.setMsg(OaUtil.rollBack(e));
    }
    return bs;
  }

  /**
   * 合同审批通过且未下派工前，车间合同审批退回
   *
   * @param sdSpDetailCustom
   * @return
   */
  @Override
  public BaseResult updateCjhtBack(SdSpDetailCustom sdSpDetailCustom) {
    BaseResult baseResult = new BaseResult();

    try {

      SdContract sdContract = this.getSdContractMapper().selectByPrimaryKey(sdSpDetailCustom.getOrd());

      if (sdContract != null) {
        SdContractList sdContractList = this.getSdContractListMapperCustom().selectContractListIdByContId(sdContract.getId());
        if (sdContract != null) {
          // 合同明细表为审核通过并且主表为审核通过或下计划完成
          if (sdContractList.getStatus() == CodeUtil.ONE && (sdContract.getStatus() == CodeUtil.ONE || sdContract.getStatus() == CodeUtil.TWO)) {
            sdSpDetailCustom.setOrd(sdContractList.getId());
            sdSpDetailCustom.setSpjg(CodeUtil.TWO); // 审核不过
            // 新增审批记录
            this.getSdSpDetailMapper().insert(sdSpDetailCustom);

            // 更新合同明细表
            sdContractList.setStatus(CodeUtil.MINUS_ONE); // 审核不过
            sdContractList.setSpUid(CodeUtil.MINUS_ONE); // 审批人为-1； // TODO: 20211014审批人
            this.getSdContractListMapper().updateByPrimaryKey(sdContractList);

            // 更新合同主表
            sdContract.setStatus(CodeUtil.MINUS_ONE);// 审核不过
            // 清空下计划数据230525 add
            sdContract.setPlanDate(null);
            sdContract.setPlanUid(null);
            this.getSdContractMapper().updateByPrimaryKey(sdContract);
          }
        } else {
          baseResult.setMsg(PropUtil.getString("M011"));
          baseResult.setStatus(false);
        }
      } else {
        baseResult.setMsg(PropUtil.getString("M011"));
        baseResult.setStatus(false);
      }

    } catch (Exception e) {
      baseResult.setMsg(OaUtil.rollBack(e));
      baseResult.setStatus(false);
    }

    return baseResult;
  }

  /**
   * @param sdContractListCustom
   * @return
   */
  @Override
  public SdContractListCustom queryJsDetail(SdContractListCustom sdContractListCustom) {

    SdContractListCustom contractListCustom = this.getSdContractListMapperCustom().selectJsDetail(sdContractListCustom);
    if (contractListCustom != null) {
      contractListCustom.setContractIdStr(AesCbcUtil.encrypt(contractListCustom.getContractId()));
      contractListCustom.setKhfl((contractListCustom.getKhfl() == null ? "0" : contractListCustom.getKhfl()));
      contractListCustom.setGrfl((contractListCustom.getGrfl() == null ? "0" : contractListCustom.getGrfl()));
      contractListCustom.setDj((contractListCustom.getDj() == null ? BigDecimal.ZERO : contractListCustom.getDj()));
      contractListCustom.setYs(contractListCustom.getCjj().subtract(contractListCustom.getDj())
        .subtract(NumUtil.fmtBigDecimal2(contractListCustom.getKhfl()))
        .subtract(NumUtil.fmtBigDecimal2(contractListCustom.getGrfl())));


      List<SdYssyCustom> sdYssyList = this.sdYssyMapperCustom.selectSyDetail(contractListCustom.getContractId());
      if (!CollectionUtils.isEmpty(sdYssyList)) {
        BigDecimal djMoney = BigDecimal.ZERO;
        for (SdYssyCustom yssy: sdYssyList
             ) {
          djMoney = djMoney.add(yssy.getMoney());
          yssy.setRemark(yssy.getType1() == 1 ? "公户" : "个人");
        }

        if (djMoney.compareTo(contractListCustom.getDj()) == 0) {
          contractListCustom.setYssyList(sdYssyList);
        }
      }
    }

    return contractListCustom;
  }

  /**
   * 根据合同号或车架号或生产号查询车辆信息
   *
   * @param vp
   * @return
   */
  @Override
  public String queryVP(String vp) {
    return JSON.toJSONString(this.sdContractMapperCustom.selectVP(vp));
  }

  /**
   * 查询已结算完成的合同用于开出门证
   *
   * @return
   */
  @Override
  public String queryForCMZ() {
    return JSON.toJSONString(this.sdContractMapperCustom.selectForCMZ());
  }

  /**
   * 新增查询出门证
   *
   * @param sdPass
   * @return
   */
  @Override
  public String createQueryPass(SdPass sdPass) {

    String rs = "";

    try {
      SdPassCustom spc = new SdPassCustom();
      List conNos = OaUtil.parseStoL(sdPass.getConNo());
      spc.setConNos(conNos);
      List<SdPass> sdPasses = this.sdPassMapperCustom.selectByconNos(spc);

      boolean flag = true;
      for (SdPass pass : sdPasses
      ) {
        if (pass.getConNo().equals(sdPass.getConNo())) {
          flag = false;
        }
      }

      if (flag) {

        // 修改结算状态
        List<SdContract> sdContracts = sdContractMapperCustom.selectByConNos(conNos);

        for (SdContract contract : sdContracts
        ) {
          // 开出门证 1未开 2已开
          contract.setCmz(CodeUtil.TWO);
          this.sdContractMapper.updateByPrimaryKey(contract);
        }

        rs = commonService.createQueryPass(sdPass);
        JSONObject jsonObject = JSON.parseObject(rs);
        LogUtil.debug(rs);
        LogUtil.debug("msg:" + jsonObject.getString("msg"));
        LogUtil.debug("sdPass:" + jsonObject.getString("conNo"));
      } else {
        Map<String, String> map = new HashMap<>();
        map.put("msg", PropUtil.getMsg("M034"));
        rs = JSON.toJSONString(map);
      }
    } catch (Exception e) {
      Map<String, String> map = new HashMap<>();
      map.put("msg", OaUtil.rollBack(e));
      rs = JSON.toJSONString(map);
    }
    return rs;
  }

  /**
   * 修改客服出门证
   * 220722 zhl
   *
   * @param sdPass
   * @return
   */
  @Override
  public String updatePass(SdPass sdPass) {
    BaseResult bs = new BaseResult();
    try {
      SdPass oldPass = this.sdPassMapperCustom.selectByPrimaryKey(sdPass.getOrd());
      if (null != oldPass) {
        // 原出门证设置为删除状态
        oldPass.setDel(CodeUtil.TWO);
        this.sdPassMapper.updateByPrimaryKey(oldPass);
        // 新增新版本出门证
        sdPass.setPassNo(oldPass.getPassNo());
        sdPass.setVersion(oldPass.getVersion() + 1);
        sdPass.setStatus(oldPass.getStatus()); // 结算状态
        sdPass.setDel(CodeUtil.ONE);
        sdPass.setPrt(CodeUtil.ZERO);
        sdPass.setCreateDate(new Date());
        this.sdPassMapper.insert(sdPass);
      } else {
        bs.setStatus(false);
        bs.setMsg(PropUtil.getMsg("M011"));
      }
    } catch (Exception e) {
      bs.setStatus(false);
      bs.setMsg(OaUtil.rollBack(e));
    }
    return JSONObject.toJSONString(bs);
  }

  /**
   * 修改结算状态为待待结算
   *
   * @param sdContract
   * @return
   */
  @Override
  public String updateJsStatus(SdContract sdContract) {
    String msg = "1";
    try {
      SdContract sdContract1 = this.sdContractMapper.selectByPrimaryKey(sdContract.getId());
      if (null != sdContract1 && sdContract1.getJs() == CodeUtil.ONE) {
        sdContract1.setJs(CodeUtil.MINUS_ONE); // -1 待结算
        String bz = sdContract.getSysbz() + DateUtil.formatDateUnPattern();
        String sysbz = sdContract1.getSysbz();
        sdContract1.setSysbz((sysbz == null) ? bz : sysbz + "##" + bz);
        this.sdContractMapper.updateByPrimaryKey(sdContract1);
      } else {
        msg = "数据丢失";
      }
    } catch (Exception e) {
      msg = OaUtil.rollBack(e);
    }
    return msg;
  }

  @Override
  public String selectForShowUpdate(String contNos) {
    Map<String, Boolean> map = new HashMap<>();
    List contNosList = OaUtil.parseStoL(contNos);
    int count = this.sdPassMapperCustom.selectCountKuForUpdate(contNosList);
    map.put("flag", (contNosList.size() > count) ? false : true);
    return JSON.toJSONString(map);
  }

  /**
   * 查询销售日报数据
   *
   * @param day 当前日期 yyyMMdd
   * @return
   */
  @Override
  public Map<String, Object> queryContDays(String day) {

    List<SdContractCustom> contracts = this.sdContractMapperCustom.selectContDays(day, this.generateTodayStr(day));

    LogUtil.debug(JSON.toJSONString(contracts));

    // 完成量
    int total = contracts.size();
    Map<String, Object> data = new HashMap<>();

    if (total > 0) {
      LinkedHashMap<String, Map> zoneMap = new LinkedHashMap<>();

      // 战区
      String zone = contracts.get(0).getZzone();
      // 区域
      String area = contracts.get(0).getAreaName();
      // 上装
      String sz = "上装";
      // 上户
      String sh = "调上户车";
      // 样车
      String yc = "样车";
      // 业绩
//      String detail = (contracts.get(0).getTrans() == 1) ? sz : contracts.get(0).getPtype();
      String detail = this.generateDetail(contracts.get(0).getPtype(), contracts.get(0).getTrans(), contracts.get(0).getSh(), contracts.get(0).getTcStatus(), contracts.get(0).getSalesStatus());
      // 计数
      int sum = contracts.get(0).getBatchCount();

      // 区域
      LinkedHashMap<String, Map> areaMap = new LinkedHashMap<>();
      // 订车
      LinkedHashMap<String, Integer> detailMap = new LinkedHashMap<>();
      detailMap.put(detail, sum);
      areaMap.put(area, detailMap);
      zoneMap.put(zone, areaMap);

      int totalSum = sum;
      for (int i = 1; i < total; i++) {
        SdContractCustom contract = contracts.get(i);

        totalSum += contract.getBatchCount();
        // 2-1 区域相同
        if (area.equals(contract.getAreaName())) {
          // 订车数据
//          String ptype = (contract.getTrans() == 1) ? sz : contract.getPtype();
          String ptype = this.generateDetail(contract.getPtype(), contract.getTrans(), contract.getSh(), contract.getTcStatus(), contract.getSalesStatus());
          // 1-1 订车相同
          if (detail.equals(ptype)) {
            // 1-1-1订车加1
            detailMap.put(detail, detailMap.get(detail) + contract.getBatchCount());
          }
          // 1-2订车不同
          else {
            // 查看是否有新增过的
            if (detailMap.get(ptype) != null) {
              detailMap.put(ptype, detailMap.get(ptype) + contract.getBatchCount());
            } else {
              // 1-1-2新增订车
              detailMap.put(ptype, contract.getBatchCount());
            }
            detail = ptype;
          }
        }
        // 2-2区域不同
        else {
          // 3-1战区相同
          if (zone.equals(contract.getZzone())) {
            // 新增区域、新增订单
            area = contract.getAreaName();
//            detail = (contract.getTrans() == 1) ? sz : contract.getPtype();
            detail = this.generateDetail(contract.getPtype(), contract.getTrans(), contract.getSh(), contract.getTcStatus(), contract.getSalesStatus());
            detailMap = new LinkedHashMap<>();
            detailMap.put(detail, contract.getBatchCount());
//            areaMap.put(area, detailMap);

            // 获取战区Map
            ((LinkedHashMap<String, Map>) zoneMap.get(zone)).put(area, detailMap);
//            areaMap = (LinkedHashMap<String, Map>) ((LinkedHashMap<String, Map>) zoneMap.get(zone)).get(area);
          }
          // 3-2战区不同：新增订单、新增区域、新增战区
          else {
            zone = contract.getZzone();
            area = contract.getAreaName();
//            detail = (contract.getTrans() == 1) ? sz : contract.getPtype();
            detail = this.generateDetail(contract.getPtype(), contract.getTrans(), contract.getSh(), contract.getTcStatus(), contract.getSalesStatus());
            detailMap = new LinkedHashMap<String, Integer>();
            areaMap = new LinkedHashMap<String, Map>();
            detailMap.put(detail, contract.getBatchCount());
            areaMap.put(area, detailMap);
            zoneMap.put(zone, areaMap);
          }
        }
      }

      data.put("total", totalSum);
      data.put("zone", zoneMap);
      System.out.println(JSON.toJSONString(data));
    }

    // 今天日期
    data.put("today", this.generateDateStr(day));

    // 获取完成量和任务量
    List<Integer> taskComp = this.sdContractMapperCustom.selectTaskAndComplete(this.generateYearMonth(day));
    // 完成量
    Integer complete = taskComp.get(0);
    // 任务量
    Integer task = taskComp.get(1);

    // 完成率
    int rate = 0;
    // 剩余量
    int last = 0;
    // 查无任务量，全部显示零
    if (null == task) {
      task = 0;
    }
    // 任务量大于零
    else {
      last = Math.abs(task - complete);
      rate = (int) (complete * 1.0 / task * 100);
    }

    Map<String, Integer> taskMap = new HashMap<>();
    taskMap.put("total", task);
    taskMap.put("last", last);
    taskMap.put("rate", rate);
    data.put("task", taskMap);

    return data;
  }


  /**
   * 生成车型（默认， 调上户车/调新车/样车/上装）
   *
   * @param ptype
   * @param trans
   * @param sh
   * @param tcStatus
   * @param salesStatus
   * @return
   */
  private String generateDetail(String ptype, Integer trans, Integer sh, Integer tcStatus, Integer salesStatus) {

    String sz = "上装";
    String tshc = "调上户车";
    String txc = "调新车";
    String yc = "样车";

    // 1、调上户车
    if (null != sh && sh == 1) {
      ptype = tshc;
    } else {
      // 2、调新车
      if (tcStatus == 1) {
        ptype = txc;
      }
      // 3、样车
      else if (salesStatus == 1) {
        ptype = yc;
      }
      // 上装
      else if (trans == 1) {
        ptype = sz;
      }
    }
    return ptype;
  }

  /**
   * 根据字符串生成yyyy年MM月dd日格式字符串
   *
   * @param day
   * @return
   */
  private String generateDateStr(String day) {
    String newDay = StringUtils.substring(day, 0, 4) + "年";
    newDay += StringUtils.substring(day, 4, 6) + "月";
    newDay += StringUtils.substring(day, 6, 8) + "日";
    return newDay;
  }

  /**
   * 根据字符串生成yyyy年MM月dd日格式字符串
   *
   * @param day
   * @return
   */
  private String generateTodayStr(String day) {
    String rung = "-";
    String newDay = StringUtils.substring(day, 0, 4) + rung;
    newDay += StringUtils.substring(day, 4, 6) + rung;
    newDay += StringUtils.substring(day, 6, 8);
    return newDay;
  }

  /**
   * 根据字符串生成yyyy-MM格式字符串
   *
   * @param day
   * @return
   */
  private String generateYearMonth(String day) {
    String rung = "-";
    String yearMonth = StringUtils.substring(day, 0, 4) + rung;
//    yearMonth += Integer.valueOf(StringUtils.substring(day, 4, 6));
    yearMonth += StringUtils.substring(day, 4, 6);
    return yearMonth;
  }

  /**
   * 新增合同投降
   *
   * @param surrenderCustom
   * @param appProcessCustom
   * @return
   */
  @Override
  public BaseResult createSurrender(SdSurrenderCustom surrenderCustom, SdAppProcessCustom appProcessCustom) {

    BaseResult br = new BaseResult();
    try {
      // 0、查询是否存在未删除得投降数据
      SdSurrenderCustom sdSurrenderCustom = this.sdSurrenderMapperCustom.selectByContractId(surrenderCustom.getContractId());

      if (null != sdSurrenderCustom) {
        br.setStatus(false);
        br.setMsg("投降数据已存在！");
        return br;
      }

      // 查询预收使用
      SdYssyCustom sdYssyCustom = this.sdYssyMapperCustom.selectYssyByContract(surrenderCustom.getContractId());
      // 定金
      surrenderCustom.setDeposit(sdYssyCustom.getMoney());
      // 预收使用id
      surrenderCustom.setYssyId(sdYssyCustom.getId());
      // 审批中
      surrenderCustom.setStatus(CodeUtil.ZERO);
      // 正常
      surrenderCustom.setDel(CodeUtil.ONE);
      // 审批阶段1
      surrenderCustom.setSpOrd(CodeUtil.ONE);

      surrenderCustom.setModel(PropUtil.getInt("img.model.surrender"));

      LogUtil.debug("投降Id：" + surrenderCustom.getId());
      // 查询审批阶段
      List<SdSpListCustom> sdSpList = this.sdSpListMapperCustom.selectSpModel(surrenderCustom.getModel());
      // 添加审批人
      surrenderCustom.setSpUid(sdSpList.get(0).getRoles());
      // 1、 新增投降数据
      this.sdSurrenderMapper.insert(surrenderCustom);

      // 2、修改合同主表（投降）标识
      SdContract sdContract = this.sdContractMapper.selectByPrimaryKey(surrenderCustom.getContractId());
      SdContract txContract = new SdContract();
      txContract.setId(sdContract.getId());
      txContract.setGiveup(CodeUtil.TWO);
      LogUtil.debug("合同主表：" + JSON.toJSONString(sdContract));
      LogUtil.debug("合同主表tx：" + JSON.toJSONString(txContract));
      this.sdContractMapper.updateByPrimaryKeySelective(txContract);

      this.createAppProcess(surrenderCustom, appProcessCustom.getSp1(), sdSpList.get(0));
      this.createAppProcess(surrenderCustom, appProcessCustom.getSp2(), sdSpList.get(1));
      this.createAppProcess(surrenderCustom, appProcessCustom.getSp3(), sdSpList.get(2));
      this.createAppProcess(surrenderCustom, appProcessCustom.getSp4(), sdSpList.get(3));
      this.createAppProcess(surrenderCustom, appProcessCustom.getSp5(), sdSpList.get(4));
      Map<String, Object> map = new HashMap<>();
      map.put("surrenderCustom", surrenderCustom);
      br.setData(map);
      return br;

    } catch (Exception e) {
      e.printStackTrace();
      br.setMsg(OaUtil.replaceBlank(e.getMessage()));
      br.setStatus(false);
    }
    return br;
  }

  /**
   * 新增审批阶段流程
   *
   * @param surrenderCustom 投降主表
   * @param spr             所选审批人
   * @param spList          审批流明细
   */
  private void createAppProcess(SdSurrenderCustom surrenderCustom, String[] spr, SdSpListCustom spList) {
    String appUid = String.join(",", spr);
//    SdSpListCustom spList = sdSpList.get(0);
    if (StringUtils.contains(spList.getRoles(), appUid)) {
      SdAppProcess appProcess = new SdAppProcess();
      appProcess.setSpId(surrenderCustom.getModel());
      appProcess.setFunId(surrenderCustom.getId());
      appProcess.setOrd(spList.getOrd());
      appProcess.setNextOrd(spList.getNext());
      appProcess.setAppUid(appUid);
      appProcess.setDel(CodeUtil.ONE);
      appProcess.setCreateUid(surrenderCustom.getProposer());
      appProcess.setCreateDate(surrenderCustom.getProposerDate());

      this.sdAppProcessMapper.insert(appProcess);
    }
  }

  /**
   * 查询投降列表
   *
   * @param contractCustom
   * @return
   */
  @Override
  public List<SdContractCustom> querySurrenderList(SdContractCustom contractCustom) {
//
//    contractCustom.getTypeId();
//    contractCustom.getRoles().getTxR();
    contractCustom.setStrUid(contractCustom.getRoles().getUid() + "");
    contractCustom.setRoleList(OaUtil.parseStringToList(contractCustom.getRoles().getTxR()));
    // 0：审批中
    if (contractCustom.getStatus() == CodeUtil.ZERO) {
      // 1、查自己
      contractCustom.getRoles().getUid();
      // 2、审他人

    } else if (contractCustom.getStatus() == CodeUtil.ONE) {
      // 1、查自己
      contractCustom.getRoles().getUid();
      // 2、审他人

    }
    // 1：已通过

//    List<SdContractCustom> sdContractCustoms = this.sdContractMapperCustom.selectSurrenderByParams(contractCustom);
//    LogUtil.debug("返回数据："+JSON.toJSONString(sdContractCustoms));

    // 如只查带我审批则需过滤所有待审
    if (contractCustom.getStatus() == CodeUtil.TWO) {
      contractCustom.setStatus(CodeUtil.ZERO);
      List<SdContractCustom> sdContractCustoms = this.sdContractMapperCustom.selectSurrenderByParams(contractCustom);
      List<SdContractCustom> contractList = new ArrayList<>();
      if (sdContractCustoms.size() > 0) {
        for (SdContractCustom contract : sdContractCustoms
        ) {
          LogUtil.debug("审批人s:" + contract.getSpUid());
          LogUtil.debug("登录人:" + contractCustom.getCreateUid());
          if (OaUtil.contains(contract.getSpUid(), contractCustom.getCreateUid() + "")) {
            contractList.add(contract);
          }
        }
      }
      return contractList;
    } else {
      List<SdContractCustom> sdContractCustoms = this.sdContractMapperCustom.selectSurrenderByParams(contractCustom);
      LogUtil.debug("返回数据：" + JSON.toJSONString(sdContractCustoms));
      return sdContractCustoms;
    }
  }

  @Override
  public BaseResult createSurrenderSp(SdAppProcessCustom appProcessCustom) {

    BaseResult br = new BaseResult();

    try {

      LogUtil.debug("审批条件：" + JSON.toJSONString(appProcessCustom));
      // 1、查询要提交的审批条目
      SdAppProcessCustom appProcess = this.sdAppProcessMapperCustom.selectByParam(appProcessCustom);
      LogUtil.debug("审批结果：" + JSON.toJSONString(appProcess));
      if (appProcess != null) {
        // 1、修改审批记录
        appProcess.setResult(appProcessCustom.getResult());
        appProcess.setRemark(appProcessCustom.getRemark());
        appProcess.setSpUid(appProcessCustom.getSpUid());
        appProcess.setSpDate(appProcessCustom.getSpDate());
        this.sdAppProcessMapper.updateByPrimaryKeySelective(appProcess);

        // 查询投降数据
        SdSurrenderCustom sdSurrenderCustom = this.sdSurrenderMapperCustom.selectById(appProcessCustom.getFunId());

        // 2、更新投降列表
        if (appProcess.getResult() == CodeUtil.ONE) {
          // 2-1、同意不是最后审批人，添加下级审批人
          if (appProcess.getNextOrd() != CodeUtil.ZERO) {

            appProcessCustom.setOrd(appProcessCustom.getOrd() + 1);
            SdAppProcessCustom processCustom = this.sdAppProcessMapperCustom.selectByParam(appProcessCustom);
            // 审批阶段
            sdSurrenderCustom.setSpOrd(processCustom.getOrd());
            // 审批人
            sdSurrenderCustom.setSpUid(processCustom.getAppUid());
            // 更新投降审批阶段和审批人
            this.sdSurrenderMapper.updateByPrimaryKeySelective(sdSurrenderCustom);
            // 查询合同主表
            SdContractCustom contractCustom = this.sdContractMapperCustom.selectContractById(sdSurrenderCustom.getContractId());
            // 状态为投降
//            contractCustom.setGiveup(CodeUtil.THREE);
//            this.sdContractMapper.updateByPrimaryKeySelective(contractCustom);

          }
          // 2-1、审批通过，扣除定金
          else {
            // 审批通过
            sdSurrenderCustom.setStatus(CodeUtil.ONE);
            // 审批阶段
            sdSurrenderCustom.setSpOrd(CodeUtil.ZERO);
            // 审批人
            sdSurrenderCustom.setSpUid("");
            // 通过时间
            sdSurrenderCustom.setAgreeDate(new Date());
            // 更新投降审批阶段和审批人
            this.sdSurrenderMapper.updateByPrimaryKeySelective(sdSurrenderCustom);

            // 查询合同主表
            SdContractCustom contract = this.sdContractMapperCustom.selectContractById(sdSurrenderCustom.getContractId());
            // 修改状态为投降
            contract.setGiveup(CodeUtil.THREE);
            // 不算任务完成，去掉合同年月
            contract.setYearMonth(null);
            // 调为样车
            contract.setSalesStatus(CodeUtil.ONE);
            this.sdContractMapper.updateByPrimaryKey(contract);

            // 查询合同明细表
            SdContractList sdContractList = this.sdContractListMapperCustom.selectContractListIdByContId(contract.getId());
            // 定金调为零
            sdContractList.setDj(new BigDecimal(CodeUtil.ZERO));
            // 调为样车
            sdContractList.setSalesStatus(CodeUtil.ONE);
            this.sdContractListMapper.updateByPrimaryKey(sdContractList);

            // 查询定金使用
            SdYssyCustom sdYssyCustom = this.sdYssyMapperCustom.selectYssyById(sdSurrenderCustom.getYssyId());
            // 状态改为删除
//            sdYssyCustom.setDel(CodeUtil.TWO);

            // 状态改为退回，挂起，已扣除 20230530
            sdYssyCustom.setStatus(CodeUtil.FOUR);
            sdYssyCustom.setStop(CodeUtil.TWO);
            sdYssyCustom.setYsStatus(CodeUtil.FOUR);
            sdYssyCustom.setUpdateUid(appProcessCustom.getSpUid());
            sdYssyCustom.setUpdateDate(appProcessCustom.getSpDate());

            sdYssyCustom.setRemark("投降扣款");
            this.sdYssyMapper.updateByPrimaryKey(sdYssyCustom);

            // 查询定金使用明细
            List<SdYssyList> sdYssyLists = this.sdYssyListMapperCustom.selectByYssyId(sdYssyCustom.getId());
            // 删除定金使用
            for (SdYssyList yssyList : sdYssyLists) {
              // 删除使用明细
//              yssyList.setDel(CodeUtil.TWO);

              // 扣除 20230530
              yssyList.setType1(CodeUtil.THREE);
              yssyList.setUpdateUid(appProcessCustom.getSpUid());
              yssyList.setUpdateDate(appProcessCustom.getSpDate());

              this.sdYssyListMapper.updateByPrimaryKey(yssyList);

              // 扣除预收主表中用到合同上的预收定金
              SdYsCustom sdYs = this.sdYsMapperCustom.selectById(yssyList.getYsId());
              // 扣除金额
              sdYs.setKcmoney(sdYs.getKcmoney().add(yssyList.getMoney()));

              // 操作人员
              sdYs.setUpdateUid(appProcessCustom.getSpUid());
              sdYs.setUpdateDate(appProcessCustom.getSpDate());

              this.sdYsMapper.updateByPrimaryKey(sdYs);
            }
          }
        }
        // 审批不过
        else {
          // 审批不过
          sdSurrenderCustom.setStatus(CodeUtil.TWO);
          // 审批阶段
          sdSurrenderCustom.setSpOrd(null);
          // 审批人
          sdSurrenderCustom.setSpUid(null);
          // 更新投降审批阶段和审批人
          this.sdSurrenderMapper.updateByPrimaryKey(sdSurrenderCustom);

          // 回复合同主表状态
          SdContractCustom contract = this.sdContractMapperCustom.selectContractById(sdSurrenderCustom.getContractId());
          // 正常
          contract.setGiveup(CodeUtil.ONE);
          this.sdContractMapper.updateByPrimaryKey(contract);
        }
      }
      br.setMsg(PropUtil.getString("M031"));
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }
    return br;
  }

  /**
   * 查询合同模板配置
   *
   * @param pid
   * @return
   */
  @Override
  public List<SdStModelCustom> queryStModel(int pid) {
    return null; //TODO:找不到方法231207
//    return this.sdStModelMapperCustom.selectStandard(pid);
  }

  /**
   * 复制合同生成新合同
   *
   * @param contractListCustom
   * @return
   */
  @Override
  public BaseResult createCopyHt(SdContractListCustom contractListCustom) {

    BaseResult br = new BaseResult();
    LogUtil.debug("合同id:" + contractListCustom.getContractId());
    SdContract sdContract = this.sdContractMapper.selectByPrimaryKey(contractListCustom.getContractId());
    SdContractList sdContractList = this.sdContractListMapperCustom.selectContractListIdByContId(contractListCustom.getContractId());
    if (sdContract == null || sdContract.getDel() == CodeUtil.IS_DEL || sdContractList == null) {
      br.setStatus(false);
      br.setMsg("原合同数据不存在！");
      return br;
    } else {
      SdContract newContract = new SdContract();
      // 车型
//      newContract.setTypeId(sdContract.getTypeId());
      // 状态
      newContract.setStatus(CodeUtil.ZERO);
//      newContract.
      // 销售区域
      newContract.setArea(sdContract.getArea());
      // 新旧
      newContract.setTrans(sdContract.getTrans());
      // 新旧系数
//      newContract.setTransNum(sdContract.getTransNum());
      // 销售方式
      newContract.setSalesType(sdContract.getSalesType());
      // 提成系数
//      newContract.setPriceNum(sdContract.getPriceNum());
      // 销售状态
      newContract.setSalesStatus(sdContract.getSalesStatus());
      // 调车状态
      newContract.setTcStatus(CodeUtil.ZERO);
      // 放弃状态
      newContract.setGiveup(CodeUtil.ONE);
      // 完成进度
      newContract.setDegree(CodeUtil.ZERO);
      // 入库状态
      newContract.setKuin(CodeUtil.ZERO);
      // 结算状态
      newContract.setJs(CodeUtil.ONE);
      // 出门证
      newContract.setCmz(CodeUtil.ONE);
      // 信息帖
      newContract.setXxt(CodeUtil.ZERO);
      // 删除状态
      newContract.setDel(CodeUtil.ONE);
      // 创建人
      newContract.setCreateUid(contractListCustom.getCreateUid());
      // 创建时间
      newContract.setCreateDate(contractListCustom.getCreateDate());
      // 父合同
      newContract.setParentht(sdContract.getContractNo());
      // 修改信息(提交时间)
      newContract.setUpdateDate(newContract.getCreateDate());
      newContract.setUpdateUid(newContract.getCreateUid());

      // 复制登记信息
      newContract.setDeji(sdContract.getDeji());

      // 新增合同主表
      this.sdContractMapper.insert(newContract);
      LogUtil.debug("合同主表复制完成。。。");

      // 设置批量信息 260523
      newContract.setBatchId(newContract.getId());
      newContract.setBatchFlag(CodeUtil.ONE);
      newContract.setBatchCount(1);
      this.sdContractMapper.updateByPrimaryKeySelective(newContract);

      // 新增合同明细表
      int contractListId = sdContractList.getId();
      sdContractList.setSerNum(this.generateNewSerNo(StringUtils.left(sdContractList.getSerNum(), 4)));
      sdContractList.setContractId(newContract.getId());
      sdContractList.setVersion(CodeUtil.ZERO);
      sdContractList.setTempVer(CodeUtil.ONE);
      // 审批中
      sdContractList.setStatus(CodeUtil.ZERO);
      // 定金
      sdContractList.setDj(contractListCustom.getDj());
      // 客户返利
      sdContractList.setKhfl(contractListCustom.getKhfl());
      // 个人返利
      sdContractList.setGrfl(contractListCustom.getGrfl());
      sdContractList.setCreateDate(contractListCustom.getCreateDate());
      sdContractList.setCreateUid(contractListCustom.getCreateUid());
      sdContractList.setSpLid(CodeUtil.ONE);
      sdContractList.setSpUid(CodeUtil.ZERO);
      sdContractList.setUpdateDate(contractListCustom.getCreateDate());
      sdContractList.setUpdateUid(contractListCustom.getCreateUid());
      LogUtil.debug("原明细Id：" + sdContractList.getId());

      // 重置签署状态
      sdContractList.setSignText(null);
      sdContractList.setSignStatus(null);
      sdContractList.setSignCount(null);
      sdContractList.setSignRemark(null);
      sdContractList.setSysbz(null);

      // 复制合同数量，暂时设置为1 260523
      sdContractList.setCount(CodeUtil.ONE);

      this.sdContractListMapper.insert(sdContractList);
      LogUtil.debug("新明细Id：" + sdContractList.getId());
      LogUtil.debug("合同明细复制完成。。。");

      // 合同备注信息
      SdXpbz xpbz = new SdXpbz();
      xpbz.setContListId(contractListId);
      xpbz.setVersion(CodeUtil.ONE);
      List<SdXpbz> sdXpbzs = this.sdXpbzMapperCustom.selectByContListAndVersion(xpbz);
      // 新增合同备注信息
      LogUtil.debug("选配数量:" + sdXpbzs.size());
      if (sdXpbzs.size() > 0) {
        for (SdXpbz sdXpbz : sdXpbzs) {
          sdXpbz.setContListId(sdContractList.getId());
          sdXpbz.setCreateDate(contractListCustom.getCreateDate());
          sdXpbz.setCreateUid(contractListCustom.getCreateUid());
          this.sdXpbzMapper.insert(sdXpbz);
        }
        LogUtil.debug("合同备注复制完成。。。");
      }

      // 查询合同图片
      List<SdImages> sdImages = this.sdImagesMapperCustom.selectByFunId(contractListCustom.getContractId());
      // 新增图片明细
      if (sdImages.size() > 0) {
        for (SdImages sdImage : sdImages) {
          sdImage.setFunId(newContract.getId());
          this.sdImagesMapper.insert(sdImage);
        }
        LogUtil.debug("合同图片复制完成。。。");
      }

      // 预收定金
      // 销售状态为：已定0，添加定金
      if (sdContractList.getSalesStatus() == CodeUtil.ZERO) {
        // 新增定金选项
        SdYssyCustom yssyCustom = new SdYssyCustom();
        yssyCustom.setYxdj(contractListCustom.getYxdj());
        yssyCustom.setDj(sdContractList.getDj());
        yssyCustom.setContractId(sdContractList.getContractId());
        yssyCustom.setCreateDate(sdContractList.getCreateDate());
        yssyCustom.setType(CodeUtil.ONE); // 1:原车定金
        yssyCustom.setStatus(CodeUtil.ONE); // 1:财务待审
        yssyCustom.setStop(CodeUtil.ONE); // 1:正常
        yssyCustom.setYsStatus(CodeUtil.ONE); // 1:未结算 20220114 add
        yssyCustom.setCreateUid(sdContractList.getCreateUid());
        try {
          br = this.createDj(yssyCustom);
        } catch (Exception e) {
          throw new RuntimeException(e);
        }
      }

      LogUtil.debug("复制合同成功");
      br.setMsg("复制合同成功");
      Map<String, Object> rs = new HashMap<>();
      rs.put("conListId", sdContractList.getId() + "");
      rs.put("contractId", newContract.getId() + "");
      br.setData(rs);
    }

    return br;
  }


  /**
   * 新建提车预约
   *
   * @param tcyyCustom
   * @return
   */
  @Override
  public BaseResult createTcyy(SdTcyyCustom tcyyCustom) {

    // TODO:111

    LogUtil.debug("预约：" + JSON.toJSONString(tcyyCustom));
    BaseResult br = new BaseResult();
    SdTcyyCustom sdTcyyCustom = this.sdTcyyMapperCustom.selectByContractId(tcyyCustom.getContractId());
    if (sdTcyyCustom != null) {
      br.setStatus(false);
      br.setMsg(PropUtil.getMsg("M100", "预约提车"));
      LogUtil.error(br.getMsg());
      return br;
    }

    // 查询挂车样式
    String gcys = this.sdContractListMapperCustom.selectGcys(tcyyCustom.getContractId());

    double rate = 1.0;

    if (StringUtils.contains(gcys, "新国标")) {
      rate = 1.5;
    }

    SdTcyyPlanCustom tcyyPlan = this.sdTcyyPlanMapperCustom.selectTcyyPlanCount(tcyyCustom.getTcrqStr());
    // 当天没有预约则新增
    if (tcyyPlan == null) {
      SdTcyyPlan sdTcyyPlan = new SdTcyyPlan();
      sdTcyyPlan.setYyPlan(rate);
      sdTcyyPlan.setCapacity(PropUtil.getDouble("contract.zp.duration.count"));
      sdTcyyPlan.setCreateDate(new Date());
      sdTcyyPlan.setDel(CodeUtil.ONE);
      sdTcyyPlan.setPlanDate(DateUtil.parseDate(tcyyCustom.getTcrqStr()));
      this.sdTcyyPlanMapper.insert(sdTcyyPlan);
    }
    // 不超总产能的0.5即可下预约
    else if (tcyyPlan.getCapacity() - tcyyPlan.getYyPlan() - rate >= -0.5) {
      tcyyPlan.setYyPlan(tcyyPlan.getYyPlan() + rate);
      this.sdTcyyPlanMapper.updateByPrimaryKey(tcyyPlan);
    } else {
      br.setStatus(false);
      br.setMsg(PropUtil.getMsg("M035"));
      LogUtil.error(br.getMsg());
      return br;
    }

    try {
      // 待受理
      tcyyCustom.setStatus(CodeUtil.ONE);
      tcyyCustom.setYyDate(DateUtil.parseDate(tcyyCustom.getTcrqStr()));
      tcyyCustom.setDel(CodeUtil.ONE);
      this.sdTcyyMapper.insert(tcyyCustom);
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }
    return br;
  }

  /**
   * 根据签署状态编号获得签署状态
   *
   * @param index
   * @return
   */
  private String getSignText(int index) {
    String[] statusArray = StringUtils.split("草稿,签署中,完成,撤销,xx,过期,xx,拒签", ",");
    return statusArray[index];
  }

  /**
   * 生成标准合同模板（用于签署）
   *
   * @param contract
   * @param conBg
   * @return
   */
  @Override
  public JSONObject createHtGlobalSign(SdContractListCustom contract, Map<String, Object> conBg) {
    this.revokeAndDelSign(contract);
    LogUtil.debug(">>>>>>>>>>>>>>>合同明细：" + JSONObject.toJSONString(contract));

    JSONObject message = new JSONObject();
    LogUtil.debug(">>>>>>>>>>>> 车型分类：" + contract.getPtype());
    try {
// TODO:上装模板放前面
      // (上装)旧车模板
      if (contract.getTrans() == CodeUtil.ONE) {
        HtTopsModel.build(contract, conBg);
        LogUtil.debug("旧车合同生成完毕！" + contract.getContractNo());
      }

      // 生成骨架车模板
      else if (contract.getPtype().equals("骨架车")) {
        HtGjModel.build(contract, conBg);
        LogUtil.debug("单车合同生成完毕！" + contract.getContractNo());
      }
      // 生成侧翻车模板
      else if (contract.getPtype().equals("侧翻自卸")) {
        HtCfModel.build(contract, conBg);
        LogUtil.debug("单车合同生成完毕！" + contract.getContractNo());
      }
      // 生成低平板车模板
      else if (contract.getPtype().equals("低平板")) {
        HtDpbModel.build(contract, conBg);
        LogUtil.debug("单车合同生成完毕！" + contract.getContractNo());
      }
      // 生成单车合同模板
      else if (StringUtils.contains(contract.getContractNo(), "D")) {
        HtDcModel.build(contract, conBg);
        LogUtil.debug("单车合同生成完毕！" + contract.getContractNo());
      }
      // 新车模板
      else if (contract.getTrans() == CodeUtil.ZERO) {
        HtGlobalModel.build(contract, conBg);
        LogUtil.debug("新车合同生成完毕！" + contract.getContractNo());
      }
//      // (上装)旧车模板
//      else if (contract.getTrans() == CodeUtil.ONE) {
//        HtTopsModel.build(contract, conBg);
//        LogUtil.debug("旧车合同生成完毕！" + contract.getContractNo());
//      }

      String version = "";
      // 超过版本1的合同号带版本
      if (contract.getVersion() > 1) {
        version = "_v" + contract.getVersion();
        contract.setContractNo(contract.getContractNo() + version);
      }
      // 对接签署接口并接受返回信息
      message = SendRequest.sendSign(contract);
      LogUtil.debug("整个签署返回数据：" + JSONObject.toJSONString(message));
      // 签署成功
      if (message.getInteger("code") == CodeUtil.ZERO) {
        SdContractSignLog sdContractSignLog = JSONObject.parseObject(String.valueOf(message), SdContractSignLog.class);
        sdContractSignLog.setContListId(contract.getId());
        sdContractSignLog.setVersion(contract.getVersion());
        sdContractSignLog.setCreateDate(new Date());
        // 创建人员
        sdContractSignLog.setCreateUid(contract.getCreateUid());
        sdContractSignLog.setSignStatus((sdContractSignLog.getSignStatus()));
        sdContractSignLog.setSignText(this.getSignText(sdContractSignLog.getSignStatus()));
        sdContractSignLog.setDel(CodeUtil.ONE);
        // 新增签署信息 240512add
        String[] lxrxx = contract.getLxrxx().split("-");
        sdContractSignLog.setSignName(lxrxx[0]);
        sdContractSignLog.setSignMobile(lxrxx[1]);
        sdContractSignLog.setSignCompany(contract.getSignType() == 1 ? contract.getCompanyName() : "个人");
        // 获取签署后的签署链接
        JSONObject signUrlObject = SendRequest.querySignUrl(sdContractSignLog.getSignFlowId(), sdContractSignLog.getSignMobile());
        if (signUrlObject.getInteger("code") == CodeUtil.ZERO) {
          JSONObject data = signUrlObject.getJSONObject("data");
          sdContractSignLog.setSignUrl(data.getString("shortUrl"));
        }

        LogUtil.debug("签署记录Model：" + JSONObject.toJSONString(sdContractSignLog));
        this.sdContractSignLogMapper.insert(sdContractSignLog);

        SdContractList sdContractList = this.getSdContractListMapper().selectByPrimaryKey(contract.getId());
        sdContractList.setSignStatus(sdContractSignLog.getSignStatus());
        sdContractList.setSignRemark(sdContractSignLog.getSignRemark());
        // 签署记录加1
        sdContractList.setSignCount(MathUtil.getInteger(sdContractList.getSignCount()) + 1);
        this.sdContractListMapper.updateByPrimaryKey(sdContractList);

      } else {
        SdContractList sdContractList = this.getSdContractListMapper().selectByPrimaryKey(contract.getId());
//        sdContractList.setSignStatus(sdContractSignLog.getSignStatus());
        sdContractList.setSignRemark(message.getString("data"));
        this.sdContractListMapper.updateByPrimaryKey(sdContractList);
      }
      return message;
    } catch (Exception e) {
      message.put("code", 1);
      message.put("data", e.getMessage());
      OaUtil.rollBack(e);
    }
    return message;
  }

  /**
   * 查询签署状态并更新
   */
  @Override
  public void updateSignStatus() {
    try {
      List<SdContractSignLogCustom> sdContractSignLogCustoms = this.sdContractSignLogMapperCustom.selectQuerySignStatus();
      for (SdContractSignLogCustom signLog : sdContractSignLogCustoms) {
        LogUtil.debug("待查询SignLog：" + JSONObject.toJSONString(signLog));
        LogUtil.debug("查询结果" + signLog.getContListId() + ">>" + JSONObject.toJSONString(SendRequest.querySignStatus(signLog.getSignFlowId())));
        JSONObject queryResult = SendRequest.querySignStatus(signLog.getSignFlowId());
        // 查询成功
        if (queryResult.getInteger("code") == CodeUtil.ZERO) {
          JSONObject data = queryResult.getJSONObject("data");
          // 若签署进度推进，则更新签署状态
          if (data.getInteger("signFlowStatus") > signLog.getSignStatus()) {
            signLog.setSignStatus(data.getInteger("signFlowStatus"));
            signLog.setSignText(this.getSignText(signLog.getSignStatus()));
            signLog.setSignRemark(data.getString("signFlowDescription"));
            signLog.setFinishTime(new Date(data.getLong("signFlowFinishTime")));
            signLog.setUpdateDate(new Date());
            // 1代表系统生成
            signLog.setUpdateUid(1);
            this.sdContractSignLogMapper.updateByPrimaryKey(signLog);

            SdContractList sdContractList = this.sdContractListMapper.selectByPrimaryKey(signLog.getContListId());
           /* sdContractList.setSignStatus(signLog.getSignStatus());
            sdContractList.setSignText(signLog.getSignText());
            sdContractList.setSignRemark(signLog.getSignRemark());*/


            // 更新合同起始日期(合同排产） 20251015 add
            /*sdContractList = calcContractDuration(sdContractList);

            this.sdContractListMapper.updateByPrimaryKey(sdContractList);*/

            // 更新合同起始日期(合同排产）批量 20260503 add
            List<SdContractListCustom> contractListCustoms = this.sdContractListMapperCustom.selectByBatchId(sdContractList.getContractId());
            for (SdContractListCustom contractListCustom : contractListCustoms
            ) {
              sdContractList = this.calcContractDuration(contractListCustom);

              sdContractList.setSignStatus(signLog.getSignStatus());
              sdContractList.setSignText(signLog.getSignText());
              sdContractList.setSignRemark(signLog.getSignRemark());

              this.sdContractListMapper.updateByPrimaryKey(sdContractList);
            }

            // 签署状态为通过记录一次签署次数
            if (data.getInteger("signFlowStatus") == CodeUtil.TWO) {

              sdContractList.setSignCount(MathUtil.getInteger(sdContractList.getSignCount()) + 1);
              // 下载签署文件
              JSONObject downloadData = SendRequest.getDownload(signLog.getSignFlowId());
              if (downloadData.getInteger("code") == CodeUtil.ONE) {
                LogUtil.error(downloadData.getString("data") + DateUtil.formatDateTime());
              }
            }

          }
        } else {
          LogUtil.error("查询签署状态失败！" + DateUtil.formatDateTime());
        }
      }
    } catch (Exception e) {
      LogUtil.error("查询签署状态并更新异常：" + OaUtil.rollBack(e));
    }
  }


  /**
   * 跳过E签宝签署
   *
   * @param sdContractListCustom
   * @return BaseResult
   */
  public BaseResult jumpESign(SdContractListCustom sdContractListCustom) {
    BaseResult br = new BaseResult();
    SdContractList sdContractList = this.sdContractListMapper.selectByPrimaryKey(sdContractListCustom.getId());
    if (null != sdContractList.getSignStatus() && sdContractList.getSignStatus() == CodeUtil.TWO) {
      br.setStatus(false);
      br.setMsg("E签宝已完成签署，无需重复提交！");
    } else {
      /*sdContractList.setSignStatus(CodeUtil.TWO);
      sdContractList.setSignText("不签E签宝");
      sdContractList.setSignRemark(sdContractListCustom.getUpdateUser()+ DateUtil.formatDate());*/

      // 更新合同起始日期
     /* sdContractList = this.calcContractDuration(sdContractList);
      this.sdContractListMapper.updateByPrimaryKey(sdContractList);*/
      // 批量更新合同起始日期
      List<SdContractListCustom> contractListCustoms = this.sdContractListMapperCustom.selectByBatchId(sdContractList.getContractId());
      for (SdContractListCustom contractListCustom : contractListCustoms
      ) {
        sdContractList = this.calcContractDuration(contractListCustom);

        sdContractList.setSignStatus(CodeUtil.TWO);
        sdContractList.setSignText("不签E签宝");
        sdContractList.setSignRemark(sdContractListCustom.getUpdateUser() + DateUtil.formatDate());

        this.sdContractListMapper.updateByPrimaryKey(sdContractList);
      }


      SdContractSignLogCustom signLog = new SdContractSignLogCustom();
      signLog.setContListId(sdContractList.getId());
      signLog.setSignStatus(sdContractList.getSignStatus());
      signLog.setSignText(sdContractList.getSignText());
      signLog.setSignRemark(sdContractList.getSignRemark());
      signLog.setUpdateUid(sdContractListCustom.getUpdateUid());
      signLog.setUpdateDate(new Date());
      // 更新签署记录
      this.sdContractSignLogMapperCustom.updateSdContractSignLogByContListId(signLog);
    }
    return br;
  }


  /**
   * 更新合同工期
   */
  public SdContractList calcContractDuration(SdContractList sdContractList) {

    // 读取工期
    int duration = PropUtil.getInt("contract.duration.day");
    // 读取产能（0.5算在当天完成）
    double count = PropUtil.getDouble("contract.duration.count") + 0.5;

    // 当前日期
    LocalDate localDate = LocalDate.now();

    // 20260520 合同起始日期按照E签宝签署完毕的日期
    sdContractList.setHtrq(new Date());


    LogUtil.debug("当前日期：" + localDate);

    // 加上工期
    localDate = localDate.plusDays(duration);
    LogUtil.debug("计算出车：" + localDate);

    // 约定出车日期
    String ydCcrq = DateUtil.formatDate(sdContractList.getCcrq());
    // 比对业务员填写日期与计算出车日期大小
    if (ydCcrq.compareTo(localDate.toString()) > 0) {
      localDate = LocalDate.parse(ydCcrq);
    }

    // 计算出车日期
    Date ccrq = new Date();

    // 查询当前合同对应的rate
    int curRate = this.sdContractMapperCustom.selectContRate(sdContractList.getContractId());

    while (true) {

      Integer dayCount = this.sdContractMapperCustom.selectContDayCount(localDate.toString());
      dayCount = (dayCount == null) ? 0 : dayCount;
      LogUtil.debug("查询localDate.toString()已存排产的车数量：" + dayCount);

      if ((dayCount + curRate) <= count) {
        sdContractList.setCcrq(DateUtil.parseDate(localDate.toString()));
        LogUtil.debug("第N次出车日期:" + sdContractList.getCcrq());
        break;
      } else {
        localDate = localDate.plusDays(1);
      }
    }

    LogUtil.debug(JSONObject.toJSONString(sdContractList));
    return sdContractList;
  }

  /**
   * 撤销并删除签署
   *
   * @param contractList
   */
  private void revokeAndDelSign(SdContractListCustom contractList) {
    List<SdContractSignLogCustom> sdContractSignLogList = this.sdContractSignLogMapperCustom.selectByConListId(contractList.getId());
    for (SdContractSignLogCustom signLog : sdContractSignLogList
    ) {
      signLog.setDel(CodeUtil.TWO);
      signLog.setUpdateDate(new Date());
      signLog.setUpdateUid(contractList.getCreateUid());

      // 若签署状态为1即签署中时，撤销正在签署的状态。
      if (signLog.getSignStatus() == CodeUtil.ONE) {
        JSONObject jsonObject = SendRequest.revokeSign(signLog.getSignFlowId(), "重新发起签署。");
        if (jsonObject.getInteger("code") == CodeUtil.ZERO) {
          signLog.setSysbz("撤销签署成功");
        } else {
          signLog.setSysbz("撤销签署失败");
        }
      }
      this.sdContractSignLogMapper.updateByPrimaryKey(signLog);
    }
  }

  /**
   * 创建派工单
   *
   * @param contractDispatch
   * @return
   */
  @Override
  public BaseResult createDispatch(SdContractDispatchCustom contractDispatch) {
    BaseResult br = new BaseResult();
    // 查询是否存在合同号对应的派工单
    try {
      // 1、查询是否存在改合同对应的派工单
      SdContractDispatchCustom contractDispatchCustom = this.sdContractDispatchMapperCustom.selectByContractId(contractDispatch.getConId());
      if (contractDispatchCustom == null) {
        contractDispatch.setDel(CodeUtil.ONE);
        // 待审
        contractDispatch.setStatus(CodeUtil.ONE);
        // 2、新增派工单
        this.sdContractDispatchMapper.insert(contractDispatch);
        br.setPid(contractDispatch.getConId());
       /* // 3、查询合同主表
          SdContract contract = this.sdContractMapper.selectByPrimaryKey(contractDispatch.getConId());
          if (contract != null) {
            // 派工完成
            contract.setStatus(SdContractCustom.PGWC);
            // 派工人
            contract.setPushUid(contractDispatch.getZdr());
            // 派工日期
            contract.setPushDate(contractDispatch.getZdDate());
            // 生成生产号
            contract.setProdNo(this.generateProdNo(contract));
            // 4、更新合同派工状态
            this.sdContractMapper.updateByPrimaryKey(contract);
        }
        // 5、抛出数据异常
        else {
          throw new RuntimeException("合同主表数据丢失！");
        }*/
      } else {
        br.setStatus(false);
        br.setMsg(PropUtil.getMsg("M100", "派工单"));
      }
    } catch (Exception e) {
      OaUtil.rollBack(e);
      br.setStatus(false);
      br.setMsg(e.getMessage());
    }
    return br;
  }

  @Override
  public BaseResult updateDispatch(SdContractDispatchCustom contractDispatch) {
    BaseResult br = new BaseResult();
    SdContractDispatchCustom dispatchCustom = this.sdContractDispatchMapperCustom.selectByPrimaryKey(contractDispatch.getId());

    if (dispatchCustom != null) {
      contractDispatch.setStatus(CodeUtil.ONE);
      contractDispatch.setDel(CodeUtil.ONE);
      this.sdContractDispatchMapper.updateByPrimaryKey(contractDispatch);
      br.setPid(contractDispatch.getId());
    } else {
      br.setStatus(false);
      br.setMsg("原数据不存在");
    }
    return br;
  }


  @Override
  public BaseResult createDispatchSp(SdContractDispatch sdContractDispatch) {
    BaseResult br = new BaseResult();
    try {
//      // 1、新增审批意见
//      this.getSdContractDisSpMapper().insert(sdContractDisSp);
//      br.setPid(sdContractDisSp.getId());

      if (sdContractDispatch.getStatus() >= CodeUtil.TWO) {

        // 2、更新派工单状态
        SdContractDispatch sdContractDispatch1 = this.sdContractDispatchMapper.selectByPrimaryKey(sdContractDispatch.getId());

        // 根据派工单状态判断：status：2 待审暂存 3：通过
        if (sdContractDispatch1 != null) {

          sdContractDispatch.setDel(CodeUtil.ONE);
          sdContractDispatch.setZdr(sdContractDispatch1.getZdr());
          sdContractDispatch.setZdDate(sdContractDispatch1.getZdDate());
          this.sdContractDispatchMapper.updateByPrimaryKey(sdContractDispatch);

          // 判断审核通过
          if (sdContractDispatch.getStatus() == CodeUtil.THREE) {
            // 3、查询合同主表
            SdContract contract = this.sdContractMapper.selectByPrimaryKey(sdContractDispatch.getConId());
            if (contract != null) {
              // 派工完成
              contract.setStatus(SdContractCustom.PGWC);
              // 派工人
              contract.setPushUid(sdContractDispatch.getZdr());
              // 派工日期
              contract.setPushDate(sdContractDispatch.getFhDate());
              // 生成生产号
              contract.setProdNo(this.generateProdNo(contract));
              // 4、更新合同派工状态
              this.sdContractMapper.updateByPrimaryKey(contract);

              // 6、若为批量单，则子合同复制主合同信息
              if (contract.getBatchFlag() == CodeUtil.ONE && contract.getBatchCount() > 1) {
                br = this.createMainToChildrenContract(contract);
              }
            }
            // 5、抛出数据异常
            else {
              throw new RuntimeException("合同主表数据丢失！");
            }
          }

        } else {
          throw new RuntimeException("派工单数据丢失！");
        }
      } else {
        throw new RuntimeException("派工单数据状态错误！");
      }
    } catch (Exception e) {
      OaUtil.rollBack(e);
      e.printStackTrace();
      br.setMsg(e.getMessage() + "--" + e.toString() + ">>>审批失败！");
      br.setStatus(false);
    }

    return br;
  }

  private BaseResult createMainToChildrenContract(SdContract contract) {
    BaseResult br = new BaseResult();


    // 1、查询主合同明细表
    SdContractList contractList = this.sdContractListMapperCustom.selectContractListIdByContId(contract.getId());
    // 2、查询公告信息
    SdGgxxCustom sdGgxxCustom = this.sdGgxxMapperCustom.selectByContListId(contractList.getId());
    boolean ggFlag = sdGgxxCustom != null;


    // 查询批量单中的总合同数量
    List<SdContract> sdContractLists = this.sdContractMapperCustom.selectChildrenByBatchId(contract.getId());

    if (sdContractLists.size() < 1) {
      br.setStatus(false);
      br.setMsg("原合同数据不存在！");
      throw new RuntimeException(br.getMsg());
    }

    for (SdContract sdContract : sdContractLists
    ) {

      SdContractList sdContractList = this.sdContractListMapperCustom.selectContractListIdByContId(sdContract.getId());
      if (sdContract == null || sdContract.getDel() == CodeUtil.IS_DEL || contractList == null) {
        br.setStatus(false);
        br.setMsg("原合同数据不存在！");
        return br;
      } else {

        // 1-1：修改主表
        SdContract newContract = new SdContract();
        BeanUtils.copyProperties(contract, newContract);
        newContract.setId(sdContract.getId());
        newContract.setContractNo(sdContract.getContractNo());
        newContract.setProdNo(this.generateProdNo(newContract));
//        newContract.setBatchId(sdContract.getBatchId());
        newContract.setBatchFlag(sdContract.getBatchFlag());
        newContract.setBatchCount(sdContract.getBatchCount());
        newContract.setCreateDate(sdContract.getCreateDate());
        this.sdContractMapper.updateByPrimaryKey(newContract);
        LogUtil.debug(sdContract.getContractNo() + ":合同主表复制完成。。。");


        // 1-2:新增合同明细表
        SdContractList newContractList = new SdContractList();
        BeanUtils.copyProperties(contractList, newContractList);
        newContractList.setId(sdContractList.getId());
        newContractList.setContractId(sdContract.getId());
        newContractList.setSerNum(sdContractList.getSerNum());
        newContractList.setHtrq(sdContractList.getHtrq());
        newContractList.setCcrq(sdContractList.getCcrq());
        // 261027 add
        newContractList.setCount(CodeUtil.ONE);

        newContractList.setCreateDate(sdContractList.getCreateDate());
        this.sdContractListMapper.updateByPrimaryKey(newContractList);
        LogUtil.debug("合同明细复制完成。。。");

        // 合同备注信息
        List<SdXpbz> sdXpbzList = this.sdXpbzMapperCustom.selectByContListId(contractList.getId());
        // 新增合同备注信息
        LogUtil.debug("选配数量:" + sdXpbzList.size());
        if (sdXpbzList.size() > 0) {
          for (SdXpbz sdXpbz : sdXpbzList) {
            sdXpbz.setContListId(newContractList.getId());
            this.sdXpbzMapper.insert(sdXpbz);
          }
          LogUtil.debug("合同备注复制完成。。。");
        }

        // 查询合同图片
        List<SdImages> sdImages = this.sdImagesMapperCustom.selectByFunId(contract.getId());
        // 新增图片明细
        if (sdImages.size() > 0) {
          for (SdImages sdImage : sdImages) {
            sdImage.setFunId(newContract.getId());
            this.sdImagesMapper.insert(sdImage);
          }
        }

        // 如果有公告信息，则复制
        if (ggFlag) {
          sdGgxxCustom.setContListId(newContractList.getId());
          // 清空vin
          sdGgxxCustom.setVin(null);
          this.sdGgxxMapper.insert(sdGgxxCustom);
        }



        // 预收定金
        // 销售状态为：已定0，添加定金
/*          if (contractList.getSalesStatus() == CodeUtil.ZERO) {
          // 新增定金选项
          SdYssyCustom yssyCustom = new SdYssyCustom();
          yssyCustom.setYxdj(contractListCustom.getYxdj());
          yssyCustom.setDj(sdContractList.getDj());
          yssyCustom.setContractId(sdContractList.getContractId());
          yssyCustom.setCreateDate(sdContractList.getCreateDate());
          yssyCustom.setType(CodeUtil.ONE); // 1:原车定金
          yssyCustom.setStatus(CodeUtil.ONE); // 1:财务待审
          yssyCustom.setStop(CodeUtil.ONE); // 1:正常
          yssyCustom.setYsStatus(CodeUtil.ONE); // 1:未结算 20220114 add
          yssyCustom.setCreateUid(sdContractList.getCreateUid());
          try {
            br = this.createDj(yssyCustom);
          } catch (Exception e) {
            throw new RuntimeException(e);
          }
        }*/

        LogUtil.debug("复制合同成功");
        br.setMsg("复制合同成功");
      }
    }

    return br;
  }

  @Override
  public List<SdContractDisSpCustom> getDispatchSpList(Integer disId) {
    return this.sdContractDisSpMapperCustom.selectByDispId(disId);
  }

  /**
   * @return java.lang.String
   * @Author ZhangLong
   * @Description 生成生产编号
   * @Date 2024/4/10 14:11
   * @Param [contract]
   **/
  private String generateProdNo(SdContract contract) {
    String newProdNo = "";
    // 获取系统中最大的生产号
    String currentMaxProdNo = this.getSdContractMapperCustom().selectMaxProdNo(contract.getId());
    if (currentMaxProdNo == null) {
      SdCarType sdCarType = this.getSdCarTypeMapper().selectByPrimaryKey(contract.getTypeId());
      // 格式为19T0001
      newProdNo = DateUtil.formatShortYear() + sdCarType.getTypeNo() + "0001";
    } else {
      Integer curNo = Integer.valueOf(StringUtils.substring(currentMaxProdNo, 3));
      String last = "";
      if (curNo < 9999) {
        // 补齐4位数
        last = StringUtils.leftPad(String.valueOf(++curNo), 4, "0");
      } else {
        // 默认当前位
        last = String.valueOf(++curNo);
      }
      newProdNo = StringUtils.left(currentMaxProdNo, 3) + last;
      LogUtil.debug("last:" + last);
      LogUtil.debug("newProdNo:" + newProdNo);
    }
    return newProdNo;
  }

  /**
   * @return com.zhl.oa.model.SdContractDispatchCustom
   * @Author ZhangLong
   * @Description 查询派工单明细
   * @Date 2024/4/9 15:54
   * @Param [contractId]
   **/
  @Override
  public SdContractDispatchCustom queryDispatchDetails(int contractId) {
    return this.sdContractDispatchMapperCustom.selectDispatcheByconId(contractId);
  }

  /**
   * 根据批量单id查询合同号
   *
   * @param batchId
   * @return
   */
  @Override
  public List<String> queryContractNoByBatchId(int batchId) {
//    List<String> contractNos = this.sdContractMapperCustom.selectContractNoByBatchId(batchId);
    return this.sdContractMapperCustom.selectContractNoByBatchId(batchId);
  }

  /**
   * 变更客户主表信息
   *
   * @param tel
   * @return
   */
  @Override
  public boolean updateTel(Tel tel) {
    Tel tel1 = this.telMapper.selectByPrimaryKey(tel.getOrd());
    boolean flag = false;
    if (tel1 != null) {
      int i = this.telMapper.updateByPrimaryKeySelective(tel);
      if (i > 0) {
        flag = true;
      }
    }
    return flag;
  }

  /**
   * 根据合同备注内容查询合同列表
   *
   * @param contractListCustom
   * @return
   */
  @Override
  public List<Map<String, Object>> getContractByParams(SdContractListCustom contractListCustom) {

    List<Map<String, Object>> contractList = this.sdContractListMapperCustom.selectConRemarks(contractListCustom);
    return contractList;
  }

  /**
   * 新增外贸车架号
   *
   * @param ggxxCustom
   * @return
   */
  @Override
  public BaseResult createWmVin(SdGgxxCustom ggxxCustom) {

    BaseResult bs = new BaseResult();
    SdGgxxCustom sdGgxxCustom = this.sdGgxxMapperCustom.selectByContListId(ggxxCustom.getContListId());
    if (sdGgxxCustom == null) {
      this.sdGgxxMapper.insert(ggxxCustom);
    } else {
      bs.setStatus(false);
      bs.setMsg("该车的vin已存在：" + ggxxCustom.getVin());
    }
    return bs;
  }

  /**
   * 根据合同id查询包含的子合同
   * @param batchId
   * @return
   */
  @Override
  public List<SdContractCustom> getBatchContract(int batchId) {
    return this.sdContractMapperCustom.selectBatchContract(batchId);
  }

  @Override
  public void CalcSpTime() {

    List<Map> bgList = this.getSdContractMapperCustom().selectContractBgList();

    LogUtil.debug("总列表明细："+JSONObject.toJSONString(bgList));

    ArrayList<Map<String, Object>> htList = new ArrayList<>();

    for (Map map : bgList
      ) {

      LogUtil.debug("合同明细："+JSONObject.toJSONString(map));
      // 发起日期
      Date sqDate = DateUtil.parseDateTime(map.get("sqdate").toString());
      // 通过日期
      Date tgDate = DateUtil.parseDateTime(map.get("tgdate").toString());

      Map<String, Object> d = new HashMap<>();
      d.put("begin", sqDate);
      d.put("end", tgDate);
      d.put("ord", map.get("lid"));

      List<Map> details = this.getSdContractMapperCustom().selectSpList(d);
      LogUtil.debug("审批明细："+JSONObject.toJSONString(details));

      Date begin = sqDate;

      for (Map c : details
        ) {
        Date end = DateUtil.parseDateTime(c.get("date").toString());
        String dateDiffExactHours = getDateDiffExactHours(begin, end);
        HashMap newMap = new HashMap();
        newMap.put("conNo", map.get("contract_no"));
        newMap.put("area", map.get("sort1"));
        newMap.put("version", map.get("version"));
        newMap.put("fqr", map.get("fqr"));
        newMap.put("sp_user", c.get("sp_user"));
        newMap.put("spTime", dateDiffExactHours);

        htList.add(newMap);
        begin = end;
        LogUtil.debug("新审批信息："+JSONObject.toJSONString(newMap));
      }
    }

    LogUtil.debug("统计后的审批时间："+JSONObject.toJSONString(htList));

    ConSpTimePoiExcel.generateExcel(htList);

    // 2. 生成Excel Workbook
    Workbook workbook = ConSpTimePoiExcel.generateExcel(htList);

    String time = (new SimpleDateFormat("yyyyMMddHHmm")).format(new Date());

    // 3. 示例：输出到本地文件（你可自行改为输出流、上传OSS等）
    try (FileOutputStream fos = new FileOutputStream("D:/系统数据导出/业务数据导出"+time+".xlsx")) {
      workbook.write(fos);
      System.out.println("Excel文件已生成，路径：D:/系统数据导出/业务数据导出.xlsx");
    } catch (Exception e) {
      e.printStackTrace();
    }

  }

  /**
   * 计算两个Date相差精确小时（保留小数，如2.5小时）
   * @param begin 开始时间
   * @param end 结束时间
   * @return 精确小时数
   */
  public static String getDateDiffExactHours(Date begin, Date end) {
    if (begin == null || end == null) {
      return 0+"";
    }
    // Date 转 LocalDateTime
    LocalDateTime start = begin.toInstant().atZone(ZoneId.systemDefault()).toLocalDateTime();
    LocalDateTime finish = end.toInstant().atZone(ZoneId.systemDefault()).toLocalDateTime();

    Duration duration = Duration.between(start, finish);
    // 总分钟 ÷ 60 = 带小数小时
    return  String.format("%.2f", duration.toMinutes() / 60.0);
  }

  public static void main(String[] args) {
    ContractServiceImpl contractService = new ContractServiceImpl();
    System.out.println(contractService.calcDeliveryDate());
  }

  public String calcDeliveryDate() {

    // 读取工期
    int duration = PropUtil.getInt("contract.duration.day");
    // 读取产能（0.5算在当天完成）
    double count = PropUtil.getDouble("contract.duration.count") + 0.5;
    // 预留产能
    double yLcount = PropUtil.getDouble("contract.duration.count.yuliu");

    // 若为公司样车同国内排产计划，不预留产能
//    yLcount = PropUtil.getInt("contract.duration.count.yl.company") == sdContractList.getCompany() ? 0 : yLcount;
    yLcount = 0;

    // 当前日期
    LocalDate localDate = LocalDate.now();
//    sdContractList.setHtrq(new Date());
    LogUtil.debug("当前日期："+localDate);

    // 加上工期
    localDate = localDate.plusDays(duration);
    LogUtil.debug("计算出车："+localDate);

    // 约定出车日期
//    String ydCcrq = DateUtil.formatDate(sdContractList.getCcrq());
    // 比对业务员填写日期与计算出车日期大小
//    if (ydCcrq.compareTo(localDate.toString()) > 0) {
//      localDate = LocalDate.parse(ydCcrq);
//    }


    // 计算出车日期
//    Date ccrq = new Date();

    // 查询当前合同对应的rate
//    int curRate = this.sdContractMapperCustom.selectContRate(sdContractList.getContractId());
    int curRate = 1;

    // 需要预留的客户
//    yLcount = PropUtil.getInt("contract.duration.count.yl.company") == sdContractList.getCompany() ? 0 : yLcount;
    yLcount = 0;


    while (true) {

      // 已下合同所占产能数量
      Integer dayCount = this.sdContractMapperCustom.selectContDayCount(localDate.toString());
      dayCount = (dayCount == null) ? 0 : dayCount;
      LogUtil.debug("查询localDate.toString()已存排产的车数量："+dayCount);

      // 比对所占产能+所需产能与总产能与预留产能之和作比较
      if ((dayCount + curRate) <= (count - yLcount)) {
//        sdContractList.setCcrq(DateUtil.parseDate(localDate.toString()));

        return localDate.toString();

      }
      else {
        localDate = localDate.plusDays(1);
      }
    }
  }

  @Override
  public List<SdContractListCustom> calcDeliveryDates() {
    // 3. 生成工期-工期加5天的完整日期范围
    LocalDate dateLocal = LocalDate.now();
    LocalDate dateBegin = dateLocal.plusDays(PropUtil.getInt("contract.duration.day"));
    String ccrq = dateBegin.format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
    List<SdContractListCustom> listCustoms = this.sdContractListMapperCustom.selectRateByCcrq(ccrq);
    LogUtil.debug("获取的工期："+ com.alibaba.fastjson2.JSONObject.toJSONString(listCustoms));
    return CalcDeliveryDate.getDeleveryDates(listCustoms, dateBegin, dateBegin.plusDays(PropUtil.getInt("contract.chakan.day")));
  }

  @Override
  public Map<String, Object> queryForInvoice(int conLid) {
    Map<String, Object> contractMap = this.sdContractListMapperCustom.selectForInvoice(conLid);
    if (contractMap == null) {
      contractMap = new HashMap<>();
      contractMap.put("msg", "查无资料！");
    }
    else {
      if (contractMap.get("invoice") != null) {
        if (contractMap.get("invoice").toString().equals("0")) {
          contractMap.put("msg", "开票流程审批中，请勿重新提交！");
        }
      }
    }
    return contractMap;
  }

  @Override
  public BaseResult createInvoiceApply(InvoiceApplyCustom invoiceApply) {
    BaseResult br = new BaseResult();

    // 更新合同主表
    SdContract sdContract = this.sdContractMapper.selectByPrimaryKey(invoiceApply.getContractId());
    if (sdContract != null) {
      sdContract.setInvoice(CodeUtil.ZERO);
      this.sdContractMapper.updateByPrimaryKeySelective(sdContract);
    }
    else {
      br.setStatus(false);
      br.setMsg("合同主表数据丢失！");
    }

    // 查询审批
    SdSpListCustom spListCustom = new SdSpListCustom();
    spListCustom.setSpId(invoiceApplyModel);
    spListCustom.setOrd(CodeUtil.ONE);
    SdSpListCustom spListCustom1 = this.sdSpListMapperCustom.selectBySpAndOrd(spListCustom);
    if (spListCustom1 == null) {
      br.setStatus(false);
      br.setMsg("开票流程查询失败！");
    }
    else {
      // 当前审批人和审批阶段
      invoiceApply.setCheckUsers(spListCustom1.getRoles());
      invoiceApply.setStep(spListCustom1.getOrd());

      // 1、新增申请
      invoiceApply.setStatus(CodeUtil.ZERO);
      invoiceApply.setTempVersion(CodeUtil.ONE);
      invoiceApply.setDel(CodeUtil.ONE);
      invoiceApply.setCreateDate(new Date());
      if(invoiceApply.getNature() == 1) {
        invoiceApply.setDeposit(null);
        invoiceApply.setBeforeRemark(null);
      }

      this.invoiceApplyMapper.insert(invoiceApply);
      br.setPid(invoiceApply.getId());
    }

    return br;
  }

  @Override
  public Map<String, Object> queryInvoice(int id) {
    Map<String, Object> dataModel = new HashMap<>();
    InvoiceApplyCustom invoiceApplyCustom = this.invoiceApplyMapperCustom.selectInvoiceById(id);
    if (invoiceApplyCustom == null) {
      dataModel.put("msg", "开票申请数据丢失！");
    }
    else {
//      invoiceApplyCustom.setIdStr(AesCbcUtil.encrypt(invoiceApplyCustom.getId()));
//      invoiceApplyCustom.setId(null);
      dataModel.put("invoiceApply", invoiceApplyCustom);
      // 1、查询审批记录
      InvoiceApplySpCustom invoiceApplySpCustom = new InvoiceApplySpCustom();
      invoiceApplySpCustom.setInvoiceApplyId(invoiceApplyCustom.getId());
      invoiceApplySpCustom.setSpId(invoiceApplyModel);
      dataModel.put("spList", this.invoiceApplySpMapperCustom.selectSpList(invoiceApplySpCustom));
    }
    return dataModel;
  }

  @Override
  public List<InvoiceApplyCustom> queryInvoiceList(InvoiceApplyCustom invoiceApply) {
    return this.invoiceApplyMapperCustom.selectInvoiceList(invoiceApply);
  }

  @Override
  public BaseResult createInvoiceCheck(InvoiceApplySpCustom invoiceApplySpCustom) throws Exception {
    InvoiceApplyCustom invoiceApply = this.invoiceApplyMapperCustom.selectInvoiceById(invoiceApplySpCustom.getInvoiceApplyId());
    BaseResult br = new BaseResult();
    if (invoiceApply == null) {
      br.setStatus(false);
      br.setMsg("开票申请主表丢失！");
    }
    else {
      // 1、新增审批结果
      invoiceApplySpCustom.setDel(CodeUtil.ONE);
      // 获取当前审批版本
      invoiceApplySpCustom.setVersion(invoiceApply.getTempVersion());
      // 审批阶段
      invoiceApplySpCustom.setStep(invoiceApply.getStep());
      // 审批时间
      invoiceApplySpCustom.setCheckDate(new Date());
      // 审批用时：1：第一次审批，提交时间-发起时间；2：后续审批，提交时间-上次审批时间
      invoiceApplySpCustom.setApprovalDuration(this.calcApprovalDuration(invoiceApplySpCustom, invoiceApply.getCreateDate(), invoiceApply.getUpdateDate()));
      this.invoiceApplySpMapper.insert(invoiceApplySpCustom);

      // 2、根据审批结果更新申请主表数据
      if (invoiceApplySpCustom.getResult() == 1) {

        SdSpListCustom spListCustom = new SdSpListCustom();
        spListCustom.setSpId(invoiceApplyModel);
        spListCustom.setOrd(invoiceApply.getStep());
        SdSpListCustom currentSPList = this.sdSpListMapperCustom.selectBySpAndOrd(spListCustom);

        // 2-1、审批通过
        // 如果当前审批阶段为1销售助理审批，若正常开票，下一步到客服，否则到销售总监
        if (invoiceApply.getNature() == 1 && invoiceApply.getStep() == 1) {
          // 下一级
          spListCustom.setOrd(currentSPList.getNext());
          currentSPList = this.sdSpListMapperCustom.selectBySpAndOrd(spListCustom);
          // 再下一级
          spListCustom.setOrd(currentSPList.getNext());
          currentSPList = this.sdSpListMapperCustom.selectBySpAndOrd(spListCustom);

          invoiceApply.setStep(currentSPList.getOrd());
          invoiceApply.setCheckUsers(currentSPList.getRoles());
        }
        else {
          // 流程还没完成
          if (currentSPList.getNext() > 0) {
            spListCustom.setOrd(currentSPList.getNext());
            SdSpListCustom nextSPList = this.sdSpListMapperCustom.selectBySpAndOrd(spListCustom);

            // 下级审批阶段
            invoiceApply.setStep(nextSPList.getOrd());
            // 下级审批人
            invoiceApply.setCheckUsers(nextSPList.getRoles());
          }
          // 流程审批完成
          else {
            // 下级审批阶段
            invoiceApply.setStep(0);
            // 下级审批人
            invoiceApply.setCheckUsers(null);
            // 状态通过
            invoiceApply.setStatus(CodeUtil.ONE);
            // 版本从临时版本变更为正式版
            invoiceApply.setVersion(invoiceApply.getTempVersion());
            invoiceApply.setInvoiceUid(invoiceApplySpCustom.getCheckUid());
            invoiceApply.setInvoiceDate(new Date());
          }
        }
      }
      else if (invoiceApplySpCustom.getResult() == 2) {
        // 2-2、审批不过：更新申请表状态为审批不过，清空审批人信息
        invoiceApply.setStatus(CodeUtil.TWO);
        invoiceApply.setStep(null);
        invoiceApply.setCheckUsers(null);
      }
      // 更新申请表状态
      this.invoiceApplyMapper.updateByPrimaryKey(invoiceApply);

      // 更新合同主表
      SdContract sdContract = this.sdContractMapper.selectByPrimaryKey(invoiceApply.getContractId());
      if (sdContract != null) {

        // 如果刚刚审批通过则视为开票完成，验证结算完结。 jsType：1 开票 2不开票
        if (invoiceApply.getStep() != null && invoiceApply.getStep() == 0 && sdContract.getJsType() == 1) {
          br = this.incomService.checkJsWj(br, sdContract);
          if (br.getStatus()) {
            sdContract.setWj(CodeUtil.ONE);
            sdContract.setWjDate(new Date());
            br.setMsg("结算完结！");
          }
        }

        if (invoiceApply.getStep() != null && invoiceApply.getStep() == 0) {
          sdContract.setInvoice(CodeUtil.ONE);
          this.sdContractMapper.updateByPrimaryKeySelective(sdContract);
        }
      }
      else {
        br.setStatus(false);
        br.setMsg("合同主表数据丢失！");
      }
    }
    return br;
  }

  private BigDecimal calcApprovalDuration(InvoiceApplySpCustom invoiceApplySpCustom, Date fqDate, Date updateDate) {

    // 毫秒差值
    long diffMs;
    // 转为小时： 1小时 = 1000 * 60 *60 ms
    double diffHour;

      InvoiceApplySpCustom invoiceApplySpCustom1 = this.invoiceApplySpMapperCustom.selectLastSp(invoiceApplySpCustom);
    if (invoiceApplySpCustom1 != null) {
      if (invoiceApplySpCustom1.getVersion() == 1) {
        diffMs = invoiceApplySpCustom.getCheckDate().getTime() - invoiceApplySpCustom1.getCheckDate().getTime();
      }
      else {
        // 修改的审批时长按照变更时间算
        diffMs = invoiceApplySpCustom.getCheckDate().getTime() - updateDate.getTime();
      }
    }
    else {
      diffMs = invoiceApplySpCustom.getCheckDate().getTime() - fqDate.getTime();
    }

    diffHour = diffMs / (1000.0 * 60 * 60);

    return BigDecimal.valueOf(diffHour).setScale(2, BigDecimal.ROUND_HALF_UP);
  }

  @Override
  public InvoiceApplyCustom queryForChange(InvoiceApplyCustom invoiceApply) {
    return this.invoiceApplyMapperCustom.selectForChange(invoiceApply);
  }

  @Override
  public BaseResult updateInvoiceZf(InvoiceApplyCustom invoiceApply) {

    BaseResult br = new BaseResult();
    String idStr = invoiceApply.getIdStr();
    if (StringUtils.isEmpty(idStr)) {
      return br.returnMsg(br, "开票id数据异常！");
    }
    InvoiceApplyCustom invoiceApplyCustom = this.invoiceApplyMapperCustom.selectInvoiceById(AesCbcUtil.decryptInt(invoiceApply.getIdStr()));

    if (invoiceApplyCustom == null) {
      return br.returnMsg(br, "开票数据异常！");
    }
    invoiceApplyCustom.setDel(CodeUtil.TWO);
    invoiceApplyCustom.setZfRemark(invoiceApply.getZfRemark());
    invoiceApplyCustom.setZfUid(invoiceApply.getZfUid());
    invoiceApplyCustom.setZfDate(invoiceApply.getZfDate());
    this.invoiceApplyMapper.updateByPrimaryKey(invoiceApplyCustom);

    SdContractCustom contractCustom = this.sdContractMapperCustom.selectByIdForUpdate(invoiceApplyCustom.getContractId());
    if (contractCustom == null) {
      br = br.rollBackNotice(br, "合同数据丢失！");
    }
    // 清空开票数据
    contractCustom.setInvoice(null);
    this.sdContractMapper.updateByPrimaryKey(contractCustom);
    return br;
  }

  @Override
  public BaseResult updateInvoiceApply(InvoiceApplyCustom invoiceApply) throws Exception {
    BaseResult br = new BaseResult();
    InvoiceApply invoiceApply1 = this.invoiceApplyMapper.selectByPrimaryKey(invoiceApply.getId());

    if (invoiceApply1 != null) {

      // 初始化审批人
      SdSpListCustom spListCustom = new SdSpListCustom();
      spListCustom.setSpId(invoiceApplyModel);
      spListCustom.setOrd(CodeUtil.ONE);
      SdSpListCustom spListCustom1 = this.sdSpListMapperCustom.selectBySpAndOrd(spListCustom);
      if (spListCustom1 == null) {
        br.setStatus(false);
        br.setMsg("开票流程查询失败！");
      }
      else {
        // 当前审批人和审批阶段
        invoiceApply.setCheckUsers(spListCustom1.getRoles());
        invoiceApply.setStep(spListCustom1.getOrd());

        // 1、更新状态为待审0
        invoiceApply.setStatus(CodeUtil.ZERO);
        invoiceApply.setTempVersion(invoiceApply1.getTempVersion()+1);
        invoiceApply.setUpdateDate(new Date());
        invoiceApply.setId(invoiceApply1.getId());

        this.invoiceApplyMapper.updateByPrimaryKeySelective(invoiceApply);
        br.setPid(invoiceApply.getId());
      }
    }

    return br;
  }

  @Override
  public int queryInvoiceDsCount(String checkUsers) {
    return this.invoiceApplyMapperCustom.selectMyDsCount(checkUsers);
  }
}
