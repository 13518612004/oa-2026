package com.zhl.oa.controller;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import org.apache.commons.io.FileUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

import com.zhl.oa.model.User;
import com.zhl.oa.service.SalaryService;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.PropUtil;

/**
 * 工资
 * 
 * @author zhangl
 *
 */
@RequestMapping(value = "/salary")
@Controller
public class SalaryController {

	@Autowired
	private SalaryService salaryService;

	public SalaryService getSalaryService() {
		return salaryService;
	}

	public void setSalaryService(SalaryService salaryService) {
		this.salaryService = salaryService;
	}

	/**
	 * @return
	 */
	@RequestMapping(value = "/init")
	public ModelAndView init() {

		return new ModelAndView("salary/list", "salaries", new ArrayList<>());
	}

	@RequestMapping(value = "/upload", method = RequestMethod.POST)
	@ResponseBody // @RequestParam("file") MultipartFile file, String flag,
	public Map<String, Object> uploadFile(@RequestBody MultipartFile file, HttpServletRequest request) {
		User user = (User) request.getSession().getAttribute("user");
		LogUtil.debug(user.getOrd());
		LogUtil.debug(user.getErpId());
		LogUtil.debug(file.getOriginalFilename());
		LogUtil.debug(file.getSize());
		Map<String, Object> data = new HashMap<String, Object>();
		if (file.getSize() > 0) {

			try {
				data = this.getSalaryService().saveAndGenerateSalaryFile(file.getInputStream(), user.getErpId());
			} catch (IOException e) {
				e.printStackTrace();
				data.put("msg", PropUtil.getMsg("M004"));
			}
		}

		// LogUtil.debug("file大小：" +
		// ((MultipartFile)param.get("file")).getSize());
		// LogUtil.debug("flag：" + param.get("flag"));

		// if (file.getSize() > 0) {
		//
		// }

		return data;
	}

	/**
	 * 根据日期查询工资表
	 * 
	 * @return
	 */
	@RequestMapping(value = "/query", method = RequestMethod.POST)
	public ModelAndView querySalaries(Model model, String yearMonth) {
		return new ModelAndView("salary/list", "salaries", this.salaryService.getSalaries(yearMonth));
	}

	/**
	 * 下载工资表
	 * 
	 * @param request
	 * @param fileName
	 * @return
	 */
	@RequestMapping(value = "/download", method = RequestMethod.GET) // 匹配的是href中的download请求
	public ResponseEntity<byte[]> dowonload(HttpServletRequest request, @RequestParam("fileName") String fileName) {

		String downloadFilePath = "E:\\salary\\"; // 上传的文件夹
		File file = new File(downloadFilePath + fileName); // 新建一个文件
		HttpHeaders headers = new HttpHeaders(); // http头信息
		try {

			String downloadFileName = new String(fileName.getBytes(StandardCharsets.UTF_8), StandardCharsets.ISO_8859_1); // 设置编码
			headers.setContentDispositionFormData("attachment", downloadFileName);
			// MediaType:互联网媒介类型 contentType：具体请求中的媒体类型信息
			headers.setContentType(MediaType.APPLICATION_OCTET_STREAM);
			return new ResponseEntity<byte[]>(FileUtils.readFileToByteArray(file), headers, HttpStatus.CREATED);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}
}
