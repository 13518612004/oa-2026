package com.zhl.oa.model;

/**
 * null
 * 
 * @author zhl
 * 
 * @String 2022-05-18
 */
public class SdVisit {
    private Integer ord;

    private String sessionId;

    private String username;

    private String name;

    private String uri;

    private String ip;

    private String visitDate;

    public Integer getOrd() {
        return ord;
    }

    public void setOrd(Integer ord) {
        this.ord = ord;
    }

    public String getSessionId() {
        return sessionId;
    }

    public void setSessionId(String sessionId) {
        this.sessionId = sessionId == null ? null : sessionId.trim();
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username == null ? null : username.trim();
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name == null ? null : name.trim();
    }

    public String getUri() {
        return uri;
    }

    public void setUri(String uri) {
        this.uri = uri == null ? null : uri.trim();
    }

    public String getIp() {
        return ip;
    }

    public void setIp(String ip) {
        this.ip = ip == null ? null : ip.trim();
    }

  public String getVisitDate() {
    return visitDate;
  }

  public void setVisitDate(String visitDate) {
    this.visitDate = visitDate;
  }

  @Override
    public String toString() {
        return "SdVisit{" +
                "ord=" + ord +
                ", sessionId='" + sessionId + '\'' +
                ", username='" + username + '\'' +
                ", name='" + name + '\'' +
                ", uri='" + uri + '\'' +
                ", ip='" + ip + '\'' +
                ", visitDate=" + visitDate +
                '}';
    }
}