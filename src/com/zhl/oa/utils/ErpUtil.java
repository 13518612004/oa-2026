package com.zhl.oa.utils;

import java.io.InputStream;
import java.io.OutputStreamWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

/**
 * erp连接Uitl
 *
 */
public class ErpUtil {

	/**
	 * 连接接口
	 * 
	 * @param path
	 *          例如 /SYSA/mobilephone/login.asp
	 * @param json
	 *          json字符串
	 * @return
	 */
	public static String connetApi(String path, String json) throws Exception {

		LogUtil.debug("json >>>" + json);
		String result = null;
		//String host = PropUtil.getValue("erp.host", "oa.properties");
		String host = PropUtil.getString("erp.host");

		LogUtil.debug("url >>> " + host + path);

		URL url = new URL(host + path);
		HttpURLConnection cn = (HttpURLConnection) url.openConnection();
		cn.setDoOutput(true);
		cn.setDoInput(true);
		cn.setUseCaches(false);
		cn.setInstanceFollowRedirects(true);
		cn.setRequestMethod("POST");
		// 接口规定content-type值必须为application/zsml，本案例采用utf-8编码，该编码为默认编码方式，也可不写。
		cn.setRequestProperty("Content-Type", "application/zsml; charset=utf-8");
		LogUtil.debug("cn :>>>>" + cn.toString());
		cn.connect();
		OutputStreamWriter out = new OutputStreamWriter(cn.getOutputStream(), StandardCharsets.UTF_8);
		out.append(json);
		LogUtil.debug("out >>>> " + out.getEncoding());
		out.flush();
		out.close();
		int length = cn.getContentLength();
		InputStream is = cn.getInputStream();
		if (length != -1) {
			byte[] data = new byte[length];
			byte[] temp = new byte[512];
			int readLen = 0;
			int destPos = 0;
			while ((readLen = is.read(temp)) > 0) {
				System.arraycopy(temp, 0, data, destPos, readLen);
				destPos += readLen;
			}

			LogUtil.debug("data: " + data);
			result = new String(data, StandardCharsets.UTF_8);
		}

		return result;
	}
}
