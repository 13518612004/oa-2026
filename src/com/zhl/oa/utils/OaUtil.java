
// ~ Package Declaration
// ==================================================

package com.zhl.oa.utils;

import com.zhl.oa.model.Gate;
import com.zhl.oa.model.SdRoles;
import com.zhl.oa.model.Sortonehy;
import org.apache.commons.lang3.ArrayUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.transaction.interceptor.TransactionAspectSupport;

import javax.servlet.http.HttpSession;
import java.io.UnsupportedEncodingException;
import java.math.BigDecimal;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.time.temporal.TemporalAdjusters;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

// ~ Comments
// ==================================================

/**
 * Oa通用方法.
 *
 * <pre>
 * 历史纪录：
 * 2019年5月29日 张龙
 * 	新建档案
 * </pre>
 *
 * @author <pre>
 * SD
 * 	张龙
 * PG
 * 	张龙
 * UT
 *
 * MA
 *         </pre>
 * @version $Rev$
 * <p>
 * <p/>
 * $Id$
 */
public class OaUtil {

  // ~ Static Fields
  // ==================================================

  // ~ Fields
  // ==================================================

  // ~ Constructors
  // ==================================================

  // ~ Methods
  // ==================================================

  public static void rollBack() {
    TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
  }

  /**
   * <pre>
   * 2019年5月29日 zhangl
   * 	事务回滚+返回提示信息
   * </pre>
   *
   * @param e
   * @return 系统错误信息
   */
  public static String rollBack(Exception e) {

    e.printStackTrace();
    TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
    String msg;

    LogUtil.debug("e1:"+e);
    LogUtil.debug("e2:"+e.getMessage());
    LogUtil.debug("e3:"+e.getMessage().substring(0,1));
    LogUtil.debug("e4:"+String.valueOf(e.getMessage().substring(0,1)).getBytes(StandardCharsets.UTF_8));


    msg = String.valueOf(e.getMessage().substring(0,1)).getBytes(StandardCharsets.UTF_8).length > 1 ? e.getMessage() : PropUtil.getMsg("999") + "==>" + e.getMessage();

    return msg;
  }

  /**
   * <pre>
   * 2019年5月29日 zhangl
   * 	返回登录信息
   * </pre>
   *
   * @param session
   * @return
   */
  public static Gate getUser(HttpSession session) {

    return (Gate) session.getAttribute("gate");
  }

  /**
   * <pre>
   * 2019年6月3日 zhangl
   * 	获取uid
   * </pre>
   *
   * @param session
   * @return
   */
  public static int getUId(HttpSession session) {

    return getUser(session).getOrd();
  }

  /**
   * 获取登录人姓名
   * @param session
   * @return
   */
  public static String getUname(HttpSession session) {

    return getUser(session).getName();
  }

  /**
   * 查询所在部门
   * @param session
   * @return
   */
  public static Sortonehy getDept(HttpSession session) {
    Object object = session.getAttribute("dept");
    return (object == null) ? new Sortonehy() : (Sortonehy) object;
  }

  /**
   * 查询部门名称
   * @param session
   * @return
   */
  public static String getDeptName(HttpSession session) {
    return getDept(session).getSort1();
  }

  /**
   * <pre>
   * 2019年9月20日 zhangl
   * 	查询目标字符串中是否包含被查询字符
   * </pre>
   *
   * @param bcStr 被查字符串
   * @param mbStr 目标字符
   * @return true:包含； false：不包含
   */
  public static boolean contains(String bcStr, String mbStr) {

    boolean res = false;
    if (bcStr != null) {
      res = ArrayUtils.contains(bcStr.split(","), mbStr);
      LogUtil.debug("字符查询结果：" + res);
    }
    return res;
  }

  /**
   * <pre>
   * 2019年12月7日 zhangl
   * 	查询权限prop中的uid
   * </pre>
   *
   * @param key
   * @param uid
   * @return
   */
  public static boolean roleContains(String key, Integer uid) {

    boolean res = false;

    String bcStr = PropUtil.getString(CodeUtil.PROP_ROLE, key);

    if (bcStr != null) {
      res = ArrayUtils.contains(bcStr.split(","), uid.toString());
      LogUtil.debug("字符查询结果：" + res);
    }
    return res;
  }

