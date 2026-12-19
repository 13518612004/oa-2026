package com.zhl.oa.controller;

import com.zhl.oa.model.Product;
import com.zhl.oa.model.ProductCustom;
import com.zhl.oa.model.Sortonehy;
import com.zhl.oa.model.User;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.service.ProductService;
import com.zhl.oa.utils.LogUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpServletRequest;
import java.util.List;

/**
 * 产品
 * 
 * @author zhanglong
 *
 */
@RequestMapping(value = "/product")
@Controller
public class ProductController {

	@Autowired
	private ProductService productService;
	@Autowired
	private CommonService commonService;

//	private Object Gate gate1;

	/**
	 * 产品新增初始
	 * 
	 * @return
	 */
	@RequestMapping(value = "/init", method = RequestMethod.GET)
	public ModelAndView init(ModelAndView modelAndView, @ModelAttribute("message") String message) {
		
		//this.getGate();
		// LogUtil.debug("账号信息:" + this.gate.getName());
		String menus = this.commonService.queryMenus();
		List<Sortonehy> units = this.productService.getUnits();
		LogUtil.debug("返回值：" + message);
		modelAndView.addObject("menus", menus);
		modelAndView.addObject("units", units);
		modelAndView.addObject("message", (null == message) ? modelAndView.getModel().get("message") : message);

		modelAndView.setViewName("product/create");

		return modelAndView;
	}

	/**
	 * <pre>
	 * 2019年4月18日 zhangl
	 * 	新增产品
	 * </pre>
	 * 
	 * @param product
	 * @param request
	 * @param attributes
	 * @return
	 */
	@RequestMapping(value = "/create", method = RequestMethod.POST)
	public String create(ProductCustom product, HttpServletRequest request, RedirectAttributes attributes) {

		// 获取当前登录账号id
		User user = (User) request.getSession().getAttribute("user");
		product.setAddcate(user.getErpId());
		
		String productInfo = "【" + product.getTitle() + "：" + product.getType1() + "】";
		
		int count = this.productService.createProduct(product);

		if (count == 1) {

			attributes.addAttribute("message", productInfo + "新增产品成功！");

			return "redirect:init";
		} else {

			attributes.addAttribute("message", productInfo + "新增产品失败！");
			return "init";
		}
	}
	
	/**
	 * 验证产品是否存在
	 * @param product
	 * @return true有重复<br>false没重复
	 */
	@RequestMapping( value = "/checkProduct", method = RequestMethod.POST)
	@ResponseBody
	public boolean checkProduct(@RequestBody Product product) {
		LogUtil.debug("title:"+product.getTitle());
		LogUtil.debug("type1:"+product.getType1());
		// 验证产品是否存在
		return this.productService.checkProduct(product);
	}
}
