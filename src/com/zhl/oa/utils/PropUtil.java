/**
 * 
 */
package com.zhl.oa.utils;

import org.springframework.core.io.InputStreamResource;
import org.springframework.core.io.Resource;
import org.springframework.core.io.support.EncodedResource;
import org.springframework.core.io.support.PropertiesLoaderUtils;

import java.io.IOException;
import java.io.InputStream;
import java.text.MessageFormat;
import java.util.Properties;

/**
 * PropUtil
 * @author 张龙
 *
 */
public class PropUtil {

	private static Properties properties = new Properties();

	/**
	 * 获取值
	 * 
	 * @param key
	 * @param filePath
	 * @return
	 */
//	public static String getValue(String key, String filePath) {
//
//		InputStream inputStream;
//
//		try {
//			inputStream = PropUtil.class.getClassLoader().getResourceAsStream(filePath);
//			// new BufferedInputStream(new FileInputStream(filePath));
//			// 加载属性列表
//			properties.load(inputStream);
//			Iterator<String> iterator = properties.stringPropertyNames().iterator();
//			while (iterator.hasNext()) {
//				String k = iterator.next();
//				if (k.equals(key)) {
//					return properties.getProperty(key);
//				}
//			}
//			inputStream.close();
//		} catch (FileNotFoundException e) {
//			e.printStackTrace();
//		} catch (IOException e) {
//			e.printStackTrace();
//		}
//
//		return "";
//	}
//
//	public static void setValue(String filepath, Map<String, String> map) {
//
//		FileOutputStream fileOutputStream;
//
//		try {
//			fileOutputStream = new FileOutputStream(filepath, false);
//			// true表示追加打开
//			properties.setProperty(map.get("key"), map.get("value"));
//			properties.store(fileOutputStream, "The new properties file");
//			fileOutputStream.close();
//		} catch (FileNotFoundException e) {
//			e.printStackTrace();
//		} catch (IOException e) {
//			e.printStackTrace();
//		}
//
//	}

	/**
	 * 加载属性文件
	 * 
	 * @param filePath
	 * @return
	 */
//	public static Properties loadProperties(String filePath) {
//
//		String path = PropUtil.class.getResource("src/oa.properties").getPath();
//		try {
//			InputStream inputStream = new BufferedInputStream(new FileInputStream(path));
//			properties.load(inputStream);
//		} catch (FileNotFoundException e) {
//			e.printStackTrace();
//		} catch (IOException e) {
//			e.printStackTrace();
//		}
//
//		return properties;
//	}

	/**
	 * 读取配置文件
	 * 
	 * @param properties
	 * @param key
	 * @return
	 */
//	public static String getString(Properties properties, String key) {
//
//		return properties.getProperty(key);
//	}

	/**
	 * 读取oa.properties配置文件
	 * 
	 * @param key
	 * @return
	 */
	public static String getString(String key) {

		InputStream inputStream = PropUtil.class.getClassLoader().getResourceAsStream("oa.properties");
		Resource[] resources = new Resource[]{new InputStreamResource(inputStream)};
		try {
			for (Resource resource : resources) {
				PropertiesLoaderUtils.fillProperties(properties, new EncodedResource(resource, "UTF-8"));
			}
		} catch (IOException e) {
			e.printStackTrace();
		}
		
		String str =properties.getProperty(key);
		LogUtil.debug("properties:::>"+str);
		
		return str;
	}


	/**
	 * 读取oa.properties配置文件
	 *
	 * @param key
	 * @return
	 */
	public static void setString(String key) {

		InputStream inputStream = PropUtil.class.getClassLoader().getResourceAsStream("oa.properties");
		Resource[] resources = new Resource[]{new InputStreamResource(inputStream)};
		try {
			for (Resource resource : resources) {
				PropertiesLoaderUtils.fillProperties(properties, new EncodedResource(resource, "UTF-8"));
			}
		} catch (IOException e) {
			e.printStackTrace();
		}

		properties.setProperty(key, "20220701");
		LogUtil.debug("properties:::>"+properties.getProperty(key));

	}

