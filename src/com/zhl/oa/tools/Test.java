package com.zhl.oa.tools;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.model.SdContractList;

public class Test {

  public static void main(String[] args) {
//    String json = "{'khmc':'孙悟空6','cxys':'535','qm':'602','dlys':'288','sybbz':'140','xybbz':'160','lbbz':'不开孔','lb':'34','jdf':'236','gq':'400','gqsl':'12','ltxh':'296','ltsl':'12','cz':'158'}";
    String json = "{'khmc':'孙悟空6','cxys':'535', 'sfqg':'99999'}";

    JSONObject jsonObject = JSON.parseObject(json);
//    SdContractList sdContractList = JSON.parseObject(json, SdContractList.class);
    SdContractList sdContractList = JSON.parseObject(json, SdContractList.class);
    System.out.println(sdContractList == null);
//    System.out.println(sdContractList.getKhmc());
//    sdContractList.setId(999);
    System.out.println("json串:"+JSON.toJSONString(sdContractList));
  }
}
