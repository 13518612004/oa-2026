
// ~ Package Declaration
// ==================================================

package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.mapper.*;
import com.zhl.oa.mapper.custom.*;
import com.zhl.oa.model.SdPsBz;
import com.zhl.oa.model.SdPsList;
import com.zhl.oa.model.*;
import com.zhl.oa.service.PostSaleService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.apache.commons.lang3.math.NumberUtils;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

// ~ Comments
// ==================================================

/**
 * 售后.
 *
 * <pre>
 * 历史纪录：
 * 2021年8月6日 zhl
 * 	新建档案
 * </pre>
 *
 * @author <pre>
 * SD
 * 	zhl
 * PG
 * 	zhl
 * UT
 *
 * MA
 * </pre>
 * @version $Rev$
 * <p>
 * <p/> $Id$
 */
public class PostSaleServiceImpl implements PostSaleService {

  // ~ Static Fields
  // ==================================================

  // ~ Methods
  // ==================================================

  private SdOptionMapperCustom sdOptionMapperCustom;
  private SdPostSaleMapper sdPostSaleMapper;
  private SdPsListMapper sdPsListMapper;
  private SdPsBzMapper sdPsBzMapper;
  private SdPostSaleMapperCustom sdPostSaleMapperCustom;
  private SdPsListMapperCustom sdPsListMapperCustom;
  private SdPsBzMapperCustom sdPsBzMapperCustom;
  private SdPsLogMapper sdPsLogMapper;
  private SdPsLogMapperCustom sdPsLogMapperCustom;
  private Kuoutlist2MapperCustom kuoutlist2MapperCustom;
  private SdSpListMapperCustom sdSpListMapperCustom;
  private SdShpgdMapper sdShpgdMapper;
  private SdShpgdMapperCustom sdShpgdMapperCustom;;

  public SdShpgdMapperCustom getSdShpgdMapperCustom() {
    return sdShpgdMapperCustom;
  }

  public void setSdShpgdMapperCustom(SdShpgdMapperCustom sdShpgdMapperCustom) {
    this.sdShpgdMapperCustom = sdShpgdMapperCustom;
  }

  public SdShpgdMapper getSdShpgdMapper() {
    return sdShpgdMapper;
  }

  public void setSdShpgdMapper(SdShpgdMapper sdShpgdMapper) {
    this.sdShpgdMapper = sdShpgdMapper;
  }

  public SdSpListMapperCustom getSdSpListMapperCustom() {
    return sdSpListMapperCustom;
  }

  public void setSdSpListMapperCustom(SdSpListMapperCustom sdSpListMapperCustom) {
    this.sdSpListMapperCustom = sdSpListMapperCustom;
  }

  public Kuoutlist2MapperCustom getKuoutlist2MapperCustom() {
    return kuoutlist2MapperCustom;
  }

  public void setKuoutlist2MapperCustom(Kuoutlist2MapperCustom kuoutlist2MapperCustom) {
    this.kuoutlist2MapperCustom = kuoutlist2MapperCustom;
  }

  public SdPsLogMapperCustom getSdPsLogMapperCustom() {
    return sdPsLogMapperCustom;
  }

  public void setSdPsLogMapperCustom(SdPsLogMapperCustom sdPsLogMapperCustom) {
    this.sdPsLogMapperCustom = sdPsLogMapperCustom;
  }

  public SdPsLogMapper getSdPsLogMapper() {
    return sdPsLogMapper;
  }

  public void setSdPsLogMapper(SdPsLogMapper sdPsLogMapper) {
    this.sdPsLogMapper = sdPsLogMapper;
  }

  public SdPsListMapperCustom getSdPsListMapperCustom() {
    return sdPsListMapperCustom;
  }

  public void setSdPsListMapperCustom(SdPsListMapperCustom sdPsListMapperCustom) {
    this.sdPsListMapperCustom = sdPsListMapperCustom;
  }

  public SdPsBzMapperCustom getSdPsBzMapperCustom() {
    return sdPsBzMapperCustom;
  }

  public void setSdPsBzMapperCustom(SdPsBzMapperCustom sdPsBzMapperCustom) {
    this.sdPsBzMapperCustom = sdPsBzMapperCustom;
  }

  public SdPostSaleMapperCustom getSdPostSaleMapperCustom() {
    return sdPostSaleMapperCustom;
  }

  public void setSdPostSaleMapperCustom(SdPostSaleMapperCustom sdPostSaleMapperCustom) {
    this.sdPostSaleMapperCustom = sdPostSaleMapperCustom;
  }

  public SdPsBzMapper getSdPsBzMapper() {
    return sdPsBzMapper;
  }

  public void setSdPsBzMapper(SdPsBzMapper sdPsBzMapper) {
    this.sdPsBzMapper = sdPsBzMapper;
  }

