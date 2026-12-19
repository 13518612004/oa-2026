package com.zhl.oa.service;

import com.zhl.oa.model.SdDataFile;
import com.zhl.oa.utils.BaseResult;

import java.util.Map;

/**
 * 成本核算
 */
public interface CostService {

 /**
  * 读取Excel数据，导入入库成本
  * @param costData
  * @return
  */
 Map<String, Object> updateKuinCost(Map<String, Object> costData);

 Map<String, Object> updateKuinCostNew(Map<String, Object> costData) ;

 /**
  * 上传下盘件完成合同号
  * @param costData
  * @return
  */
 BaseResult uploadConNos(Map<String, Object> costData);

 /**
  * 上传提车合同号
  * @param costData
  * @return
  */
 BaseResult uploadTcConNos(Map<String, Object> costData);

 /**
  * 获取文件路径
  * @param sdDataFile
  * @return
  */
 String queryFileName(SdDataFile sdDataFile);

}
