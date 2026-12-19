package com.zhl.oa.model;

import java.math.BigDecimal;

/**
 *@ClassName PageModel
 *@Description PageModel
 *@Author zhangl
 *@Date 2020/7/27 
 *@Version 1.0
 **/
public class PageModel {
//  private int first; // 首页
//  private int last; // 尾页
//  private int next; // 下一页
//  private int prev; // 上一页
//  private int current; // 当前页
//  private int total; // 总数
//  private int size; // 每页数量

  private int begin;
  private int end;

  // 每页条数
  private int pageSize;
  // 当前页
  private int pageIndex;
  // 总页数
  private int totalPage;
  // 总条数
  private int totalCount;
  // 总金额
  private BigDecimal totalMoney;

  public PageModel() {
//    this.pageSize = PropUtil.getInt("pageModel.pageSize");
    this.pageIndex = 1;
  }

  public PageModel(Integer pageSize) {
    this.pageSize = pageSize;
//    this.pageIndex = pageIndex;
  }

  public int getPageSize() {
    return pageSize;
  }

  public void setPageSize(int pageSize) {
    this.pageSize = pageSize;
  }

  public int getPageIndex() {
    return pageIndex;
  }

  public void setPageIndex(int pageIndex) {
    this.pageIndex = pageIndex;
  }

  /**
   * 总页数
   * @return
   */
  public int getPageCount() {
    return (int)Math.ceil(this.getTotalCount()*1.0 / this.pageSize);
  }

  public int getTotalCount() {
    return totalCount;
  }

  public void setTotalCount(int totalCount) {
    this.totalCount = totalCount;
  }

  /**
   * 计算总页数
   * @return
   */
  public int getTotalPage() {
    return (int)Math.ceil(this.getTotalCount()*1.0 / this.pageSize);
  }

  public void setTotalPage(int totalPage) {
    this.totalPage = totalPage;
  }

  public int getBegin() {
    return (this.pageSize * (pageIndex - 1) + 1);
  }

  public void setBegin(int begin) {
    this.begin = begin;
  }

  public int getEnd() {
    return this.pageSize * pageIndex;
  }

  public void setEnd(int end) {
    this.end = end;
  }

  public BigDecimal getTotalMoney() {
    return totalMoney;
  }

  public void setTotalMoney(BigDecimal totalMoney) {
    this.totalMoney = totalMoney;
  }
}