  public SdPsListMapper getSdPsListMapper() {
    return sdPsListMapper;
  }

  public void setSdPsListMapper(SdPsListMapper sdPsListMapper) {
    this.sdPsListMapper = sdPsListMapper;
  }

  public SdPostSaleMapper getSdPostSaleMapper() {
    return sdPostSaleMapper;
  }

  public void setSdPostSaleMapper(SdPostSaleMapper sdPostSaleMapper) {
    this.sdPostSaleMapper = sdPostSaleMapper;
  }

  public SdOptionMapperCustom getSdOptionMapperCustom() {
    return sdOptionMapperCustom;
  }

  public void setSdOptionMapperCustom(SdOptionMapperCustom sdOptionMapperCustom) {
    this.sdOptionMapperCustom = sdOptionMapperCustom;
  }

  /**
   * <pre>
   * 2021年8月19日 zhangl
   * 	查询车型、车厢颜色、大梁颜色
   * </pre>
   *
   * @return
   */
  @Override
  public Map<String, List<SdOptionCustom>> queryOptionsForWX() {
    List<SdOptionCustom> sdOptionList = this.getSdOptionMapperCustom().selectOptionsForWX();

    int flagId = 0;
    int myIndex = 1;

    Map<String, List<SdOptionCustom>> map = new HashMap<>();
    List<SdOptionCustom> list = new ArrayList<>();

    for (int i = 0; i < sdOptionList.size(); i++) {
      SdOptionCustom optionCustom = sdOptionList.get(i);
      if (i == 0) {
        flagId = optionCustom.getFid();
      }

      if (flagId != optionCustom.getFid()) {
        map.put(("o" + myIndex), list);
        list = new ArrayList<>();
        flagId = optionCustom.getFid();
        list.add(optionCustom);
        myIndex++;
      } else if (i == (sdOptionList.size() - 1)) {
        list.add(optionCustom);
        map.put(("o" + myIndex), list);
      } else {
        list.add(optionCustom);
      }
    }

    return map;
  }

  /**
   * 新增修理
   *
   * @param postSaleCustom
   * @return
   */
  @Override
  public BaseResult createXL(SdPostSaleCustom postSaleCustom) {

    BaseResult br = new BaseResult(PropUtil.getMsg("M031", "单据"));

    try {
      postSaleCustom.setPsNo(this.generatePsNo(postSaleCustom.getType()));
      postSaleCustom.setVersion(CodeUtil.ONE);
      postSaleCustom.setTempVer(CodeUtil.ONE);
      postSaleCustom.setStatus(CodeUtil.ZERO);
      postSaleCustom.setUpdateStatus(CodeUtil.ZERO);
      postSaleCustom.setDel(CodeUtil.ONE);

      String fisrtHead = StringUtils.left(postSaleCustom.getPsNo(), 1);
      SdSpListCustom sdSpListCustom = this.queryFirstSpPerson(CodeUtil.ONE, fisrtHead);
      // 20240808分割审批人
      if ("W".equals(fisrtHead)) {
        String[] roles = sdSpListCustom.getRoles().split(",");
        postSaleCustom.setSpUid((postSaleCustom.getLastStatus() == 8) ? roles[1] : roles[0]);
      }
      else {
        postSaleCustom.setSpUid(sdSpListCustom.getRoles());
      }

      postSaleCustom.setNord(sdSpListCustom.getNext());
      this.sdPostSaleMapper.insertSelective(postSaleCustom);

      // 返回修理主表id
      br.setPid(postSaleCustom.getId());

      this.createPsListAndBz(postSaleCustom);

      /*  if (StringUtils.isNotEmpty(postSaleCustom.getRemark())) {

        SdPsBz psBz = new SdPsBz();
        psBz.setRemark(postSaleCustom.getRemark().trim());
        psBz.setDel(CodeUtil.ONE);
        psBz.setPsId(postSaleCustom.getId());
        psBz.setVersion(postSaleCustom.getVersion());
        psBz.setStatus(CodeUtil.ZERO);
        psBz.setCreateUid(postSaleCustom.getCreateUid());
        psBz.setCreateDate(postSaleCustom.getCreateDate());

        this.sdPsBzMapper.insert(psBz);
      }

      *//*
      String[] pjNames = postSaleCustom.getPjname().split(",");
      String[] pjTypes = postSaleCustom.getPjtype().split(",");
      String[] counts = postSaleCustom.getCount().split(",");
      String[] prices = postSaleCustom.getPrice().split(",");
      String[] isXzs = postSaleCustom.getIsXz().split(",");

      // 以配件名称数量为主
      if (pjNames.length > 0) {

        for (int i = 0; i < pjNames.length; i++) {
          SdPsList sdPsList = new SdPsList();
          sdPsList.setPsId(postSaleCustom.getId());
          sdPsList.setVersion(postSaleCustom.getVersion());
          sdPsList.setStatus(CodeUtil.ZERO);
          sdPsList.setPjname(pjNames[i].trim());
          sdPsList.setPjtype(pjTypes[i].trim());
          sdPsList.setCount(this.parseNumber(counts[i]));
          sdPsList.setPrice(this.parsePrice(prices[i]));
          sdPsList.setIsXz(this.parseNumber(isXzs[i]));
          sdPsList.setDel(postSaleCustom.getDel());
          sdPsList.setCreateUid(postSaleCustom.getCreateUid());
          sdPsList.setCreateDate(postSaleCustom.getCreateDate());

          this.sdPsListMapper.insert(sdPsList);
        }
      }*/

    } catch (Exception e) {
      br.setStatus(false);
      br.setMsg(OaUtil.rollBack(e));
    }

    return br;
  }

