package com.zhl.oa.model;

import java.io.Serializable;

/**
 * 用户信息
 * 
 * @author zhangl
 *
 */
public class User extends Gate implements Serializable {

	private static final long serialVersionUID = -4425089901056444553L;

	private Integer erpId;
	private String erpAccount;
	private String erpUserName;
	private String erpPassword;
	private String cardUser; 
	private String cardPassword;
	private String sessionId;
	
	public String getErpAccount() {
		return erpAccount;
	}

	public void setErpAccount(String erpAccount) {
		this.erpAccount = erpAccount;
	}

	public String getErpUserName() {
		return erpUserName;
	}

	public void setErpUserName(String erpUserName) {
		this.erpUserName = erpUserName;
	}

	public Integer getErpId() {
		return erpId;
	}

	public void setErpId(Integer erpId) {
		this.erpId = erpId;
	}

	public String getSessionId() {
		return sessionId;
	}

	public void setSessionId(String sessionId) {
		this.sessionId = sessionId;
	}

	public String getErpPassword() {
		return erpPassword;
	}

	public void setErpPassword(String erpPassword) {
		this.erpPassword = erpPassword;
	}

	public String getCardUser() {
		return cardUser;
	}

	public void setCardUser(String cardUser) {
		this.cardUser = cardUser;
	}

	public String getCardPassword() {
		return cardPassword;
	}

	public void setCardPassword(String cardPassword) {
		this.cardPassword = cardPassword;
	}

}
