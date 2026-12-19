package com.zhl.oa.utils;

import org.apache.log4j.Logger;

//import org.apache.logging.log4j.core.Logger;


/**
 * 日志
 * 
 * @author 张龙<br>
 *         2019-03-14
 *
 */
public class LogUtil {

	// /**
	// * debug
	// * @param msg String
	// */
	// public static void debug(String msg) {
	//
	// Logger logger = Logger.getRootLogger();
	// logger.debug("test===>>"+msg);
	// }
	//
	// /**
	// * debug
	// * @param msg blooean
	// */
	// public static void debug(boolean msg) {
	//
	// Logger logger = Logger.getRootLogger();
	// logger.debug("test===>>"+msg);
	// }

	/**
	 * log日志输出。
	 * 
	 * @param msg
	 *          Object
	 */
	public static void debug(Object msg) {

//		Logger logger = org.apache.log4j.Logger.getRootLogger();
		Logger logger = Logger.getRootLogger() ;
		logger.debug("debug content is ===>>\n" + msg);
	}

  public static void info(Object msg) {
    Logger logger = Logger.getRootLogger() ;
    logger.info("debug content is ===>>\n" + msg);
  }

	public static void error(Object msg) {
		Logger logger = Logger.getRootLogger() ;
		logger.error("debug content is ===>>\n" + msg);
	}
}
