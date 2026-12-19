package com.sz1card1.sdk;
import java.util.HashMap;
import java.util.Map;


public class TestMain {

	/**
	 * @param args
	 */
	public static void main(String[] args) {
		// TODO Auto-generated method stub
	/*	String openId = "28C1C956A3334465869D89BD1060F3C7";
        String secret = "5SBMUP";
        OpenApiClient apiClient = new OpenApiClient(openId, secret);
       // JsonObject jsonObject = apiClient.CallHttpPost("Add_Member", param);
        Map<String, Object> dataMap = new HashMap<String, Object>();
		dataMap.put("cardId", "0004");
		dataMap.put("password", "888888");
		dataMap.put("isGetExtValue", "false");
		//Get_MemberInfo
		JsonObject jsonObject = apiClient.CallHttpPost(
				"Get_MemberInfo", dataMap);
        System.out.println(" jsonobject -------》》 " + jsonObject.toString());*/
		 String OpenId = "B4410473271D49BE8D95FF5030629AD0";
		 String Secret = "CU2KJ1";
		
		Map<String, Object> data = new HashMap<>();
		data.put("password", "4446064");
		data.put("memberGroupName", "银卡");
		data.put("userAccount", "10000");
		data.put("cardId", "10001");
		OpenApiClient apiClient = new OpenApiClient(
				OpenId , Secret);
		String jsonObject = apiClient.CallHttpPost("Add_Member",
				data,1).toString();
		 System.out.println(jsonObject+"---");
		
	/*	Map<String, Object> testMap = new HashMap<>();
		 testMap.put("userAccount", "10002");
		 testMap.put("where", "1=1 and Mobile='0004'");
		 testMap.put("pageIndex", 0);
		 testMap.put("pageSize", 10);
		 testMap.put("orderBy", "");
		 testMap.put("cardId", "desc");
		 

		OpenApiClient apiClient = new OpenApiClient("28C1C956A3334465869D89BD1060F3C7", "5SBMUP");
		JsonObject jsonObject = apiClient.CallHttpPost("Get_MembersPagedV2", testMap);
		System.out.println(" jsonobjse ==== " + jsonObject);*/
        
	}

}
