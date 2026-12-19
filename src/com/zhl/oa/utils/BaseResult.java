package com.zhl.oa.utils;

import java.util.Map;

/**
 * 公用返回模块
 *
 * @author zhanglong
 * @date 2020/2/26 9:48
 */
public class BaseResult {

  private Boolean status;
  private String msg;
  private String e;
  private Map<String, Object> data;
  private Integer pid;

  public BaseResult() {
    this.status = true;
  }

  /**
   *  成功+提示信息
   * @param msg 信息
   */
  public BaseResult(String msg) {
    this.status = true;
    this.msg = msg;
  }

  /**
   * 是否成功
   * @param flag
   */
  public BaseResult(boolean flag) {
    this.status = flag;
  }

  /**
   *
   * @param status 状态
   * @param msg 信息
   */
  public BaseResult(Boolean status, String msg) {
    this.status = status;
    this.msg = msg;
  }

  /**
   *
   * @param status 状态
   * @param data 数据
   */
  public BaseResult(Boolean status, Map data) {
    this.status = status;
    this.data = data;
  }

  /**
   *
   * @param status
   * @param msg
   * @param data
   */
  public BaseResult(Boolean status, String msg, Map data) {
    this.status = status;
    this.msg = msg;
    this.data = data;
  }

  /**
   *
   * @param status
   * @param msg
   * @param e
   */
  public BaseResult(Boolean status, String msg, String e) {
    this.status = status;
    this.msg = msg;
    this.e = e;
  }
  public Boolean getStatus() {
    return status;
  }

  public void setStatus(Boolean status) {
    this.status = status;
  }

  public String getMsg() {
    return msg;
  }

  public void setMsgFalse(String msg) {
    this.msg = msg;
    this.status = false;
  }

  public void setMsg(String msg) {
    this.msg = msg;
  }

  public void setMsg(String msg, boolean flag) {
    this.msg = msg;
    this.status = flag;
  }

  public String getE() {
    return e;
  }

  public void setE(String e) {
    this.e = e;
  }

  public Map<String, Object> getData() {
    return data;
  }

  public void setData(Map<String, Object> data) {
    this.data = data;
  }

  public Integer getPid() {
    return pid;
  }

  public void setPid(Integer pid) {
    this.pid = pid;
  }

  /**
   * 回滚事务并返回信息
   * @param br
   * @param notice
   * @return
   */
  public BaseResult rollBackNotice(BaseResult br, String notice) {

    br.setMsg(notice, false);
    OaUtil.rollBack();
    return br;
  }

  public BaseResult returnMsg(BaseResult br, String notice) {

    br.setMsg(notice, false);
    return br;
  }
}
