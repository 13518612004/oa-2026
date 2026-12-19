package com.zhl.oa.model;

import java.math.BigDecimal;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2019-08-19
 */
public class Sortonehy {
    private Integer id;

    private Integer ord;

    private String sort1;

    private Integer gate1;

    private Integer gate2;

    private Integer id1;

    private Integer deepth;

    private Integer del;

    private BigDecimal nowmoney;

    private Integer isstop;

    private String color;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getOrd() {
        return ord;
    }

    public void setOrd(Integer ord) {
        this.ord = ord;
    }

    public String getSort1() {
        return sort1;
    }

    public void setSort1(String sort1) {
        this.sort1 = sort1 == null ? null : sort1.trim();
    }

    public Integer getGate1() {
        return gate1;
    }

    public void setGate1(Integer gate1) {
        this.gate1 = gate1;
    }

    public Integer getGate2() {
        return gate2;
    }

    public void setGate2(Integer gate2) {
        this.gate2 = gate2;
    }

    public Integer getId1() {
        return id1;
    }

    public void setId1(Integer id1) {
        this.id1 = id1;
    }

    public Integer getDeepth() {
        return deepth;
    }

    public void setDeepth(Integer deepth) {
        this.deepth = deepth;
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
    }

    public BigDecimal getNowmoney() {
        return nowmoney;
    }

    public void setNowmoney(BigDecimal nowmoney) {
        this.nowmoney = nowmoney;
    }

    public Integer getIsstop() {
        return isstop;
    }

    public void setIsstop(Integer isstop) {
        this.isstop = isstop;
    }

    public String getColor() {
        return color;
    }

    public void setColor(String color) {
        this.color = color == null ? null : color.trim();
    }
}