  /**
   * 查询第一个审批人
   * @return
   */
  private SdSpListCustom queryFirstSpPerson(int ord, String model) {

    // 获取审批人信息
    SdSpListCustom spListCustom = new SdSpListCustom();
    spListCustom.setSpId(PropUtil.getInt((model.equals("W") ? "img.model.postSales" : "img.model.postSalesZX")));
    spListCustom.setOrd(ord);

    LogUtil.debug("标识："+model);
    LogUtil.debug("审批编号："+spListCustom.getSpId());

    return this.sdSpListMapperCustom.selectBySpAndOrd(spListCustom);
  }

  /**
   * 根据类型生成编号
   *
   * @param type
   * @return
   */
  private String generatePsNo(Integer type) {

    String head = "";
    if (type == CodeUtil.ONE) {
      head = "Z"; // 质保
    } else if (type == CodeUtil.TWO) {
      head = "W"; // 维修
    } else if (type == CodeUtil.THREE) {
      head = "X"; // 销货
    }

    String psHead = head + DateUtil.formatDateUnPattern();
    String curPsNo = this.getSdPostSaleMapperCustom().selectMaxPsNo(psHead);

    String newPsNo;
    // 系统中不存在对应编号时
    if (null == curPsNo) {
      newPsNo = psHead + CodeUtil.ZERO_ZERO_ONE;
    } else {
      newPsNo = curPsNo.substring(0, 3) + (Integer.valueOf(curPsNo.substring(3)) + 1);
    }
    return newPsNo;
  }

  /**
   * String转Number，空返回0
   */
  private Integer parseNumber(String str) {
    str = StringUtils.isNotEmpty(str) ? str.trim() : str;
    return NumberUtils.isNumber(str) ? Integer.valueOf(str) : 0;
  }

  /**
   * String转BigDecimal（保留2位小数），空返回0
   *
   * @param str
   * @return
   */
  private BigDecimal parsePrice(String str) {
    str = StringUtils.isNotEmpty(str) ? str.trim() : str;
    return NumberUtils.isNumber(str) ? new BigDecimal(str).setScale(2, BigDecimal.ROUND_HALF_UP) : new BigDecimal(0);
  }

  /**
   * 根据条件查询修理列表
   *
   * @param sdPostSaleCustom
   * @return
   */
  @Override
  public List<SdPostSaleCustom> queryXL(SdPostSaleCustom sdPostSaleCustom) {
    SdRoles roles = sdPostSaleCustom.getSdRoles();
    LogUtil.debug(roles.toString());
    // 无查询权限
    if (null == roles.getXlR()) {
      return new ArrayList<>();
    }
    else {
      sdPostSaleCustom.setXlrList((roles.getXlR().equals("0")? null : OaUtil.parseStringToList(roles.getXlR())));
      List<SdPostSaleCustom> sdPostSaleCustoms = this.getSdPostSaleMapperCustom().selectXL(sdPostSaleCustom);
      for (SdPostSaleCustom ps : sdPostSaleCustoms
      ) {
        switch (ps.getStatus()) {
          case 0:
            ps.setStatusName("单据待审");
            break;
          case 1:
            ps.setStatusName("审核通过");
            break;
          case 2:
            ps.setStatusName("审核不过");
            break;
          case 3:
            ps.setStatusName("修理完成");
            break;
          case 4:
            ps.setStatusName("结算完成");
            break;
          case 5:
//            ps.setStatusName("提车完毕"); 240124 修改为待结算
            ps.setStatusName("待结算");
            break;
        }

        // 变更状态名称
        switch (ps.getUpdateStatus()) {
          case 1:
            ps.setUpdateStatusName("变更通过");
            break;
          case 2:
            ps.setUpdateStatusName("变更不过");
            break;
          case 3:
            ps.setUpdateStatusName("变更待审");
            break;
        }

        String head = "";
        switch (StringUtils.left(ps.getPsNo(), 1)) {
          case "W" :
            head = "维修-";
            break;
          case "Z" :
            head = "质保-";
            break;
          case "X" :
            head = "销货-";
            break;
        }

        if (ps.getLastStatus() != null) {
          // 服务项目状态名称
          switch (ps.getLastStatus()) {
            case 1:
              ps.setLastStatusName(head + "首达回厂");
              break;
            case 2:
              ps.setLastStatusName(head + "首达未提");
              break;
            case 3:
              ps.setLastStatusName(head + "外来维修");
              break;
            case 4:
              ps.setLastStatusName(head + "网点维修");
              break;
            case 5:
              ps.setLastStatusName(head + "商务理赔");
              break;
            case 6:
              ps.setLastStatusName(head + "首达客户");
              break;
            case 7:
              ps.setLastStatusName(head + "外部客户");
              break;
            case 8:
              ps.setLastStatusName(head + "提车加配");
              break;
          }
        }
      }
      return sdPostSaleCustoms;
    }
  }

