package com.zhl.oa.utils;

import java.util.Map;

import com.google.gson.JsonObject;
import com.sz1card1.sdk.OpenApiClient;

/**
 * 一卡易连接Uitl
 *
 */
public class CardUtil {

	/**
	 * 
	 * @param method
	 * @param params
	 * @return
	 */
	public static JsonObject connectApi(String method, Map<String, Object> params) {
		
//		String filePath = "oa.properties";
		
		// 读取配置信息
//		String openId = PropUtil.getValue("card.openId", filePath);
//		String secret = PropUtil.getValue("card.secret", filePath);
		String openId = PropUtil.getString("card");
		String secret = PropUtil.getString("card");
		OpenApiClient apiClient = new OpenApiClient(openId, secret);
		
		return apiClient.CallHttpPost(method, params);
	}
}