	public static void main (String[] args) {
//		String a = PropUtil.getString("XJ.2021-01.0");
//		System.out.println(a);
		setString("Hongkang");
	}
	/**
	 * 读取传入的properties配置文件
	 * 
	 * @param path
	 * @param key
	 * @return
	 */
	public static String getString(String path, String key) {

		InputStream inputStream = PropUtil.class.getClassLoader().getResourceAsStream(path);
		Resource[] resources = new Resource[]{new InputStreamResource(inputStream)};
		try {
			for (Resource resource : resources) {
				PropertiesLoaderUtils.fillProperties(properties, new EncodedResource(resource, "UTF-8"));
			}
		} catch (IOException e) {
			e.printStackTrace();
		}
		
		String str =properties.getProperty(key);
		LogUtil.debug("properties:::>"+str);
		
		return str;
	}
	
	/**
	 * 读取传入的properties配置文件
	 * 
	 * @param path
	 * @param key
	 * @return
	 */
	public static Integer getInteger(String path, String key) {
		return Integer.valueOf(getString(path, key));
	}
	
	/**
	 * <pre>
	 * 2019年5月21日 zhangl
	 * 	读取oa.properties配置文件
	 * </pre>
	 * 
	 * @param key
	 * @return
	 */
	public static int getInt(String key) {
		
		return Integer.valueOf(getString(key));
	}
	
	/**
	 * <pre>
	 * 2019年5月21日 zhangl
	 * 	读取oa.properties配置文件
	 * </pre>
	 * 
	 * @param key
	 * @return
	 */
	public static double getDouble(String key) {
		
		return Double.valueOf(getString(key));
	}
	

	/**
	 * <pre>
	 * 2019年6月1日 zhangl
	 * 	获取msg Properties.
	 * </pre>
	 * 
	 * @return
	 * @throws IOException 
	 */
	private static Properties getMsgProperties() {
		InputStream inputStream = PropUtil.class.getClassLoader().getResourceAsStream("msg.properties");
		Resource[] resources = new Resource[]{new InputStreamResource(inputStream)};
		try {
			for (Resource resource : resources) {
				PropertiesLoaderUtils.fillProperties(properties, new EncodedResource(resource, "UTF-8"));
			}
		} catch (IOException e) {
			e.printStackTrace();
		}
		
		return properties;
	}
	
	/**
	 * <pre>
	 * 2019年5月29日 zhangl
	 * 	获取提示信息
	 * </pre>
	 * 
	 * @param key
	 * @return
	 */
	public static String getMsg(String key) {
		String msg = getMsgProperties().getProperty(key); 
		return msg.replace("{0}", "");
	}
	
	/**
	 * <pre>
	 * 2019年5月29日 zhangl
	 * 	获取提示信息
	 * </pre>
	 * 
	 * @param key
	 * @param strings
	 * @return
	 */
	public static String getMsg(String key, Object...strings ) {
		return MessageFormat.format(getMsgProperties().getProperty(key), strings);
	}
	
	/**
	 * 更新配置文件
	 * 
	 * @param properties
	 * @param filePath
	 * @param keyName
	 * @param keyValue
	 */
//	public static void updateProperties(Properties properties, String filePath, String keyName, String keyValue) {
//
//		properties.setProperty(keyName, keyValue);
//		String path = PropUtil.class.getResource(filePath).getPath();
//		try {
//			FileOutputStream fileOutputStream = new FileOutputStream(path);
//			properties.store(fileOutputStream, "modify");
//			fileOutputStream.flush();
//			fileOutputStream.close();
//		} catch (FileNotFoundException e) {
//			e.printStackTrace();
//		} catch (IOException e) {
//			e.printStackTrace();
//		}
//	}
}