  /**
   * 查询修理明细
   *
   * @param sdPostSaleCustom
   * @return
   */
  @Override
  public Map<String, Object> queryXLDetail(SdPostSaleCustom sdPostSaleCustom) {
    SdPostSaleCustom sdPostSaleCustom1 = this.getSdPostSaleMapperCustom().selectXLDetail(sdPostSaleCustom);

    // 若为审批查询，则查询临时版本
    sdPostSaleCustom.setVersion((sdPostSaleCustom.getSpStatus() == CodeUtil.ZERO) ? sdPostSaleCustom1.getVersion() : sdPostSaleCustom1.getTempVer());
    LogUtil.debug("version版本号："+sdPostSaleCustom.getVersion());
    LogUtil.debug("version版本号："+ JSONObject.toJSONString(sdPostSaleCustom));
    List<SdPsList> sdSpLists = this.getSdPsListMapperCustom().selectList(sdPostSaleCustom);
    List<SdPsBz> sdPsBzs = this.getSdPsBzMapperCustom().selectList(sdPostSaleCustom);

    // 判断是否有查看价格权限
    if (sdPostSaleCustom.getSdRoles().getXlM() == null) {
      // 不显示价格
      for (SdPsList psList: sdSpLists
           ) {
        psList.setPrice(null);
      }
      // 联系方式遮盖显示
      sdPostSaleCustom1.setTel(OaUtil.getCoverTel(sdPostSaleCustom1.getTel()));

    }

    Map<String, Object> map = new HashMap<>();
    map.put("postSale", sdPostSaleCustom1);
    map.put("psList", sdSpLists);
    map.put("psBzList", sdPsBzs);

    LogUtil.debug("修理update状态："+sdPostSaleCustom.getSdRoles().getXlU());
    LogUtil.debug("修理update状态："+sdPostSaleCustom1.getCreateUid());
    LogUtil.debug("修理update状态xlU："+OaUtil.hasRole(sdPostSaleCustom.getSdRoles().getXlU(), sdPostSaleCustom1.getCreateUid()));


    map.put("xlM", OaUtil.hasRole(sdPostSaleCustom.getSdRoles().getXlM()));
    map.put("xlU", OaUtil.hasRole(sdPostSaleCustom.getSdRoles().getXlU(), sdPostSaleCustom1.getCreateUid()));
    map.put("xlS", OaUtil.hasRole(sdPostSaleCustom.getSdRoles().getXlS()));
    // 结算
    map.put("xlJs", OaUtil.hasRole(sdPostSaleCustom.getSdRoles().getXlJs()));
    // 登记
    map.put("xlDj", OaUtil.hasRole(sdPostSaleCustom.getSdRoles().getXlDj()));
    // 当前审批人
    map.put("dqspr", sdPostSaleCustom.getDqspr());

    return map;
  }

