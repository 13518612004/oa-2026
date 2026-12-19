package com.zhl.oa.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

/**
 * @ClassName HtmlController
 * @Description 静态页面
 * @Author zhangl
 * @Date 2020/6/5
 * @Version 1.0
 **/
@Controller
@RequestMapping(value = "/info")
public class HtmlController {

  /**
   * <pre>
   * description: 价格表
   * author: zhanglong
   * date: 2020/7/16 15:50 
   * </pre>
   *
   * @param  
   * @return java.lang.String
   **/
  @RequestMapping(value = "/plist")
  public String test() {
    return "a";
  }
}
