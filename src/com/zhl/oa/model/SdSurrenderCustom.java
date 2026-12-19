package com.zhl.oa.model;

/**
 * 合同投降
 * 
 * @author zhl
 * 
 * @date 2023-02-12
 */
public class SdSurrenderCustom extends SdSurrender {
    private Integer model;
    // 图片
    private String images;
    // 合同明细id
    private Integer conListId;

    public Integer getConListId() {
        return conListId;
    }

    public void setConListId(Integer conListId) {
        this.conListId = conListId;
    }

    public Integer getModel() {
        return model;
    }

    public void setModel(Integer model) {
        this.model = model;
    }

    public String getImages() {
        return images;
    }

    public void setImages(String images) {
        this.images = images;
    }
}