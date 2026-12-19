
// ~ Package Declaration
// ==================================================

package com.zhl.oa.utils;

import org.apache.commons.lang3.StringUtils;

import java.math.BigDecimal;

// ~ Comments
// ==================================================

/**
 * 数字格式化.
 * 
 * <pre>
 * 历史纪录：
 * 2019年5月23日 张龙
 * 	新建档案
 * </pre>
 * 
 * @author 
 * <pre>
 * SD
 * 	张龙
 * PG
 *	张龙
 * UT
 *
 * MA
 * </pre>
 * @version $Rev$
 *
 * <p/> $Id$
 *
 */
public class NumUtil {

	// ~ Static Fields
	// ==================================================

	// ~ Fields
	// ==================================================

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================
	
	/**
	 * <pre>
	 * 2019年5月23日 zhangl
	 * 	返回两位小数
	 * </pre>
	 * 
	 * @param num
	 * @return
	 */
	public static Double format2(double num) {
		
		return Double.valueOf(String.format("%.2f", num));
	}
	
	public static Double double2(double d) {
		
		BigDecimal bg = new BigDecimal(d);
    return bg.setScale(2, BigDecimal.ROUND_HALF_UP).doubleValue();
	}

	// 格式化BigDecimal保留两位小数
	public static BigDecimal fmtBigDecimal2(Object obj) {
		if (obj == null) {
			return new BigDecimal(0);
		}
		else {
			return  new BigDecimal(obj.toString()).setScale(2, BigDecimal.ROUND_HALF_UP);
		}
	}

	// 格式化BigDecimal保留两位小数
	public static BigDecimal fmtBigDecimal2(String obj) {
		if (StringUtils.isEmpty(obj)) {
			return new BigDecimal(0);
		}
		else {
			return  new BigDecimal(obj).setScale(2, BigDecimal.ROUND_HALF_UP);
		}
	}

	/**
	 * null返回0
	 * @param obj
	 * @return
	 */
	public static BigDecimal nullToBigdecimal(BigDecimal obj) {
		return obj == null ? BigDecimal.ZERO : obj;
	}
}
