
// ~ Package Declaration
// ==================================================

package com.zhl.oa.utils;

import java.util.HashMap;
import java.util.Map;

// ~ Comments
// ==================================================

/**
 * 内存数据类，用于存放静态的数据.
 * 
 * <pre>
 * 历史纪录：
 * 2019年6月28日 张龙
 * 	新建档案
 * </pre>
 * 
 * @author
 * 
 *         <pre>
 * SD
 * 	张龙
 * PG
 *	张龙
 * UT
 *
 * MA
 *         </pre>
 * 
 * @version $Rev$
 *
 *          <p/>
 *          $Id$
 *
 */
public class MemoryData {

	// ~ Static Fields
	// ==================================================

	private static Map<String, Map<String, String>> sessionIdMap = new HashMap<String, Map<String, String>>();

	// ~ Fields
	// ==================================================

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================
	
	/**
	 * @return 传回 sessionIdMap。
	 */
	public static Map<String, Map<String, String>> getSessionIdMap() {

		return sessionIdMap;
	}

	/**
	 * @param sessionIdMap
	 *          要设定的 sessionIdMap。
	 */
	public static void setSessionIdMap(Map<String, Map<String, String>> sessionIdMap) {

		MemoryData.sessionIdMap = sessionIdMap;
	}
}