  /**
   * <pre>
   * 2019年9月24日 zhangl
   * 	查询被查的对象是否在对应role.properties文件中
   * </pre>
   *
   * @param key 键
   * @param id  值
   * @return
   */
  public static boolean containsRole(String key, Integer id) {

    boolean result = false;
    String roleStr = PropUtil.getString(CodeUtil.PROP_ROLE, key);
    if (StringUtils.isNotEmpty(roleStr)) {
      result = contains(roleStr, id + "");
    }
    return result;
  }

  /**
   * 获取用户权限
   *
   * @param session
   * @return
   */
  public static SdRoles getRole(HttpSession session) {
    SdRoles sdRole =  (SdRoles) session.getAttribute("role");
    return sdRole == null ? new SdRoles() : sdRole;
  }

  /**
   * 判断是否有权限
   *
   * @param roleStr
   * @return
   */
  public static boolean hasRole(String roleStr) {
    return StringUtils.isNotEmpty(roleStr);
  }

  /**
   * <pre>
   * description: 判断是否有权限(0：所有权限)
   * author: zhanglong
   * date: 2020/4/27 10:53
   * </pre>
   *
   * @param  roleScope 权限范围
   * @param  target 目标
   * @return boolean
   **/
  public static boolean hasRole(String roleScope, Integer target) {

    if (StringUtils.isEmpty(roleScope) || target == null) {
      return false;
    }
    // 如果被查权限为“0”，则有权限，否则判断是否包含目标字符
    if (CodeUtil.ZERO_STR.equals(roleScope)) {
      return true;
    }
    else {
      return contains(roleScope, target+"");
    }
  }

  /**
   * <pre>
   * description: 将以逗号分割的字符串转换为list
   * author: zhanglong
   * date: 2020/4/25 17:42
   * </pre>
   *
   * @param  str
   * @return java.util.List<java.lang.String>
   **/
  public static List<String> parseStringToList(String str) {

    List<String> list = new ArrayList<>();

    // 如果获取的值不为空并且不等于“0”,则返回List<String>
    if (str != null && !str.equals(CodeUtil.ZERO_STR)) {
//      for (String a: str.split(",")) {
//        list.add(a);
//      }
      list = Arrays.asList(str.split(","));
    }
    else if (str.equals("")) {
      list = new ArrayList<>();
    }

    return  list;
  }

  /**
   * String串转list
   * @param str
   * @return
   */
  public static List parseStoL(String str) {
    return  Arrays.asList(StringUtils.split(str, ","));
  }

  /**
   * <pre>
   * description: 计算挂车前悬/后悬
   * author: zhanglong
   * date: 2020/4/19 16:17
   * </pre>
   *
   * @param
   * @return void
   **/
  public static void calcGcParam() {
    Scanner sc = new Scanner(System.in);
    System.out.println("请输入回转半径（mm）：");
    float qhzbj = sc.nextFloat(); // 读取前回转半径
    System.out.println("请输入牵引车宽度（mm）：");
    float qyck = sc.nextFloat(); // 读取牵引车宽度
    System.out.println("前/后悬（mm）：" + (int) (Math.sqrt(Math.pow(qhzbj, 2) - Math.pow((qyck / 2), 2))));
  }

  /**
   * 返回遮盖手机号码，如135****5678
   * @param tel
   * @return
   */
  public static String getCoverTel(String tel) {
    String newTel = "";
    if (StringUtils.isNotEmpty(tel) && tel.length() > 7) {
      StringBuffer sb = new StringBuffer(StringUtils.left(tel, 3));
      sb.append("****")
              .append(StringUtils.right(tel, 4));
      newTel = sb.toString();
    }
    return newTel;
  }

  /**
   * 生成最新编号
   * @param cMaxNo
   * @param head
   * @return
   */
  public static String generateNo(String cMaxNo, String head) {
      String currentDateStr = head + DateUtil.formatDateUnPattern();
      LogUtil.debug("当前编号："+cMaxNo);
      if (null == cMaxNo) {
        cMaxNo =  currentDateStr + "001";
      }
      else {
        int no = (Integer.valueOf(StringUtils.right(cMaxNo, 3))) + 1;
        cMaxNo = currentDateStr + StringUtils.leftPad(no+"", 3, "0");;
      }
      return cMaxNo;
  }

