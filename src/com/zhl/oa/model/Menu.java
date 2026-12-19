package com.zhl.oa.model;

/**
 * 物料分类
 * 
 * @author 张龙
 * 
 * @date 2018-12-24
 */
public class Menu {
    private Integer id;

    private Integer id1;

    private String menuname;

    private Integer gate1;

    private Integer gate2;

    private Integer pricemode;

    private Integer toproduct;

    private String userList;

    private Integer haschild;

    private Integer protosame;

    private String userList1;

    private String fullids;

    private String fullpath;

    private Integer fullsort;

    private Integer deep;

    private Integer rootid;

    private String jcname;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getId1() {
        return id1;
    }

    public void setId1(Integer id1) {
        this.id1 = id1;
    }

    public String getMenuname() {
        return menuname;
    }

    public void setMenuname(String menuname) {
        this.menuname = menuname == null ? null : menuname.trim();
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

    public Integer getPricemode() {
        return pricemode;
    }

    public void setPricemode(Integer pricemode) {
        this.pricemode = pricemode;
    }

    public Integer getToproduct() {
        return toproduct;
    }

    public void setToproduct(Integer toproduct) {
        this.toproduct = toproduct;
    }

    public String getUserList() {
        return userList;
    }

    public void setUserList(String userList) {
        this.userList = userList == null ? null : userList.trim();
    }

    public Integer getHaschild() {
        return haschild;
    }

    public void setHaschild(Integer haschild) {
        this.haschild = haschild;
    }

    public Integer getProtosame() {
        return protosame;
    }

    public void setProtosame(Integer protosame) {
        this.protosame = protosame;
    }

    public String getUserList1() {
        return userList1;
    }

    public void setUserList1(String userList1) {
        this.userList1 = userList1 == null ? null : userList1.trim();
    }

    public String getFullids() {
        return fullids;
    }

    public void setFullids(String fullids) {
        this.fullids = fullids == null ? null : fullids.trim();
    }

    public String getFullpath() {
        return fullpath;
    }

    public void setFullpath(String fullpath) {
        this.fullpath = fullpath == null ? null : fullpath.trim();
    }

    public Integer getFullsort() {
        return fullsort;
    }

    public void setFullsort(Integer fullsort) {
        this.fullsort = fullsort;
    }

    public Integer getDeep() {
        return deep;
    }

    public void setDeep(Integer deep) {
        this.deep = deep;
    }

    public Integer getRootid() {
        return rootid;
    }

    public void setRootid(Integer rootid) {
        this.rootid = rootid;
    }

    public String getJcname() {
        return jcname;
    }

    public void setJcname(String jcname) {
        this.jcname = jcname == null ? null : jcname.trim();
    }
}