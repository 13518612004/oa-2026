/**
 * 
 */
package com.zhl.oa.service.impl;

import com.zhl.my.tools.PinYinUtil;
import com.zhl.oa.mapper.JiageMapper;
import com.zhl.oa.mapper.custom.MenuMapperCustom;
import com.zhl.oa.mapper.custom.ProductMapperCustom;
import com.zhl.oa.mapper.custom.SortonehyMapperCustom;
import com.zhl.oa.model.Jiage;
import com.zhl.oa.model.Product;
import com.zhl.oa.model.ProductCustom;
import com.zhl.oa.model.Sortonehy;
import com.zhl.oa.service.ProductService;
import com.zhl.oa.utils.CodeUtil;
import com.zhl.oa.utils.LogUtil;
import org.springframework.transaction.interceptor.TransactionAspectSupport;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 产品service
 * 
 * @author zhanglong
 *
 */
public class ProductServiceImpl implements ProductService {

	// 正则规则：纯数字 或 字母开头 + 纯数字
	private static final Pattern PATTERN = Pattern.compile("^([A-Za-z]+)(\\d+)$|^(\\d+)$");

	private MenuMapperCustom menuMapperCustom;
	private ProductMapperCustom productMapperCustom;
	private SortonehyMapperCustom sortonehyMapperCustom;
	private JiageMapper jiageMapper;

	public JiageMapper getJiageMapper() {

		return jiageMapper;
	}

	public void setJiageMapper(JiageMapper jiageMapper) {

		this.jiageMapper = jiageMapper;
	}

	public SortonehyMapperCustom getSortonehyMapperCustom() {

		return sortonehyMapperCustom;
	}

	public void setSortonehyMapperCustom(SortonehyMapperCustom sortonehyMapperCustom) {

		this.sortonehyMapperCustom = sortonehyMapperCustom;
	}

	public ProductMapperCustom getProductMapperCustom() {

		return productMapperCustom;
	}

	public void setProductMapperCustom(ProductMapperCustom productMapperCustom) {

		this.productMapperCustom = productMapperCustom;
	}

	public MenuMapperCustom getMenuMapperCustom() {

		return menuMapperCustom;
	}

	public void setMenuMapperCustom(MenuMapperCustom menuMapperCustom) {

		this.menuMapperCustom = menuMapperCustom;
	}

	/*
	 * (non-Javadoc)
	 * 
	 * @see com.zhl.oa.service.ProductService#createProduct(com.zhl.oa.model.Product)
	 */
	public int createProduct(ProductCustom productCustom) {

		try {
			// 去除产品名称、产品型号、品牌空格
			productCustom.setTitle(productCustom.getTitle().trim());
			productCustom.setType1(productCustom.getType1().trim());
			productCustom.setZdy1(productCustom.getZdy1().trim());

			productCustom.setDate7(new Date()); // 新增日期
			productCustom.setDel(1); // 未删除
			productCustom.setUserList("0"); // 所有人可见
			productCustom.setInvoicetypes("206,993,350,351"); // 206：增值税专用发票 993：增值税普通发票 350：收款收据 351：其它
			productCustom.setRemindunit(2); // 默认
			productCustom.setMaintainunit(2); // 默认
			productCustom.setAleat1(productCustom.getSafenum()); // 库存下限 设置为安全库存
//			productCustom.setAddcate(63); // 系统管理员 20211214 update, 新增人员变更为实际操作人
			productCustom.setIncludetax(CodeUtil.ZERO); // 1:含税 0：不含税
			// TODO:基本单位和包含单位暂时相同
			productCustom.setUnitjb(Integer.valueOf(productCustom.getUnit())); // 基本单位
			productCustom.setRootSort1(productCustom.getUnitjb()); // 主单位230213add
			productCustom.setOrder1(this.getMaxOrder(productCustom.getSort1()));

			// 产品编号不能为空
			if (productCustom.getOrder1().equals("")) {
				throw new Exception("产品编号不能为空！");
			}

			productCustom.setPeriod(new BigDecimal(3.5));
			productCustom.setQcId(0);
			productCustom.setRemindnum(new BigDecimal(0));
			productCustom.setMaintainnum(new BigDecimal(0));
			productCustom.setIntro1("");
			productCustom.setIntro2("");
			productCustom.setIntro3("");
			productCustom.setNumTc(new BigDecimal(0));
			productCustom.setZdy2("");
			productCustom.setZdy3("");
			productCustom.setZdy4("");
			productCustom.setZdy5(0);
			productCustom.setZdy6(0);
			productCustom.setWastage(new BigDecimal(0));
			productCustom.setProduceleaddays(0);
			productCustom.setExtleaddays(0);
			productCustom.setExtleadnum(new BigDecimal(0));

			// 拼音码
			productCustom.setPym(PinYinUtil.cn2FirstSpell(productCustom.getTitle()).toUpperCase());
			int productCount = this.productMapperCustom.insertSelective(productCustom);

			LogUtil.debug("id>>>>>>>>>" + productCount);
			LogUtil.debug("id>>>>>getOrd>>>>" + productCustom.getOrd());

			// 价格信息
			Jiage jiage = new Jiage();
			jiage.setBm(0);
			jiage.setBl(new BigDecimal(productCustom.getBl()));
			jiage.setUnit(Integer.valueOf(productCustom.getUnit()));
			jiage.setProduct(productCustom.getOrd());
			jiage.setTxm("");
			jiage.setSort(0);
			jiage.setStorecapacity(new BigDecimal(0));

			int jiageCount = this.jiageMapper.insertSelective(jiage);
			
			// 修改基本单位排序
			this.getSortonehyMapperCustom().updateGate1(productCustom.getUnitjb());

			return (productCount > 0 && jiageCount > 0) ? 1 : 0;
		}
		catch (Exception e) {
			e.printStackTrace();
			TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
			return -1;
		}
	}

	/*
	 * (non-Javadoc)
	 * 
	 * @see com.zhl.oa.service.ProductService#getMaxOrder(int)
	 */
	public String getMaxOrder(int menuId) {

		String maxOrder = this.getProductMapperCustom().selectMaxProductOrder(menuId);
		LogUtil.debug("maxNumber >>>" + maxOrder);
		String newMaxOrder = "";

		if (null != maxOrder) {


			Matcher matcher = PATTERN.matcher(maxOrder);


			// 不匹配规则
			if (!matcher.matches()) {
				return "错误：格式不正确，必须是纯数字 或 字母开头+数字";
			}

			String prefix;  // 字母前缀（没有则为空）
			long number;    // 后面的数字

			// 情况1：字母开头 + 数字
			if (matcher.group(1) != null) {
				prefix = matcher.group(1);
				number = Long.parseLong(matcher.group(2));
			}
			// 情况2：纯数字
			else {
				prefix = "";
				number = Long.parseLong(matcher.group(3));
			}

			// 数字 +1
			number++;

			newMaxOrder = prefix + number;
		}
		return newMaxOrder;
	}

	/*
	 * (non-Javadoc)
	 * 
	 * @see com.zhl.oa.service.ProductService#getUnits()
	 */
	@Override
	public List<Sortonehy> getUnits() {

		return this.getSortonehyMapperCustom().selectUnits();
	}

	/*
	 * (non-Javadoc)
	 * 
	 * @see com.zhl.oa.service.ProductService#checkProduct(com.zhl.oa.model.Product)
	 */
	public boolean checkProduct(Product product) {

		return this.getProductMapperCustom().countProduct(product) > 0;
	}

	@Override
	public List<ProductCustom> queryPtByParams(ProductCustom productCustom) {
		return null;
	}
}