  /**
   * 审批修理
   *
   * @param psLogCustom
   * @return
   */
  @Override
  public BaseResult updateXlSp(SdPsLogCustom psLogCustom) {

    BaseResult br = new BaseResult();
    try {

      if (psLogCustom.getPsId() != null) {
        // 查询修理主表
        SdPostSale postSale = this.getSdPostSaleMapper().selectByPrimaryKey(psLogCustom.getPsId());

        // 新增审批记录
        psLogCustom.setDel(CodeUtil.ONE);
        // 审批临时版本
        psLogCustom.setVersion(postSale.getTempVer());
        this.getSdPsLogMapper().insert(psLogCustom);

        // 审核结果为通过
        if (psLogCustom.getSpjg() == CodeUtil.ONE) {
          // 若还有下级审批人，则更新审批人
          if (postSale.getNord() != 0) {
            SdSpListCustom sdSpListCustom = this.queryFirstSpPerson(postSale.getNord(), StringUtils.left(postSale.getPsNo(), 1));
            postSale.setSpUid(sdSpListCustom.getRoles());
            postSale.setNord(sdSpListCustom.getNext());
          } else {

            // 更新当前审批人为空
            postSale.setSpUid(null);
            postSale.setNord(null);
            // 王总审批(240124)
            if (postSale.getStatus() == CodeUtil.THREE) {
//              postSale.setStatus(CodeUtil.FIVE);
            }
            // 正常审批
            else {
              // 若状态为待审或审核不过时，修改审批状态为通过
              if (postSale.getStatus() == CodeUtil.ZERO || postSale.getStatus() == CodeUtil.TWO) {
                postSale.setStatus(CodeUtil.ONE);
              }
              // 若当前状态为审批通过后的变更审批，修改变更状态为通过
              else if (postSale.getStatus() == CodeUtil.ONE) {
                // 变更通过
                postSale.setUpdateStatus(CodeUtil.ONE);
              }
              // 更新版本
              postSale.setVersion(postSale.getTempVer());
              postSale.setSptgDate(psLogCustom.getSpDate()); // 审批通过日期
            }
          }
        }
        // 审批不过
        else if (psLogCustom.getSpjg() == CodeUtil.TWO) {
          // 更新当前审批人为空
          postSale.setSpUid(null);
          postSale.setNord(null);

          // 若状态为待审或审核不过时，修改审批状态
          if (postSale.getStatus() != CodeUtil.ONE) {
            // 状态为不过
            postSale.setStatus(CodeUtil.TWO);
          }
          // 若当前状态为审批通过后的变更审批，修改变更状态为不通过
          else if (postSale.getStatus() == CodeUtil.ONE) {
            // 变更不通过
            postSale.setUpdateStatus(CodeUtil.TWO);
          }
        }

        postSale.setUpdateUid(psLogCustom.getSpUid());
        postSale.setUpdateDate(psLogCustom.getSpDate());

        this.getSdPostSaleMapper().updateByPrimaryKey(postSale);

        // 修改明细、备注表审批状态
        SdPostSaleCustom postSaleCustom = new SdPostSaleCustom();
        postSaleCustom.setId(postSale.getId());
        postSaleCustom.setVersion(postSale.getTempVer());
        postSaleCustom.setStatus(psLogCustom.getSpjg()); // 审批结果
        postSaleCustom.setDel(CodeUtil.ONE);

        this.getSdPsListMapperCustom().updateLastVer(postSaleCustom);
        this.getSdPsBzMapperCustom().updateLastVer(postSaleCustom);

        br.setMsg(PropUtil.getMsg("M031"));
      }
      else {
        br.setStatus(false);
        br.setMsg(PropUtil.getMsg("998"));
      }
    }
    catch (Exception e) {
      br.setStatus(false);
      br.setMsg(OaUtil.rollBack(e));
    }
    return br;
  }

  /**
   * 查询待变更内容
   *
   * @param postSaleCustom
   * @return
   */
  @Override
  public Map<String, Object> queryForUpdate(SdPostSaleCustom postSaleCustom) {
    Map<String, Object> map = new HashMap<>();
    SdPostSale postSale = this.getSdPostSaleMapper().selectByPrimaryKey(postSaleCustom.getId());
    postSaleCustom.setVersion(postSale.getTempVer());
    map.put("psList", this.getSdPsListMapperCustom().selectList(postSaleCustom));
    map.put("psBz", this.getSdPsBzMapperCustom().selectList(postSaleCustom));
    map.put("postSale", postSale);

    return map;
  }

