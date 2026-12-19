package com.zhl.oa.utils.eqb;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.zhl.oa.utils.PropUtil;

public class SignJson {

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
            "        \"signFlowTitle\": \"首达汽车合同签署(公司)\",\n" +
            "        \"autoFinish\": true,\n" +
            "        \"noticeConfig\": {\n" +
            "            \"noticeTypes\": \"1,2\"\n" +
            "        },\n" +
            "        \"redirectConfig\": {\n" +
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

    String str = "{\n" +
            "    \"docs\": [\n" +
            "        {\n" +
            "            \"fileId\": \"" + fileId + "\",\n" +
            "            \"fileName\": \"" + fileName + ".pdf\"\n" +
            "        }\n" +
            "    ],\n" +
            "    \"signFlowConfig\": {\n" +
            "        \"signFlowTitle\": \"首达汽车合同签署（个人）\",\n" +
            "        \"autoFinish\": true,\n" +
            "        \"noticeConfig\": {\n" +
            "            \"noticeTypes\": \"1,2\"\n" +
            "        },\n" +
            "        \"redirectConfig\": {\n" +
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