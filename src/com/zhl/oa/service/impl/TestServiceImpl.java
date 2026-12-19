package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.zhl.oa.mapper.custom.ProductMapperCustom;
import com.zhl.oa.model.ProductCustom;
import com.zhl.oa.service.TestService;
import com.zhl.oa.utils.ExcelReader;

import java.io.IOException;
import java.util.ArrayList;

public class TestServiceImpl implements TestService {

  private ProductMapperCustom productMapperCustom;

  public ProductMapperCustom getProductMapperCustom() {
    return productMapperCustom;
  }

  public void setProductMapperCustom(ProductMapperCustom productMapperCustom) {
    this.productMapperCustom = productMapperCustom;
  }

  /**
   * 2022年终盘点对接最新成本
   */
  public void yearEnd2022() {

    try {
      int[] srg = new int[10];
      for (int i = 0; i < 10; i++) {
        srg[i]=i;
      }
      ArrayList<ArrayList<String>> arrayLists = ExcelReader.xlsx_reader("F:\\spring\\data\\数据汇总\\aaa.xlsx", srg);
      System.out.println(JSON.toJSONString(arrayLists));

      int x = 0;
      StringBuilder sb = new StringBuilder();
      for (ArrayList<String> list : arrayLists) { x++;
        if (x > 1) {
          ProductCustom product = this.productMapperCustom.selectPriceByOrder1(list.get(4));
          String order1 = "";
          Double price = 0.0;
          if (product != null) {
            price = (product.getPrice1() == null) ? 0 : product.getPrice1().doubleValue();
            order1 = product.getOrder1();
          }

          System.out.println("输出结果："+list.get(4) + '\t' + order1  + '\t' + list.get(8) + '\t' + price + '\t' + (price* Double.valueOf(list.get(8))) +'\n');
          sb.append(list.get(0) +'\t'+list.get(4) + '\t' + order1 + '\t' + list.get(8) + '\t' + price + '\t' + (price* Double.valueOf(list.get(8))) +'\n');
        }
      }

      System.out.println("总结果如下：");
      System.out.println(sb.toString());



//      String file = "F:\\spring\\data\\数据汇总\\2022年底盘点解密.xlsx";
//      String file = "F:\\spring\\data\\数据汇总\\aaa.xlsx";
//      InputStream is = new FileInputStream(new File(file));
//      System.out.println(is);
////      String[] title = "序号,分类,原序号,产品名称,产品编号,产品型号,单位,系统数量,实际库存,差异".split(",");
//      String[] title = new String[] {"序号","分类","原序号"};
//      List<Map<String, Object>> data = ExcelUtil.readExcel(title, "xlsx", is);
//      System.out.println(JSON.toJSONString(data));
    } catch (IOException e) {
      e.printStackTrace();
    }
  }

  /**
   * 2022年终盘点对接最新成本
   */
  public void yearEnd2022A() {

    try {
      int[] srg = new int[10];
      for (int i = 0; i < 3; i++) {
        srg[i]=i;
      }
      ArrayList<ArrayList<String>> arrayLists = ExcelReader.xlsx_reader("F:\\spring\\data\\数据汇总\\aaa.xlsx", srg);
      System.out.println(JSON.toJSONString(arrayLists));

      int x = 0;
      StringBuilder sb = new StringBuilder();
      for (ArrayList<String> list : arrayLists) { x++;
        if (x > 1) {
          ProductCustom product = this.productMapperCustom.selectPriceByOrder1(list.get(1));
          String order1 = "";
          Double price = 0.0;
          if (product != null) {
            price = (product.getPrice1() == null) ? 0 : product.getPrice1().doubleValue();
            order1 = product.getOrder1();
          }

          System.out.println("输出结果："+list.get(1) + '\t' + order1  + '\t' + list.get(2) + '\t' + price + '\t' + (price* Double.valueOf(list.get(2))) +'\n');
          sb.append(list.get(1) + '\t' + order1 + '\t' + list.get(2) + '\t' + price + '\t' + (price* Double.valueOf(list.get(2))) +'\n');
        }
      }

      System.out.println("总结果如下：");
      System.out.println(sb.toString());



//      String file = "F:\\spring\\data\\数据汇总\\2022年底盘点解密.xlsx";
//      String file = "F:\\spring\\data\\数据汇总\\aaa.xlsx";
//      InputStream is = new FileInputStream(new File(file));
//      System.out.println(is);
////      String[] title = "序号,分类,原序号,产品名称,产品编号,产品型号,单位,系统数量,实际库存,差异".split(",");
//      String[] title = new String[] {"序号","分类","原序号"};
//      List<Map<String, Object>> data = ExcelUtil.readExcel(title, "xlsx", is);
//      System.out.println(JSON.toJSONString(data));
    } catch (IOException e) {
      e.printStackTrace();
    }
  }

  public static void main(String[] args) {
    TestServiceImpl tsi = new TestServiceImpl();
    tsi.yearEnd2022();
  }
}
