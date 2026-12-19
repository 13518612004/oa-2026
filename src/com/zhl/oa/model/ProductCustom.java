package com.zhl.oa.model;

/**
 * ProductCustom
 * @author 张龙
 *
 */
public class ProductCustom extends Product {

	private Integer id;
	private Integer bl;
	private String danwei;
	// 单位
	private String uname;
	// 总库存
	private int kusum;

	private Double price;

	public String getUname() {
    return uname;
  }

  public void setUname(String uname) {
    this.uname = uname;
  }

  public int getKusum() {
    return kusum;
  }

  public void setKusum(int kusum) {
    this.kusum = kusum;
  }

  public String getDanwei() {
		return danwei;
	}

	public void setDanwei(String danwei) {
		this.danwei = danwei;
	}

	public Integer getBl() {
		return bl;
	}

	public void setBl(Integer bl) {
		this.bl = bl;
	}

	public Integer getId() {
		return id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

}
