
// ~ Package Declaration
// ==================================================

package com.zhl.oa.controller;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.*;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.ContractService;
import com.zhl.oa.service.PostSaleService;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.Date;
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
 * @author
 * 
 *         <pre>
 * SD
 * 	zhl
 * PG
 *	zhl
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
@RequestMapping(value = "/postSale")
@Controller
public class PostSaleController {

	// ~ Static Fields
	// ==================================================
	// 获取功能编号
	private Integer modelId = PropUtil.getInt("img.model.postSales");

	// ~ Fields
	// ==================================================

	@Autowired
	private PostSaleService postSaleService;
	@Autowired
	private CommonService commonService;
	@Autowired
	private ContractService contractService;

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================

  @RequestMapping("/initPostSale")
	public String initPostSale(Model model) {
  	// 维修、质保、销货模型id
		model.addAttribute("modelId", modelId);
  	return "postSale/createXL";
  }

	/**
	 * 根据合同号或车架号或生产号查询车辆信息
	 * @param jsonObject
	 * @return
	 */
  @ResponseBody
	@RequestMapping(value = "/getContractNo")
  public String getContractNo(@RequestBody JSONObject jsonObject) {
		LogUtil.debug("哈哈："+jsonObject.getString("contractNo"));
		return this.contractService.queryVP(jsonObject.getString("contractNo"));
//  	Map map = new HashMap();
//  	map.put("contractNo", "20200516099");
//  	map.put("vin", "LA9999999999999");
//  	map.put("prodNo", "20T2599");
//
//		Map map2 = new HashMap();
//		map2.put("contractNo", "20200516088");
//		map2.put("vin", "LA9999999999888");
//		map2.put("prodNo", "20T25888");
//
//		List list = new ArrayList();
//		list.add(map);
//		list.add(map2);
//  	return list;
//		return vp;
	}

  /**
   * 查询车型、车厢颜色、大梁颜色
   * @return
   */
	@ResponseBody
	@RequestMapping(value = "/queryOptionsForWX", method = RequestMethod.POST)
	public Map queryOptionsForWX() {
  	Map map = this.postSaleService.queryOptionsForWX();
    List<Gate> gates = this.commonService.querySaleUsers();
		Gate gate = new Gate();
		gate.setOrd(0);
		gate.setName( "无");
    gates.add(0, gate);
    map.put("gate", gates);
    return map;
	}

  /**
   * 新增修理
   * @param model
   * @param session
   * @param postSaleCustom
   * @return
   */
  @RequestMapping(value = "/createPostSale", method = RequestMethod.POST)
	public String createPostSale(Model model, HttpSession session, SdPostSaleCustom postSaleCustom, String images) {
    LogUtil.debug(postSaleCustom.toString());
    postSaleCustom.setCreateUid(OaUtil.getUId(session));
    postSaleCustom.setCreateDate(new Date());
    BaseResult br = this.postSaleService.createXL(postSaleCustom);

		// 关联已上传的图片
		if (StringUtils.isNotEmpty(images)) {
			this.commonService.updateImages(images, modelId, br.getPid(), OaUtil.getUId(session));
		}
    LogUtil.debug("操作："+br.getStatus() +"-"+br.getMsg());
    model.addAttribute("message",  br.getMsg());

    return "postSale/createXL";
  }

  /**
   * 初始化修理列表
   * @return
   */
  @RequestMapping(value = "/initXL", method = RequestMethod.GET)
  public String initXL(Model model) {
		model.addAttribute("modelId", modelId);
    return "postSale/listXL";
  }