  /**
   * 变更修理
   *
   * @param postSaleCustom
   * @return
   */
  @Override
  public BaseResult updateXL(SdPostSaleCustom postSaleCustom) {

    BaseResult br = new BaseResult(PropUtil.getMsg("M031"));

    try {
      /**
       * 修改修理主表
       */
      SdPostSale postSale = this.getSdPostSaleMapper().selectByPrimaryKey(postSaleCustom.getPs());
      if (postSale != null) {

        /**
         * 1、第一版需要修改的，则先把明细和备注表状态改为删除
         * 2、如果临时版本号大于当前版本，则先把明细和备注表状态改为删除。
         */
        if ((postSale.getVersion() == 1) ||
                (postSale.getVersion() > 1 && postSale.getTempVer() > postSale.getVersion())) {

          SdPostSaleCustom paramPS = new SdPostSaleCustom();
          paramPS.setId(postSale.getId());
          paramPS.setVersion(postSale.getTempVer());
          paramPS.setDel(CodeUtil.TWO);
          paramPS.setStatus(CodeUtil.TWO); // 0待审 1通过 2不过
          paramPS.setUpdateDate(postSaleCustom.getUpdateDate());
          paramPS.setUpdateUid(postSaleCustom.getUpdateUid());

          // 删除明细（状态）
          this.getSdPsListMapperCustom().updateLastVer(paramPS);
          // 删除备注（状态）
          this.getSdPsBzMapperCustom().updateLastVer(paramPS);
        }

        // 新增明细和备注
        Integer tempVer = (postSale.getTempVer() + CodeUtil.ONE); //this.calcTempVer(postSale);
        postSaleCustom.setVersion(tempVer);
        postSaleCustom.setId(postSale.getId());
        postSaleCustom.setCreateDate(postSaleCustom.getUpdateDate());
        postSaleCustom.setCreateUid(postSaleCustom.getUpdateUid());
        this.createPsListAndBz(postSaleCustom);

        // 修改主表
        postSale.setTempVer(tempVer);

        // 修改状态
        if (postSale.getStatus() == CodeUtil.ONE && (postSale.getUpdateDate() != null)) {
          postSale.setUpdateStatus(CodeUtil.THREE); // 修改待审状态
        }
        postSale.setStatus((postSale.getStatus() == CodeUtil.ONE) ? postSale.getStatus() : CodeUtil.ZERO);

        postSale.setUpdateUid(postSaleCustom.getUpdateUid());
        postSale.setUpdateDate(postSaleCustom.getUpdateDate());

        String fisrtHead = StringUtils.left(postSale.getPsNo(), 1);

        // 重置审批人
        SdSpListCustom sdSpListCustom = this.queryFirstSpPerson(CodeUtil.ONE, fisrtHead);

        //        postSale.setSpUid(sdSpListCustom.getRoles());

        // 20240808分割审批人
        String[] roles = sdSpListCustom.getRoles().split(",");
        if ("W".equals(fisrtHead) && roles.length > 1) {
          postSale.setSpUid((postSale.getLastStatus() == 8) ? roles[1] : roles[0]);
        }
        else {
          postSale.setSpUid(sdSpListCustom.getRoles());
        }

        postSale.setNord(sdSpListCustom.getNext());

        this.getSdPostSaleMapper().updateByPrimaryKey(postSale);

        br.setPid(postSaleCustom.getId());
      }
      else {
        br.setStatus(false);
        br.setMsg(PropUtil.getMsg("M028", "修理"));
      }

    } catch (Exception e) {
      br.setStatus(false);
      br.setMsg(OaUtil.rollBack(e));
    }

    return br;
  }

  /**
   * 计算临时版本
   * @param postSale
   * @return
   */
  private Integer calcTempVer(SdPostSale postSale) {
    Integer version = postSale.getVersion();
    if ((postSale.getStatus() == CodeUtil.ONE
            && (postSale.getUpdateStatus() == CodeUtil.ZERO || (postSale.getUpdateStatus() == CodeUtil.ONE))
       )) {
      version++;
    }
    return version;
  }

  /**
   * 新增修理明细和备注表
   * @param postSaleCustom
   */
  private void createPsListAndBz(SdPostSaleCustom postSaleCustom) {
    /**
     * 新增备注
     */
    if (StringUtils.isNotEmpty(postSaleCustom.getRemark())) {

      SdPsBz psBz = new SdPsBz();
      psBz.setRemark(postSaleCustom.getRemark().trim());
      psBz.setDel(CodeUtil.ONE);
      psBz.setPsId(postSaleCustom.getId());
      psBz.setVersion(postSaleCustom.getVersion());
      psBz.setStatus(CodeUtil.ZERO);
      psBz.setCreateUid(postSaleCustom.getCreateUid());
      psBz.setCreateDate(postSaleCustom.getCreateDate());

      this.sdPsBzMapper.insert(psBz);
    }

    /**
     * 新增维修明细表
     */
    String[] pjNames = postSaleCustom.getPjname().split(",");
    String[] pjTypes = postSaleCustom.getPjtype().split(",");
    String[] counts = postSaleCustom.getCount().split(",");
    String[] prices = postSaleCustom.getPrice().split(",");
    String[] isXzs = postSaleCustom.getIsXz().split(",");
    int sfpg = 2;

    // 以配件名称数量为主
    if (pjNames.length > 0) {

      for (int i = 0; i < pjNames.length; i++) {
        SdPsList sdPsList = new SdPsList();
        sdPsList.setPsId(postSaleCustom.getId());
        sdPsList.setVersion(postSaleCustom.getVersion());
        sdPsList.setStatus(CodeUtil.ZERO);
        sdPsList.setPjname(pjNames[i].trim());
        sdPsList.setPjtype(pjTypes[i].trim());
        sdPsList.setCount(this.parseNumber(counts[i]));
        sdPsList.setPrice(this.parsePrice(prices[i]));
        sdPsList.setIsXz(this.parseNumber(isXzs[i]));
        sdPsList.setDel(CodeUtil.ONE);
        sdPsList.setCreateUid(postSaleCustom.getCreateUid());
        sdPsList.setCreateDate(postSaleCustom.getCreateDate());

        if (isXzs[i].equals(CodeUtil.ONE+"")) {
          sfpg = 1;
        }

        this.sdPsListMapper.insert(sdPsList);
      }
    }

    // 更新是否派工
    SdPostSale sdPostSale = this.sdPostSaleMapper.selectByPrimaryKey(postSaleCustom.getId());
    sdPostSale.setSfpg(sfpg);
    this.sdPostSaleMapper.updateByPrimaryKey(sdPostSale);
  }

