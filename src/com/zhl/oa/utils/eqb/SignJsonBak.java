package com.zhl.oa.utils.eqb;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.utils.PropUtil;

public class SignJsonBak {

  /**
   * 获取供需方盖章坐标
   *
   * @param keywordPositions
   * @return
   */
  private static JSONObject getPosition(JSONObject keywordPositions) {
    JSONObject position = new JSONObject();
    JSONObject data = keywordPositions.getJSONObject("data");
    JSONArray keywordPos = data.getJSONArray("keywordPositions");
    // 供方
    JSONObject keywordG = keywordPos.getJSONObject(0);
    JSONObject positionG = keywordG.getJSONArray("positions").getJSONObject(0);
    // 供方坐标
    JSONObject gzb = new JSONObject();
    // 页码
    gzb.put("pageNum", positionG.getInteger("pageNum"));
    JSONObject coordinate = positionG.getJSONArray("coordinates").getJSONObject(0);
    gzb.put("positionX", coordinate.getInteger("positionX") + 130);
    gzb.put("positionY", coordinate.getInteger("positionY") - 25);
    position.put("gzb", gzb);

    // 需方
    JSONObject keywordX = keywordPos.getJSONObject(1);
    JSONObject positionX = keywordX.getJSONArray("positions").getJSONObject(0);
    // 需方坐标
    JSONObject xzb = new JSONObject();
    // 页码
    xzb.put("pageNum", positionX.getInteger("pageNum"));
    JSONObject coordinateX = positionX.getJSONArray("coordinates").getJSONObject(0);
    xzb.put("positionX", coordinateX.getInteger("positionX") + 130);
    xzb.put("positionY", coordinateX.getInteger("positionY") - 25);
    position.put("xzb", xzb);
    return position;
  }

