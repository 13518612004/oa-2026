package com.zhl.oa.model;

import java.util.List;

public class SdPassCustom extends SdPass {
  // 合同号
  private List<String> conNos;

  // 登录者
  private String uname;

  public String getUname() {
    return uname;
  }

  public void setUname(String uname) {
    this.uname = uname;
  }

  public List<String> getConNos() {
    return conNos;
  }

  public void setConNos(List<String> conNos) {
    this.conNos = conNos;
  }

}
