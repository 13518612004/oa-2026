
// ~ Package Declaration
// ==================================================

package com.zhl.oa.service;

import com.zhl.oa.model.*;
import com.zhl.oa.utils.BaseResult;

import java.util.List;
import java.util.Map;

// ~ Comments
// ==================================================

/**
 * 公共service.
 *
 * <pre>
 * 历史纪录：
 * 2019年4月13日 张龙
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
 * </pre>
 * @version $Rev$
 * <p>
 * <p/> $Id$
 */
public interface CommonService {

  // ~ Static Fields
  // ==================================================

  // ~ Methods
  // ==================================================

  /**
   * <pre>
   * 2019年4月13日 zhangl
   * 	根据类别查询列表（计量单位、销售大区等）
   * </pre>
   *
   * @param gate2
   * @return
   */
  List<Sortonehy> getSortonehy(int gate2);

  /**
   * 根据条件查询类别表（例如：大区）
   *
   * @param sortonehy
   * @return
   */
  List<Sortonehy> getSortonehy(Sortonehy sortonehy);

  /**
   * <pre>
   * 2019年9月20日 zhangl
   * 	查询审批记录
   * </pre>
   *
   * @param ord
   * @return
   */
  List<SdSpDetail> getSpDetails(Integer ord);

  /**
   * 上传图片
   *
   * @param imagesCustom 图片对象
   * @return
   */
  BaseResult uploadImg(SdImagesCustom imagesCustom);

  /**
   * 查询上传图片
   *
   * @param id
   * @return
   */
  SdImagesCustom getImageById(Integer id);

  /**
   * 修改上传的图片
   * @param images
   * @param modelId 模块id
   * @param funId 功能id
   * @param uid
   */
  void updateImages(String images, Integer modelId, Integer funId, Integer uid);

  /**
   * 根据功能id查询图片id
   *
   * @param funId
   * @param modelId
   * @return
   */
  List<Integer> getImageIds(Integer funId, Integer modelId);

  /**
   * 获取审批数量
   *
   * @param uid
   * @return
   */
  Map<String, Object> getSpCount(Integer uid);

  /**
   * 判断是否有审批权限
   *
   * @param uid
   * @return
   */
  boolean hasSpRole(Integer uid);

  /**
   * <pre>
   * description: 根据客户名查询客户
   * author: zhanglong
   * date: 2020/5/7 11:12
   * </pre>
   *
   * @param  khmc
   * @return java.util.List<com.zhl.oa.model.Tel>
   **/
  List<Tel> getCompany(String khmc);

  /**
   * 根据权限字符串拼接查询sql片段
   * @param roles
   * @return
   */
  String getQueryPart(String roles);

  /**
   * 查询销售人员
   * @return
   */
  List<Gate> querySaleUsers();

  /**
   * 查询所有物料分类
   * @return
   */
  String queryMenus();

  /**
   * 查询领料单位
   * @return
   */
  List<Sortonehy> queryLldw();

  /**
   * 新增访问记录
   * @param visit
   */
  void recordDoFilter(SdVisit visit);

  /**
   * 读取前一天的记录写到数据库
   */
  void createVisit();

  /**
   * 新增和查询出门证
   * @param sdPass
   * @return
   */
  String createQueryPass(SdPass sdPass);

  /**
   * 根据合同号查询出门证
   * @param contractNo
   * @return
   */
  SdPass queryCmzByNo(String contractNo);

  /**
   * 修改打印数据
   * @param sdPassCustom
   * @return
   */
  BaseResult updateCmzPrt(SdPassCustom sdPassCustom);

  /**
   * 根据审批id查询审批流程
   * @param spId
   * @return
   */
  List<SdSpListCustom> querySpList(int spId);

  /**
   * 查询审批顺序列表
   * @param appProcessCustom
   * @return
   */
  List<SdAppProcessCustom> queryAppProcessList(SdAppProcessCustom appProcessCustom);

  /**
   * 修改登录信息
   * @param gate
   */
  void updateGateLoginfo(Gate gate);

  /**
   * 根据合同号查询对应的维修列表
   * @param contractNo
   * @return
   */
  String queryWxInfo(String contractNo);
}
