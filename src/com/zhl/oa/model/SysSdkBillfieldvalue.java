package com.zhl.oa.model;

/**
 * null
 * 
 * @author zhl
 * 
 * @date 2022-11-21
 */
public class SysSdkBillfieldvalue extends SysSdkBillfieldvalueKey {
    private Integer iord;

    private Integer fieldid;

    private String value;

    private String bigvalue;

    public Integer getIord() {
        return iord;
    }

    public void setIord(Integer iord) {
        this.iord = iord;
    }

    public Integer getFieldid() {
        return fieldid;
    }

    public void setFieldid(Integer fieldid) {
        this.fieldid = fieldid;
    }

    public String getValue() {
        return value;
    }

    public void setValue(String value) {
        this.value = value == null ? null : value.trim();
    }

    public String getBigvalue() {
        return bigvalue;
    }

    public void setBigvalue(String bigvalue) {
        this.bigvalue = bigvalue == null ? null : bigvalue.trim();
    }
}