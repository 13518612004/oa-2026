package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2023-12-07
 */
public class SdZppgdCustom extends SdZppgd {

  private String createUser;
  private String bhaz;
  private Date yyDate;

  public Date getYyDate() {
    return yyDate;
  }

  public void setYyDate(Date yyDate) {
    this.yyDate = yyDate;
  }

  public String getBhaz() {
    return bhaz;
  }

  public void setBhaz(String bhaz) {
    this.bhaz = bhaz;
  }

  public String getCreateUser() {
    return createUser;
  }

  public void setCreateUser(String createUser) {
    this.createUser = createUser;
  }
}