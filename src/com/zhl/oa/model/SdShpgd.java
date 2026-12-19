package com.zhl.oa.model;

import java.util.Date;

/**
 * null
 * 
 * @author wcyong
 * 
 * @date 2024-01-07
 */
public class SdShpgd {
    private Integer id;

    private Integer postId;

    private String fwxz;

    private String bzpg;

    private Integer version;

    private String pgList;

    private String bgList;

    private Integer createUid;

    private Date createDate;

    private Integer updateUid;

    private Date updateDate;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getPostId() {
        return postId;
    }

    public void setPostId(Integer postId) {
        this.postId = postId;
    }

    public String getFwxz() {
        return fwxz;
    }

    public void setFwxz(String fwxz) {
        this.fwxz = fwxz == null ? null : fwxz.trim();
    }

    public String getBzpg() {
        return bzpg;
    }

    public void setBzpg(String bzpg) {
        this.bzpg = bzpg == null ? null : bzpg.trim();
    }

    public Integer getVersion() {
        return version;
    }

    public void setVersion(Integer version) {
        this.version = version;
    }

    public String getPgList() {
        return pgList;
    }

    public void setPgList(String pgList) {
        this.pgList = pgList == null ? null : pgList.trim();
    }

    public String getBgList() {
        return bgList;
    }

    public void setBgList(String bgList) {
        this.bgList = bgList == null ? null : bgList.trim();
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

    public Integer getUpdateUid() {
        return updateUid;
    }

    public void setUpdateUid(Integer updateUid) {
        this.updateUid = updateUid;
    }

    public Date getUpdateDate() {
        return updateDate;
    }

    public void setUpdateDate(Date updateDate) {
        this.updateDate = updateDate;
    }
}