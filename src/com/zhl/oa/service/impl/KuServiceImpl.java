package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.zhl.oa.mapper.custom.KuMapperCustom;
import com.zhl.oa.model.KuCustom;
import com.zhl.oa.service.KuService;
import com.zhl.oa.utils.CodeUtil;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.MathUtil;
import com.zhl.oa.utils.OaBs;
import org.apache.commons.lang3.ArrayUtils;
import org.apache.commons.lang3.StringUtils;

import java.math.BigDecimal;
import java.util.*;

import static java.lang.System.out;

/**
 * 库存相关
 */
public class KuServiceImpl implements KuService {

  private KuMapperCustom kuMapperCustom;

  public KuMapperCustom getKuMapperCustom() {
    return kuMapperCustom;
  }

  public void setKuMapperCustom(KuMapperCustom kuMapperCustom) {
    this.kuMapperCustom = kuMapperCustom;
  }

  /**
   * 查询呆滞物料
   * @param kuCustom
   * @return
   */
  @Override
  public String queryDullKu(KuCustom kuCustom) {

    LogUtil.debug("传入参数："+JSON.toJSONString(kuCustom));
    LogUtil.debug("传入参数："+kuCustom.getListParam());
    List<KuCustom> kuCustoms = this.kuMapperCustom.selectKl(kuCustom);

    kuCustoms.parallelStream().forEach(ku -> {
//      KuCustom ku = kuCustoms.get(num);
      KuCustom lastKu = this.kuMapperCustom.selectLastOutDay(ku.getId());

      if (null != lastKu) {
        LogUtil.debug(String.format("库龄{%s} 最后出库{%s}", ku.getKl(), lastKu.getLastOutDay()));
        ku.setLastOutDay(lastKu.getLastOutDay());
        ku.setLastOutDate(lastKu.getLastOutDate());
      }
    });

    LogUtil.debug(JSON.toJSONString(kuCustoms));
    return OaBs.aEncode(JSON.toJSONString(kuCustoms));
  }

  /**
   * 查询库存成本
   * @return
   */
  @Override
  public String queryKuCb() {
    List<KuCustom> kuCustoms = this.kuMapperCustom.selectKcCb();

    List<HashMap<String, Object>> listKuCb = new ArrayList<>();

    // 结果不能为空
    if (kuCustoms.size() > 0) {
      String title = kuCustoms.get(0).getTitle().split("->")[0];
      int count = 1;

      HashMap<String, Object> detail = new HashMap<>();
      List<KuCustom> listKc = new ArrayList<>();
      // 分类成本合计
      BigDecimal typeTotal = CodeUtil.B_ZERO;
      for (int i = 0; i < kuCustoms.size(); i++) {
        KuCustom ku = kuCustoms.get(i);
        if (!ArrayUtils.contains(ku.getTitle().split("->"), title)) {

          detail.put("title", title);
          detail.put("count", count);
          detail.put("data", this.sortKu(listKc));
          detail.put("typeTotal", typeTotal);
          listKuCb.add(detail);

          listKc = new ArrayList<>();
          detail = new HashMap<>();
          count = 1;
          typeTotal = CodeUtil.B_ZERO;

          title = ku.getTitle().split("->")[0];
          listKc.add(this.geKuTitle(ku, title));
          typeTotal = typeTotal.add(ku.getCost());
        }
        else {
          count++;
          listKc.add(this.geKuTitle(ku, title));
          typeTotal = typeTotal.add(ku.getCost());
        }

        if (i == (kuCustoms.size() - 1)) {
          detail.put("title", title);
          detail.put("count", count);
          detail.put("data", this.sortKu(listKc));
          detail.put("typeTotal", MathUtil.getBigDecimal2(typeTotal));
          listKuCb.add(detail);
        }
      }
    }

    return JSON.toJSONString(listKuCb);
  }

  /**
   * 根据成本排序
   * @param list
   * @return
   */
  private List<KuCustom> sortKu(List<KuCustom> list) {



//    Collections.sort(students, new Comparator<Students>() {
//
//      @Override
//      public int compare(Students o1, Students o2) {
//        int i = o1.getScore() - o2.getScore();
//        if(i == 0){
//          return o1.getAge() - o2.getAge();
//        }
//        return i;
//      }
//    });
//    for(Students stu : students){
//      System.out.println("score:" + stu.getScore() + ":age" + stu.getAge());
//    }

    Collections.sort(list, new Comparator<KuCustom>() {
      @Override
      public int compare(KuCustom o1, KuCustom o2) {
        return (int) ((o2.getCost().subtract(o1.getCost())).doubleValue());
      }
    });

    return list;
  }

  /**
   * 去掉一级分类名称，若无下级的显示一级名称
   * @param ku
   * @param name
   * @return
   */
  private KuCustom geKuTitle(KuCustom ku, String name) {
    String title = ku.getTitle();
    int lenName = name.length()+2;
    if (title.length() > lenName) {
      ku.setTitle(title.substring(lenName));
    }
    return ku;
  }

  public static void main(String[] args) {
    System.out.println("sdfsdf三顿饭".substring(6));
    System.out.println("sdfsdf三顿饭".length());
    System.out.println(StringUtils.contains("办公用品->办公耗材类","耗材"));

    boolean s = ArrayUtils.contains("耗材->油及气体类".split("->"), "耗材");
    System.out.println(s);;

    List<Integer> numbers = Arrays.asList(1, 2, 3, 4, 5, 6, 7, 8, 9);
    numbers.parallelStream()
            .forEach(out::println);

    List<Integer> numbers2 = Arrays.asList(1, 2, 3, 4, 5, 6, 7, 8, 9);
    numbers2.parallelStream()
            .forEachOrdered(out::println);
  }
}
