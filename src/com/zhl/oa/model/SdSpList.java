package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2021-04-23
 */
public class SdSpList {
    private Integer id;

    private Integer ord;

    private Integer spId;

    private String name;

    private String roles;

    private Integer next;

    private Integer money1;

    private Integer money2;

    private Integer del;

    private Integer createUid;

    private Date createDate;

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

    public Integer getSpId() {
        return spId;
    }

    public void setSpId(Integer spId) {
        this.spId = spId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name == null ? null : name.trim();
    }

    public String getRoles() {
        return roles;
    }

    public void setRoles(String roles) {
        this.roles = roles == null ? null : roles.trim();
    }

    public Integer getNext() {
        return next;
    }

    public void setNext(Integer next) {
        this.next = next;
    }

    public Integer getMoney1() {
        return money1;
    }

    public void setMoney1(Integer money1) {
        this.money1 = money1;
    }

    public Integer getMoney2() {
        return money2;
    }

    public void setMoney2(Integer money2) {
        this.money2 = money2;
    }

    public Integer getDel() {
        return del;
    }

    public void setDel(Integer del) {
        this.del = del;
    }

    public Integer getCreateUid() {
        return createUid;
    }

    public void setCreateUid(Integer createUid) {
        this.createUid = createUid;
    }

    public Date getCreateDate() {
        return createDate;
    }

    public void setCreateDate(Date createDate) {
        this.createDate = createDate;
    }
}