	/**
	 * 根据条件查询修理列表
	 * @param session
	 * @param jsonObject
	 * @return
	 */
	@ResponseBody
	@RequestMapping(value = "/queryXL", method = RequestMethod.POST)
	public Map queryXL(HttpSession session, @RequestBody JSONObject jsonObject) {
		LogUtil.debug("测试："+jsonObject.toJSONString());
		SdPostSaleCustom postSaleCustom = com.alibaba.fastjson.JSONObject.toJavaObject(jsonObject, SdPostSaleCustom.class);

		postSaleCustom.setSdRoles(OaUtil.getRole(session));
    List<SdPostSaleCustom> sdPostSaleCustoms = this.postSaleService.queryXL(postSaleCustom);
    Map<String, Object> map = new HashMap<String, Object>();
    map.put("total", sdPostSaleCustoms.size());
    map.put("rows", sdPostSaleCustoms);

		return map;
	}

  /**
   * 查询修理明细
   * @param session
   * @param jsonObject
   * @return
   */
	@ResponseBody
  @RequestMapping(value = "/queryXLDetail", method = RequestMethod.POST)
	public Map<String, Object> queryXLDetail(HttpSession session, @RequestBody JSONObject jsonObject) {

	  SdPostSaleCustom sdPostSaleCustom = new SdPostSaleCustom();
	  sdPostSaleCustom.setId(jsonObject.getInteger("ps"));
	  sdPostSaleCustom.setSpStatus(jsonObject.getInteger("status"));
		sdPostSaleCustom.setSdRoles(OaUtil.getRole(session));
		// 当前登录（审批人，若有权限）
		sdPostSaleCustom.setDqspr(OaUtil.getUname(session));
		Map map = this.postSaleService.queryXLDetail(sdPostSaleCustom);

		// 查询审批记录
		SdPsLogCustom psLog = new SdPsLogCustom();
		psLog.setDel(CodeUtil.ONE);
		psLog.setPsId(sdPostSaleCustom.getId());
		map.put("psLog", this.postSaleService.quereyPsLog(psLog));
		map.put("user", OaUtil.getUId(session));

		return map;
	}

  /**
   * 修理审批
   * @param session
   * @param psLogCustom
   * @return
   */
	@RequestMapping(value = "/updateXlSp", method = RequestMethod.POST)
	public String updateXlSp(Model model, HttpSession session, SdPsLogCustom psLogCustom) {
    psLogCustom.setSpUid(OaUtil.getUId(session));
    psLogCustom.setSpDate(new Date());
	  this.postSaleService.updateXlSp(psLogCustom);
		model.addAttribute("modelId", modelId);
    return "postSale/listXL";
  }

  /**
   * 查询需要变更
   * @param model
   * @param session
   * @param postSaleCustom
   * @return
   */
  @RequestMapping(value = "/initUpdate", method = RequestMethod.POST)
  public String initUpdate(Model model, HttpSession session, SdPostSaleCustom postSaleCustom) {
    postSaleCustom.setId(postSaleCustom.getPs());
	  postSaleCustom.setSdRoles(OaUtil.getRole(session));
    Map<String, Object> map = this.postSaleService.queryForUpdate(postSaleCustom);
    model.addAttribute("data", JSONObject.toJSON(map));
    model.addAttribute("modelId", modelId);
    return "postSale/updateXL";
	}

	/**
	 * 修改修理单据
	 * @param session
	 * @param postSaleCustom
	 * @param images
	 * @return
	 */
  @RequestMapping(value = "/updateXL", method = RequestMethod.POST)
	public String updateXL(HttpSession session, SdPostSaleCustom postSaleCustom, String images) {
    postSaleCustom.setUpdateUid(OaUtil.getUId(session));
    postSaleCustom.setUpdateDate(new Date());
    BaseResult br = this.postSaleService.updateXL(postSaleCustom);


		// 关联已上传的图片
		if (StringUtils.isNotEmpty(images)) {
			this.commonService.updateImages(images, modelId, br.getPid(), OaUtil.getUId(session));
		}
//    return "postSale/updateXL";
		return "redirect:initXL";
  }

