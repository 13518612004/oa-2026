package com.zhl.oa.controller;

import com.zhl.oa.model.SdContract;
import com.zhl.oa.service.TaskService;
import com.zhl.oa.utils.LogUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.Map;

/**
 * JsonController.
 * 
 * <pre>
 * 历史纪录：
 * 2019年4月18日 张龙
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
@Controller
@RequestMapping(value = "/json")
public class JsonController {

	@Autowired
	private TaskService taskService;

	/**
	 * @return 传回 taskService。
	 */
	public TaskService getTaskService() {

		return taskService;
	}

	/**
	 * @param taskService
	 *          要设定的 taskService。
	 */
	public void setTaskService(TaskService taskService) {

		this.taskService = taskService;
	}

	@RequestMapping(value = "/json", method = RequestMethod.GET) // ,
	@ResponseBody
	public Map<String, String> getJson(String xiyouji) {

		LogUtil.debug("西游记：" + xiyouji);

		Map<String, String> map = new HashMap<>();
		map.put("name", "孙悟空");
		map.put("age", "100");
		return map;
	}

	/**
	 * 验证合同号是否重复
	 * 
	 * @param sdContract
	 * @param session
	 * @return true:重复<br>
	 *         false:不重复
	 * @throws Exception
	 */
	@RequestMapping(value = "/checkContractNo", method = RequestMethod.POST)
	@ResponseBody
	public int checkContractNo(@RequestBody SdContract sdContract, HttpSession session) throws Exception {

		if (session.getAttribute("gate") == null) {
			return -1;
		}
		else {
			return this.taskService.checkContractNo(sdContract) == true ? 1 : 0;
		}
	}
}