  /**
   * 去除字符串中的空格、回车、换行符、制表符
   * @param str
   * @return
   */
  public static String replaceBlank(String str) {
    String dest = "";
    if (str!=null) {
      Pattern p = Pattern.compile("\\s*|\\t|\\r|\\n");
      Matcher m = p.matcher(str);
      dest = m.replaceAll("");
    }
    return dest;
  }

  /**
   * 把字符转换为UTF-8格式
   * @param str
   * @return
   */
  public static String getUtf8String(String str) {
    if (null == str) {
      return "";
    }

    byte[] bytes = str.getBytes();
    String s = null;
    String s1 = null;
    try {
      s = new String(bytes, "UTF-8");
      s1 = new String(s.getBytes("UTF-8"), "UTF-8");
    } catch (UnsupportedEncodingException e) {
      throw new RuntimeException(e);
    }
    return s1;
  }

  /**
   * null返回无
   * @param str
   * @return
   */
  public static String getPzName(String str) {
    return (null == str) ? "无" : str;
  }

  /**
   * 返回是否
   * @param flag 当前值
   * @param s 是的判断
   * @return
   */
  public static String getSF(int flag, int s) {
    return (flag == s) ? "是" : "否";
  }

  /**
   * 返回字符串或空
   * @param str
   * @return
   */
  public static String getStr(String str) {
    return (null == str) ? "" : str;
  }

  /**
   * 根据合同号或取年份
   * @param contractNo
   * @return yyyy(nll->1970)
   */
  public static String getContractNoYear(String contractNo) {
    return null == contractNo ? "1970" : StringUtils.contains(contractNo, "D") ? StringUtils.substring(contractNo, 1, 5) :  StringUtils.substring(contractNo, 0, 4);
  }

  /**
   * 获取当前月的第一天
   * @return yyyy-MM-dd
   */
  public static String getFirstDayOfMonth() {
    LocalDate today = LocalDate.now();
    // 使用
    LocalDate localDate = today.with(TemporalAdjusters.firstDayOfMonth());
    return localDate.toString();
  }

  /**
   * 获取输入日期所在月的第一天
   * @param date
   * @return
   */
  public static String getFirstDayOfMonth(String date) {
    LocalDate today = LocalDate.parse(date);
    // 使用
    LocalDate localDate = today.with(TemporalAdjusters.firstDayOfMonth());
    return localDate.toString();
  }

  /**
   * 获取两个日期天数差
   * @param dateBegin
   * @param dateEnd
   * @return
   */
  public static String getDifferInDays(Date dateBegin, Date dateEnd) {
    long differenceInMilli = dateEnd.getTime() - dateBegin.getTime();
    int differenceInDays = (int) (differenceInMilli / (1000*60*60*24));
    return differenceInDays + "天";
  }

  /**
   * 只保留中文字符，移除数字、空格、字母、符号等
   * @param str 原始字符串
   * @return 纯中文
   */
  public static String keepChineseOnly(String str) {
    if (str == null || str.isEmpty()) {
      return "";
    }
    return str.replaceAll("[^\\u4e00-\\u9fa5]", "");
//    return str.replaceAll("[^a-zA-Z0-9\\u4e00-\\u9fa5]", "");
  }

  public static String trimAllSpace(Object obj) {
    if (obj == null) {
      return "";
    }
    else {
      return trimAllSpace(obj.toString());
    }
  }

  public static String trimAllSpace(String str) {
    if (str == null || str.isEmpty()) {
      return "";
    }
//    return str.replaceAll("[^\\u4e00-\\u9fa5]", "");
    return str.replaceAll("[^a-zA-Z0-9\\u4e00-\\u9fa5]", "");
  }

  /**
   * Obje
   * @param obj
   * @return
   */
  public static BigDecimal objToBigdecimal(Object obj) {
    if (obj == null) {
      return BigDecimal.ZERO;
    }
    else if (StringUtils.isEmpty(obj.toString())) {
      return BigDecimal.ZERO;
    }
    else {
      return new BigDecimal(obj.toString());
    }
  }


  public static void main(String[] args) {
    System.out.println(getFirstDayOfMonth("2024-04-09"));
  }
}
