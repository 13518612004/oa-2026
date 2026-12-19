
// ~ Package Declaration
// ==================================================

package com.zhl.interceptor;

import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

import com.zhl.oa.model.Gate;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.MemoryData;
import com.zhl.oa.utils.OaUtil;

// ~ Comments
// ==================================================

/**
 * SessionListener.
 * 
 * <pre>
 * 历史纪录：
 * 2019年7月8日 张龙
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
public class SessionListener implements HttpSessionListener {

	// ~ Static Fields
	// ==================================================

	// ~ Fields
	// ==================================================

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================

	/*
	 * 2019年7月8日 zhangl
	 * 
	 * @see javax.servlet.http.HttpSessionListener#sessionCreated(javax.servlet.http.HttpSessionEvent)
	 */
	@Override
	public void sessionCreated(HttpSessionEvent se) {
		LogUtil.debug(">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>sessionCreated");
		// TODO Auto-generated method stub

	}

	/*
	 * 2019年7月8日 zhangl
	 * 
	 * @see javax.servlet.http.HttpSessionListener#sessionDestroyed(javax.servlet.http.HttpSessionEvent)
	 */
	@Override
	public void sessionDestroyed(HttpSessionEvent se) {

		se.getSession();
		Gate gate = OaUtil.getUser(se.getSession());
		if (gate != null) {
			
			MemoryData.getSessionIdMap().remove(gate.getUsername());
			LogUtil.debug("【"+gate.getUsername() +"】悄默声滴溜达走了。。。。。");
		}
	}
}