  /**
   * 公司签署参数
   *
   * @param fileId
   * @param fileName
   * @param keywordPositions
   * @param company
   * @param mobile
   * @return
   */
  public static String getCompanyJson(String fileId, String fileName, JSONObject keywordPositions, String company, String mobile, String customer) {
    JSONObject position = getPosition(keywordPositions);
    JSONObject gzb = position.getJSONObject("gzb");
    JSONObject xzb = position.getJSONObject("xzb");
    String str = "{\n" +
            "    \"docs\": [\n" +
            "        {\n" +
            "            \"fileId\": \"" + fileId + "\",\n" +
            "            \"fileName\": \"" + fileName + ".pdf\"\n" +
            "        }\n" +
            "    ],\n" +
            "    \"signFlowConfig\": {\n" +
            "        \"signFlowTitle\": \"首达汽车合同签署\",\n" +
            "        \"autoFinish\": true,\n" +
            "        \"noticeConfig\": {\n" +
            "            \"noticeTypes\": \"1,2\"\n" +
            "        },\n" +
//            "        \"notifyUrl\": \"请设置异步回调地址，以http/https开头\",\n" +
            "        \"redirectConfig\": {\n" +
//            "            \"redirectUrl\": \"请设置重定向跳转地址，例如：https://www.esign.cn/\"\n" +
//            "            \"redirectUrl\": \"http://www.shoudaqiche.com/\"\n" +
            "        }\n" +
            "    },\n" +
            "    \"signers\": [\n" +
            "        {\n" +
            "            \"signConfig\": {\n" +
            "                \"signOrder\": 1\n" +
            "            },\n" +
            "            \"signerType\": 1,\n" +
            "            \"signFields\": [\n" +
            "                {\n" +
            "                    \"customBizNum\": \"自定义编码001\",\n" +
            "                    \"signFieldType\": 0,\n" +
            "                    \"fileId\": \"" + fileId + "\",\n" +
            "                    \"normalSignFieldConfig\": {\n" +
            "                        \"autoSign\": true,\n" +
            "                        \"signFieldStyle\": 1,\n" +
            "                         \"assignedSealId\": \"" + PropUtil.getString("eqb.assignedSealId") + "\",\n" +
            "                        \"signFieldPosition\": {\n" +
            "                           \"positionPage\": \"" + gzb.getInteger("pageNum") + "\",\n" +
            "                           \"positionX\": " + gzb.getInteger("positionX") + ",\n" +
            "                           \"positionY\": " + gzb.getInteger("positionY") + "\n" +
            "                        }\n" +
            "                    },\n" +
            "                    \"signDateConfig\": {\n" +
            "                       \"dateFormat\": \"yyyy年MM月dd日\",\n" +
            "                        \"showSignDate\": 1\n" +
            "                    }" +
            "                }\n" +
            "            ]\n" +
            "        },\n" +
            "        {\n" +
            "            \"orgSignerInfo\": {\n" +
            "                \"orgName\": \"" + company + "\",\n" +
//            "                \"orgInfo\": {\n" +
//            "                    \"orgIDCardNum\": \"请设置企业用户的统一社会信用代码\",\n" +
//            "                    \"orgIDCardType\": \"CRED_ORG_USCC\"\n" +
//            "                },\n" +
            "                \"transactorInfo\": {\n" +
            "                    \"psnAccount\": \"" + mobile + "\",\n" +
            "                    \"psnInfo\": {\n" +
            "                        \"psnName\": \"" + customer + "\"\n" +
            "                    }\n" +
            "                }\n" +
            "            },\n" +
            "            \"signConfig\": {\n" +
            "                \"forcedReadingTime\": 10,\n" +
            "                \"signOrder\": 2\n" +
            "            },\n" +
            "            \"signerType\": 1,\n" +
            "            \"signFields\": [\n" +
            "                {\n" +
            "                    \"customBizNum\": \"自定义编码001\",\n" +
            "                    \"signFieldType\": 0,\n" +
            "                    \"fileId\": \"" + fileId + "\",\n" +
            "                    \"normalSignFieldConfig\": {\n" +
            "                        \"signFieldStyle\": 1,\n" +
            "                        \"signFieldPosition\": {\n" +
            "                           \"positionPage\": \"" + xzb.getInteger("pageNum") + "\",\n" +
            "                           \"positionX\": " + xzb.getInteger("positionX") + ",\n" +
            "                           \"positionY\": " + xzb.getInteger("positionY") + "\n" +
            "                        }\n" +
            "                    },\n" +
            "                    \"signDateConfig\": {\n" +
            "                       \"dateFormat\": \"yyyy年MM月dd日\",\n" +
            "                        \"showSignDate\": 1\n" +
            "                    }" +
            "                }\n" +
            "            ]\n" +
            "        }\n" +
            "    ]\n" +
            "}";
            /*"{\n" +
            "         \"docs\": [\n" +
            "         {\n" +
            "            \"fileId\": \"" + fileId + "\",\n" +
            "            \"fileName\": \"" + fileName + "\"\n" +
            "         }\n" +
            "         ],\n" +
            "         \"signFlowConfig\": {\n" +
            "           \"signFlowTitle\": \"首达汽车合同签署\",\n" +
            "           \"autoStart\": true,\n" +
            "           \"autoFinish\": true,\n" +
            "           \"signConfig\": {\n" +
            "              \"availableSignClientTypes\": \"1\",\n" +
            "              \"showBatchDropSealButton\": true\n" +
            "         },\n" +
            "         \"noticeConfig\": {\n" +
            "            \"noticeTypes\": \"1,2\"\n" +
            "         },\n" +
            "         \"notifyUrl\": \"请设置异步回调地址，以http开始\",\n" +
            "         \"redirectConfig\": {\n" +
            "           \"redirectUrl\": \"请设置重定向地址，以http开始\"\n" +
            "         }\n" +
            "       },\n" +
            "       \"signers\": [\n" +
            "         {\n" +
            "           \"orgSignerInfo\": {\n" +
            "           \"orgName\": \"" + company + "\",\n" +
            "           \"transactorInfo\": {\n" +
            "           \"psnAccount\": \"" + mobile + "\"\n" +
            "         }\n" +
            "    },\n" +
            "      \"signConfig\": {\n" +
            "      \"forcedReadingTime\": 10,\n" +
            "       \"signOrder\": 2\n" +
            "    },\n" +
            "      \"signerType\": 1,\n" +
            "            \"signFields\": [\n" +
            "      {\n" +
            "        \"customBizNum\": \"需方\",\n" +
            "              \"fileId\": \"" + fileId + "\",\n" +
            "              \"normalSignFieldConfig\": {\n" +
            "        \"signFieldPosition\": {\n" +
            "          \"positionPage\": \"" + xzb.getInteger("pageNum") + "\",\n" +
            "                  \"positionX\": " + xzb.getInteger("positionX") + ",\n" +
            "                  \"positionY\": " + xzb.getInteger("positionY") + "\n" +
            "        },\n" +
            "        \"signFieldStyle\": 1\n" +
            "      }\n" +
            "      }\n" +
            "   ]\n" +
            "    },{\n" +
            "      \"orgSignerInfo\": {\n" +
            "        \"orgName\": \"" + company + "\",\n" +
            "                \"transactorInfo\": {\n" +
            "          \"psnAccount\": \"" + mobile + "\"\n" +
            "        }\n" +
            "      },\n" +
            "      \"signConfig\": {\n" +
            "        \"forcedReadingTime\": 10,\n" +
            "                \"signOrder\": 2\n" +
            "      },\n" +
            "      \"signerType\": 1,\n" +
            "              \"signFields\": [\n" +
            "      {\n" +
            "        \"customBizNum\": \"需方\",\n" +
            "              \"fileId\": \"" + fileId + "\",\n" +
            "              \"normalSignFieldConfig\": {\n" +
            "        \"signFieldPosition\": {\n" +
            "          \"positionPage\": \"" + xzb.getInteger("pageNum") + "\",\n" +
            "                  \"positionX\": " + xzb.getInteger("positionX") + ",\n" +
            "                  \"positionY\": " + xzb.getInteger("positionY") + "\n" +
            "        },\n" +
            "        \"signFieldStyle\": 1\n" +
            "      }\n" +
            "      }\n" +
            "   ]\n" +
            "    }\n" +
            "   ,\n" +
            "    {\n" +
            "      \"orgSignerInfo\": {\n" +
            "        \"orgName\": \"山东首达汽车制造有限公司\",\n" +
            "        \"transactorInfo\": {\n" +
            "          \"psnAccount\": \"" + mobile + "\"\n" +
            "        }\n" +
            "      },\n" +
            "      \"signConfig\": {\n" +
            "        \"forcedReadingTime\": 10,\n" +
            "        \"signOrder\": 2\n" +
            "      },\n" +
            "      \"signerType\": 1,\n" +
            "      \"signFields\": [\n" +
            "        {\n" +
            "          \"customBizNum\": \"供方\",\n" +
            "          \"fileId\": \"" + fileId + "\",\n" +
            "          \"normalSignFieldConfig\": {\n" +
            "            \"signFieldPosition\": {\n" +
            "                 \"positionPage\": \"" + gzb.getInteger("pageNum") + "\",\n" +
            "                  \"positionX\": " + gzb.getInteger("positionX") + ",\n" +
            "                  \"positionY\": " + gzb.getInteger("positionY") + "\n" +
            "            },\n" +
            "            \"signFieldStyle\": 1,\n" +
            "            \"assignedSealId\": \"7d6a7605-b787-4420-8e25-c2a2065eb2d7\"\n" +
            "          }\n" +
            "        }\n" +
            "      ]\n" +
            "    }" +
            " ]\n" +
            "}";*/
    return str;
  }

