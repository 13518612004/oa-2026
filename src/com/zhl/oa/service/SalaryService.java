/**
 * 
 */
package com.zhl.oa.service;

import java.io.IOException;
import java.io.InputStream;
import java.util.List;
import java.util.Map;

/**
 * 工资
 * @author zhangl
 *
 */
public interface SalaryService {
	
	/**
	 * 根据sheet名称选择分类
	 * @param inputStream
	 * @param erpId
	 * @throws IOException
	 */
	Map<String, Object> saveAndGenerateSalaryFile(InputStream inputStream, int erpId) throws IOException;

//	void createAndGenerateSalaryTow(List<Salary> salaries) throws IOException;
	
//	void saveAndGenerateSalaryThree(List<Salary> salaries) throws Exception;
	
	/**
	 * 根据年月查询工资单
	 * @param yearMonth
	 * @return
	 */
	List<Map<String, Object>> getSalaries(String yearMonth);
}