  /**
   * 修改修理进度
   * @param session
   * @param jsonObject
   * @return
   */
  @ResponseBody
  @RequestMapping(value = "/updateStatus", method = RequestMethod.POST)
  public Object updateStatus(HttpSession session, @RequestBody JSONObject jsonObject) {
		SdPostSaleCustom sdPostSaleCustom = JSONObject.toJavaObject(jsonObject, SdPostSaleCustom.class);
    sdPostSaleCustom.setSdRoles(OaUtil.getRole(session));
    sdPostSaleCustom.setUpdateUid(OaUtil.getUId(session));
//    sdPostSaleCustom.setUpdateDate(new Date());
    BaseResult baseResult = this.postSaleService.updateStatus(sdPostSaleCustom);
    return JSONObject.toJSON(baseResult);
	}

	/**
	 * 根据合同查询出库信息
	 * @param jsonObject
	 * @return
	 */
	@ResponseBody
	@RequestMapping(value = "/queryKuout", method = RequestMethod.POST)
	public String queryKuout(@RequestBody JSONObject jsonObject) {
  	return this.postSaleService.queryKuout(jsonObject.getString("contractNo"));
	}

	/**
	 * 查询之前临时版本数据
	 * @param json
	 * @return
	 */
	@ResponseBody
	@RequestMapping(value = "/queryPsOldVer", method = RequestMethod.POST)
	public List<Map<String, Object>> queryPsOldVer(@RequestBody JSONObject json) {
		LogUtil.debug("测试啊啊啊啊啊");
		List<Map<String, Object>> psList = this.postSaleService.queryPsOldVer(json.getInteger("psId"));
		LogUtil.debug("临时版本信息："+ JSON.toJSONString(psList));
		return psList;
	}

	/**
	 * 创建派工单
	 * @param model
	 * @param session
	 * @param json
	 * @return
	 */
	@RequestMapping(value = "/createShPgd", method = RequestMethod.POST)
	@ResponseBody
	public BaseResult createShPgd(Model model, HttpSession session, @RequestBody JSONObject json) {
		LogUtil.debug("服务性质"+JSON.toJSONString(json));
		SdShpgd sdShpgd = JSONObject.parseObject(String.valueOf(json), SdShpgd.class);
		sdShpgd.setCreateDate(new Date());
		sdShpgd.setCreateUid(OaUtil.getUId(session));
		return this.postSaleService.createShPgd(sdShpgd);
	}

	/**
	 * 查看派工明细
	 * @param session
	 * @param json
	 * @return
	 */
	@RequestMapping(value = "/queryPgDetail", method = RequestMethod.POST)
	@ResponseBody
	public SdShpgdCustom queryPgDetail(HttpSession session, @RequestBody JSONObject json) {
		String role = OaUtil.getRole(session).getWxpgR();
		if (role != null && role.equals(CodeUtil.ZERO+"")) {
			SdShpgdCustom shpgdCustom = this.postSaleService.queryShPgd(json.getInteger("psId"));
			shpgdCustom.setSysDate(DateUtil.formatDateTime());
			return shpgdCustom;
		}
		else {
			return null;
		}
	}

	/**
	 * 派工变更
	 * @param session
	 * @param json
	 * @return
	 */
	@RequestMapping(value = "/updatePgd", method = RequestMethod.POST)
	@ResponseBody
	public BaseResult updatePgd(HttpSession session, @RequestBody JSONObject json) {
		SdShpgdCustom sdShpgd = new SdShpgdCustom();
		sdShpgd.setId(json.getInteger("id"));
		sdShpgd.setBgList(json.getString("remark"));
		sdShpgd.setUpdateDate(new Date());
		sdShpgd.setUpdateUid(OaUtil.getUId(session));
		sdShpgd.setUpdateUser(OaUtil.getUser(session).getName());
		LogUtil.debug("派工变更内容："+JSON.toJSONString(json));
		return this.postSaleService.updatePgd(sdShpgd);
	}
}