  /**
   * 个人签署
   *
   * @param fileId
   * @param fileName
   * @param keywordPositions
   * @return
   */
  public static String getPersonJson(String fileId, String fileName, JSONObject keywordPositions, String customer, String mobile) {
    JSONObject position = getPosition(keywordPositions);
    JSONObject gzb = position.getJSONObject("gzb");
    JSONObject xzb = position.getJSONObject("xzb");
    /*String str = "{\n" +
            "  \"signFlowConfig\": {\n" +
            "    \"autoFinish\": true,\n" +
            "    \"signFlowTitle\": \"首达汽车销售合同签署\"\n" +
            "  },\n" +
            "  \"signers\": [\n" +
            "    {\n" +
            "      \"signFields\": [\n" +
            "        {\n" +
            "          \"normalSignFieldConfig\": {\n" +
            "            \"signFieldPosition\": {\n" +
            "                  \"positionPage\": \"" + xzb.getInteger("pageNum") + "\",\n" +
            "                  \"positionX\": " + xzb.getInteger("positionX") + ",\n" +
            "                  \"positionY\": " + xzb.getInteger("positionY") + "\n" +
            "            },\n" +
            "            \"signFieldStyle\": 1\n" +
            "          },\n" +
            "          \"customBizNum\": \"" + fileName + "\",\n" +
            "          \"fileId\": \"" + fileId + "\"\n" +
            "        }\n" +
            "      ],\n" +
            "      \"signerType\": 0,\n" +
            "      \"psnSignerInfo\": {\n" +
            "        \"psnInfo\": {\n" +
            "          \"psnName\": \"" + customer + "\"\n" +
            "        },\n" +
            "        \"psnAccount\": \"" + mobile + "\"\n" +
            "      },\n" +
            "      \"noticeConfig\": {\n" +
            "        \"noticeTypes\": \"1\"\n" +
            "      }\n" +
            "    },\n" +
            "    {\n" +
            "      \"orgSignerInfo\": {\n" +
            "        \"orgName\": \"山东首达汽车制造有限公司\",\n" +
            "        \"transactorInfo\": {\n" +
            "          \"psnAccount\": \"" + mobile + "\"\n" +
            "        }\n" +
            "      },\n" +
            "      \"signConfig\": {\n" +
            "        \"forcedReadingTime\": 10,\n" +
            "        \"signOrder\": 1\n" +
            "      },\n" +
            "      \"signerType\": 0,\n" +
            "      \"signFields\": [\n" +
            "        {\n" +
            "          \"customBizNum\": \"供方\",\n" +
            "          \"fileId\": \"" + fileId + "\",\n" +
            "          \"normalSignFieldConfig\": {\n" +
            "            \"signFieldPosition\": {\n" +
            "                 \"positionPage\": \"" + gzb.getInteger("pageNum") + "\",\n" +
            "                  \"positionX\": " + gzb.getInteger("positionX") + ",\n" +
            "                  \"positionY\": " + gzb.getInteger("positionY") + "\n" +
            "            },\n" +
            "            \"signFieldStyle\": 1,\n" +
            "            \"assignedSealId\": \"7d6a7605-b787-4420-8e25-c2a2065eb2d7\"\n" +
            "          }\n" +
            "        }\n" +
            "      ]\n" +
            "    }\n" +
            "  ],\n" +
            "  \"docs\": [\n" +
            "    {\n" +
            "      \"fileName\": \"" + fileName + "\",\n" +
            "      \"fileId\": \"" + fileId + "\"\n" +
            "    }\n" +
            "  ]\n" +
            "}";*/


    String str = "{\n" +
            "    \"docs\": [\n" +
            "        {\n" +
            "            \"fileId\": \"" + fileId + "\",\n" +
            "            \"fileName\": \"" + fileName + ".pdf\"\n" +
            "        }\n" +
            "    ],\n" +
            "    \"signFlowConfig\": {\n" +
            "        \"signFlowTitle\": \"首达汽车销售合同签署\",\n" +
            "        \"autoFinish\": true,\n" +
            "        \"noticeConfig\": {\n" +
            "            \"noticeTypes\": \"1,2\"\n" +
            "        },\n" +
//            "        \"notifyUrl\": \"请设置异步回调地址，以http/https开头\",\n" +
            "        \"redirectConfig\": {\n" +
//            "            \"redirectUrl\": \"http://www.shoudaqiche.com\"\n" +
            "        }\n" +
            "    },\n" +
            "    \"signers\": [\n" +
            "        {\n" +
            "            \"signConfig\": {\n" +
            "                \"signOrder\": 1\n" +
            "            },\n" +
            "            \"signerType\": 1,\n" +
            "            \"signFields\": [\n" +
            "                {\n" +
            "                    \"customBizNum\": \"NO:" + fileId + "\",\n" +
            "                    \"signFieldType\": 0,\n" +
            "                    \"signDateConfig\": {\n" +
            "                       \"dateFormat\": \"yyyy年MM月dd日\",\n" +
            "                        \"showSignDate\": 1\n" +
            "                    },\n" +
            "                    \"fileId\": \"" + fileId + "\",\n" +
            "                    \"normalSignFieldConfig\": {\n" +
            "                        \"autoSign\": true,\n" +
            "                        \"signFieldStyle\": 1,\n" +
            "                         \"assignedSealId\": \"" + PropUtil.getString("eqb.assignedSealId") + "\",\n" +
            "                        \"signFieldPosition\": {\n" +
            "                           \"positionPage\": \"" + gzb.getInteger("pageNum") + "\",\n" +
            "                           \"positionX\": " + gzb.getInteger("positionX") + ",\n" +
            "                           \"positionY\": " + gzb.getInteger("positionY") + "\n" +
            "                        }\n" +
            "                    }\n" +
            "                }\n" +
            "            ]\n" +
            "        },\n" +
            "        {\n" +
            "            \"psnSignerInfo\": {\n" +
            "                \"psnAccount\": \"" + mobile + "\",\n" +
            "                \"psnInfo\": {\n" +
            "                    \"psnName\": \"" + customer + "\"\n" +
            "                }\n" +
            "            },\n" +
            "            \"signConfig\": {\n" +
            "                \"forcedReadingTime\": 10,\n" +
            "                \"signOrder\": 2\n" +
            "            },\n" +
            "            \"signerType\": 0,\n" +
            "            \"signFields\": [\n" +
            "                {\n" +
            "                    \"customBizNum\": \"NO:" + fileId + "\",\n" +
            "                    \"signFieldType\": 0,\n" +
            "                    \"signDateConfig\": {\n" +
            "                       \"dateFormat\": \"yyyy年MM月dd日\",\n" +
            "                        \"showSignDate\": 1\n" +
            "                    }," +
            "                    \"fileId\": \"" + fileId + "\",\n" +
            "                    \"normalSignFieldConfig\": {\n" +
            "                        \"signFieldPosition\": {\n" +
            "                           \"positionPage\": \"" + xzb.getInteger("pageNum") + "\",\n" +
            "                           \"positionX\": " + xzb.getInteger("positionX") + ",\n" +
            "                           \"positionY\": " + xzb.getInteger("positionY") + "\n" +
            "                        },\n" +
            "                        \"signFieldStyle\": 1\n" +
            "                    }\n" +
            "                }\n" +
            "            ]\n" +
            "        }\n" +
            "    ]\n" +
            "}";
    return str;
  }
}