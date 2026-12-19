/**
 *
 */
package com.zhl.oa.service;

import com.zhl.oa.model.Gate;
import com.zhl.oa.model.SdRoles;
import com.zhl.oa.model.Sortonehy;
import com.zhl.oa.model.User;

import java.util.Map;

/**
 * 账号登录接口
 */
public interface LoginService {

  /**
   * erp登录
   *
   * @param users 账号和密码
   * @return 登录状态
   * @throws Exception
   */
  Map<String, Object> erpLogin(User users) throws Exception;

  /**
   * 一卡易登录
   *
   * @param users
   * @return
   */
  Map<String, Object> cardLogin(User users) throws Exception;

  /**
   * 一卡易登录
   *
   * @param gate
   * @return
   */
  Gate getGate(Gate gate) throws Exception;

  /**
   * 根据用户id查询权限
   *
   * @param uid
   * @return
   */
  SdRoles getUserRoles(Integer uid);

  /**
   * 查询usr所在部门
   * @param ord
   * @return
   */
  Sortonehy queryUsrDept(Integer ord);

}