  /**
   * 查询修理审批记录
   *
   * @param sdPsLog
   * @return
   */
  @Override
  public List<SdPsLog> quereyPsLog(SdPsLogCustom sdPsLog) {
    return this.getSdPsLogMapperCustom().selectByPs(sdPsLog);
  }

  /**
   * 修改修理状态
   *
   * @param sdPostSaleCustom
   * @return
   */
  @Override
  public BaseResult updateStatus(SdPostSaleCustom sdPostSaleCustom) {

    BaseResult br = new BaseResult();

    try {
      SdPostSale postSale = this.getSdPostSaleMapper().selectByPrimaryKey(sdPostSaleCustom.getPs());
      if (postSale != null) {
          postSale.setStatus(sdPostSaleCustom.getStatus()); // 进度状态

        if (sdPostSaleCustom.getStatus() == CodeUtil.THREE) {
          // 修理完成
          if (OaUtil.hasRole(sdPostSaleCustom.getSdRoles().getXlDj(), postSale.getCreateUid())) {
            postSale.setCompleteUid(sdPostSaleCustom.getUpdateUid());
            postSale.setCompleteDate(sdPostSaleCustom.getUpdateDate());

            // 增加维修合同修理完成的王总审批 240124
            if (StringUtils.contains(postSale.getPsNo(), "W")) {
//              postSale.setSpUid(72+"");
              // 改成韩晓娟
              SdSpListCustom listCustom = new SdSpListCustom();
              listCustom.setSpId(105);
              listCustom.setOrd(3);
              SdSpListCustom spCustom = this.sdSpListMapperCustom.selectBySpAndOrd(listCustom);
              postSale.setSpUid(spCustom.getRoles());
              postSale.setNord(spCustom.getNext());
            }

            this.getSdPostSaleMapper().updateByPrimaryKey(postSale);
            br.setMsg(PropUtil.getMsg("M031"));
          } else {
            // 权限不足
            br.setMsg(PropUtil.getMsg("997"), false);
          }
        }

        // 判断结算
        if (sdPostSaleCustom.getStatus() == CodeUtil.FOUR) {
          if (OaUtil.hasRole(sdPostSaleCustom.getSdRoles().getXlJs(), postSale.getCreateUid())) {
            postSale.setCheckUid(sdPostSaleCustom.getUpdateUid());
            postSale.setCheckDate(sdPostSaleCustom.getUpdateDate());
            postSale.setCheckRemark(sdPostSaleCustom.getCheckRemark());
            this.getSdPostSaleMapper().updateByPrimaryKey(postSale);
            br.setMsg(PropUtil.getMsg("M031"));
          } else {
            // 权限不足
            br.setMsg(PropUtil.getMsg("997"), false);
          }
        }
      }
      else {
        br.setMsg(PropUtil.getMsg("M011"), false);
      }
    }
    catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e), false);
    }
    return br;
  }

  /**
   * 根据合同号查询出库信息
   * @param contractNo
   * @return
   */
  @Override
  public String queryKuout(String contractNo) {
    List<Kuoutlist2Custom> kuoutlists = this.kuoutlist2MapperCustom.selectKuoutByXlh(contractNo);
    int size = kuoutlists.size();
    Map<String, String> data = new HashMap<>();
    if (size > 0) {
      data.put("contractNo", kuoutlists.get(size - 1).getXlh());
      data.put("kuoutDate", DateUtil.formatDate(kuoutlists.get(size - 1).getDate1()));
    }
    return JSON.toJSONString(data);
  }

  /**
   * 查询修理之前版本
   * @param psId
   * @return
   */
  @Override
  public List<Map<String, Object>> queryPsOldVer(int psId) {
    SdPostSaleCustom postSaleCustom = new SdPostSaleCustom();
    postSaleCustom.setId(psId);
    SdPostSaleCustom postSale = this.sdPostSaleMapperCustom.selectXLDetail(postSaleCustom);
    int tempVer = postSale.getTempVer() - 1;
    List<Map<String, Object>> dataList = new ArrayList<>();
    if (tempVer >= 1) {
      List<SdPsList> sdPsLists = this.sdPsListMapperCustom.selectPsListByPsId(postSale);
      List<SdPsBz> sdPsBzs = this.sdPsBzMapperCustom.selectPsBzByPsId(postSale);

      while (tempVer > 0) {
        List<SdPsList> newPsList = new ArrayList<>();
        // 版本
        int version = 0;
        // 生效状态
        String status = "";
        // 合计金额
        BigDecimal totalMoney = new BigDecimal(0);
        for (SdPsList psList : sdPsLists
             ) {
          if (tempVer == psList.getVersion()) {
            newPsList.add(psList);
            if (psList.getVersion() > 0) {
              version = psList.getVersion();
            }
            status = (psList.getStatus() == 1) ? "已通过" : "未通过";
            totalMoney = totalMoney.add(psList.getPrice().multiply(new BigDecimal(psList.getCount())));
          }
        }

        List<SdPsBz> newPsBz = new ArrayList<>();
        for (SdPsBz psBz : sdPsBzs
        ) {
          if (tempVer == psBz.getVersion()) {
            newPsBz.add(psBz);
            if (psBz.getVersion() > 0) {
              version = psBz.getVersion();
            }
            status = (psBz.getStatus() == 1) ? "已通过" : "未通过";
          }
        }
        Map<String, Object> map = new HashMap<>();
        map.put("psList", newPsList);
        map.put("psBz", newPsBz);
        map.put("version", version);
        map.put("status", status);
        map.put("totalMoney", totalMoney);
        dataList.add(map);
        tempVer--;
      }
    }
    return dataList;
  }

  /**
   * 新建售后派工单
   * @param sdShpgd
   * @return
   */
  @Override
  public BaseResult createShPgd(SdShpgd sdShpgd) {
    BaseResult br = new BaseResult();
    try {
      SdShpgdCustom sdShpgdCustom = this.sdShpgdMapperCustom.selectByPostId(sdShpgd.getPostId());
      if (sdShpgdCustom == null) {
        sdShpgd.setVersion(CodeUtil.ONE);
        sdShpgd.setFwxz(this.replaceMarks(sdShpgd.getFwxz()));
        sdShpgd.setBzpg(this.replaceMarks(sdShpgd.getBzpg()));
        this.sdShpgdMapper.insert(sdShpgd);

        // 更新派工人
        SdPostSaleCustom postSale = this.sdPostSaleMapperCustom.selectById(sdShpgd.getPostId());
        postSale.setPgUid(sdShpgd.getCreateUid());
        postSale.setPgDate(sdShpgd.getCreateDate());
        this.sdPostSaleMapper.updateByPrimaryKey(postSale);
      }
      else {
        throw new RuntimeException(PropUtil.getMsg("M100", "维修派工单"));
      }
    } catch (Exception e) {
      br.setMsg(OaUtil.rollBack(e));
      br.setStatus(false);
    }
    return br;
  }

  /**
   * 去掉双引号、[、]
   * @param str
   * @return
   */
  private String replaceMarks(String str) {
    str = StringUtils.replace(str, "\"", "");
    str = StringUtils.replace(str, "[", "");
    str = StringUtils.replace(str, "]", "");
    return str;
  }


  /**
   * 查询售后派工单
   * @param postId
   * @return
   */
  @Override
  public SdShpgdCustom queryShPgd(int postId) {
    return this.sdShpgdMapperCustom.selectPgdByPostId(postId);
  }

  /**
   * 售后派工单变更
   * @param sdShpgd
   * @return
   */
  @Override
  public BaseResult updatePgd(SdShpgdCustom sdShpgd) {
    BaseResult br = new BaseResult();
    SdShpgdCustom sdShpgdCustom = this.sdShpgdMapperCustom.selectPgdById(sdShpgd.getId());
    if (null != sdShpgdCustom) {
      sdShpgdCustom.setVersion(sdShpgdCustom.getVersion()+1);
      sdShpgdCustom.setUpdateUid(sdShpgd.getUpdateUid());
      sdShpgdCustom.setUpdateDate(sdShpgd.getUpdateDate());
      Map<String, String> bg = new HashMap<>();
      bg.put("remark", sdShpgd.getBgList());
      bg.put("user", sdShpgd.getUpdateUser());
      bg.put("version", sdShpgdCustom.getVersion()+"");
      bg.put("date", DateUtil.formatDate(sdShpgdCustom.getUpdateDate()));
      // 设置变更内容
      if (null == sdShpgdCustom.getBgList()) {
        List<Map<String, String>> bgList = new ArrayList<>();
        bgList.add(bg);
        sdShpgdCustom.setBgList(JSON.toJSONString(bgList));
      }
      else {
        JSONArray bgList = JSON.parseArray(sdShpgdCustom.getBgList());
        bgList.add(bg);
        sdShpgdCustom.setBgList(JSON.toJSONString(bgList));
      }
      this.sdShpgdMapper.updateByPrimaryKey(sdShpgdCustom);
    }
    else {
      br.setStatus(false);
      br.setMsg("变更单数据丢失，操作失败！");
    }
    return br;
  }
}
