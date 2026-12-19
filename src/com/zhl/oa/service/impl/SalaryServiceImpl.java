/**
 * 
 */
package com.zhl.oa.service.impl;

import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;

import com.zhl.oa.mapper.custom.SdSalaryListMapperCustom;
import com.zhl.oa.mapper.custom.SdSalaryMapperCustom;
import com.zhl.oa.model.Salary;
import com.zhl.oa.model.SdSalary;
import com.zhl.oa.model.SdSalaryCustom;
import com.zhl.oa.model.SdSalaryList;
import com.zhl.oa.service.SalaryService;
import com.zhl.oa.utils.CodeUtil;
import com.zhl.oa.utils.ExcelUtil;
import com.zhl.oa.utils.LogUtil;
import com.zhl.oa.utils.OaUtil;
import com.zhl.oa.utils.PropUtil;

/**
 * 工资Service
 * 
 * @author 张龙
 *
 */
public class SalaryServiceImpl implements SalaryService {

	private SdSalaryMapperCustom sdSalaryMapperCustom;
	private SdSalaryListMapperCustom sdSalaryListMapperCustom;

	public SdSalaryMapperCustom getSdSalaryMapperCustom() {

		return sdSalaryMapperCustom;
	}

	public void setSdSalaryMapperCustom(SdSalaryMapperCustom sdSalaryMapperCustom) {

		this.sdSalaryMapperCustom = sdSalaryMapperCustom;
	}

	public SdSalaryListMapperCustom getSdSalaryListMapperCustom() {

		return sdSalaryListMapperCustom;
	}

	public void setSdSalaryListMapperCustom(SdSalaryListMapperCustom sdSalaryListMapperCustom) {

		this.sdSalaryListMapperCustom = sdSalaryListMapperCustom;
	}

	/**
	 * 读取总工资表
	 * 
	 * @return
	 */
	public Map<String, Object> saveAndGenerateSalaryFile(InputStream inputStream, int erpId) {

		// 此处为我创建Excel路径：G：/下
		// File file = new File("D:/工资单.xlsx");
		// InputStream inputStream;

		List<Salary> salaries = new ArrayList<>();
		Map<String, Object> map = new HashMap<>();

		try {
			@SuppressWarnings("resource")
			HSSFWorkbook hssfWorkbook = new HSSFWorkbook(inputStream);
			HSSFSheet hssfSheet = hssfWorkbook.getSheetAt(0);

			HSSFRow hssfRowFirst = hssfSheet.getRow(0);

			if (Salary.SKZHMC.equals(ExcelUtil.getValue(hssfRowFirst.getCell(0)))
					&& Salary.SKZH.equals(ExcelUtil.getValue(hssfRowFirst.getCell(1)))
					&& Salary.JE.equals(ExcelUtil.getValue(hssfRowFirst.getCell(2)))) {

				for (int rowNum = 1; rowNum <= hssfSheet.getLastRowNum(); rowNum++) {

					Salary salary = new Salary();
					HSSFRow hssfRow = hssfSheet.getRow(rowNum);
					salary.setPayeeName((ExcelUtil.getValue(hssfRow.getCell(0))).trim());
					salary.setShroffNumber((ExcelUtil.getValue(hssfRow.getCell(1))).trim());

					String moneyString = (ExcelUtil.getValue(hssfRow.getCell(2))).trim();
					salary
						.setMoney(
							(moneyString.equals("") ? 0 : Integer.valueOf(moneyString.substring(0, moneyString.indexOf(".")))));

					salaries.add(salary);
				}
				map.put("msg", PropUtil.getMsg("M003"));
			}
			else {
				// 文件结构错误，请按照【收款账号名称】、【收款账号】、【金额】格式排序！
				map.put("msg", PropUtil.getMsg("M017"));
				return map;
			}

//			for (Salary salary1 : salaries) {
//
//				LogUtil.debug("姓名:" + salary1.getPayeeName());
//				LogUtil.debug("卡号：" + salary1.getShroffNumber());
//				LogUtil.debug("金额：" + salary1.getMoney());
//				LogUtil.debug("------------------------------------");
//			}

			// 新增车间/后勤
			if (Salary.CJ.equals(hssfSheet.getSheetName())) {
				this.createAndGenerateSalaryTow(salaries, erpId);
			}
			else if (Salary.HQ.equals(hssfSheet.getSheetName())) {
				this.saveAndGenerateSalaryThree(salaries, erpId);
			}
		}
		catch (Exception e) {
			map.put("msg", OaUtil.rollBack(e));
		}
		return map;
	}

	/**
	 * 后勤生成工资表(最多三个表)
	 * 
	 * @param salaries
	 * @param erpId
	 * @throws Exception
	 */
	private void saveAndGenerateSalaryThree(List<Salary> salaries, int erpId) throws Exception {

		// ky表
		List<Salary> kySalaries = new ArrayList<>();
		// sd表
		List<Salary> sdSalaries = new ArrayList<>();
		// gr表
		List<Salary> grSalaries = new ArrayList<>();

		if (salaries.size() > 0) {

			for (Salary salary : salaries) {

				int total = salary.getMoney();
				int kyTotal = this.getKyTotal();

				Salary kySalary = this.copySalary(salary, Salary.KY);
				kySalary.setMoney((kyTotal >= total) ? total : kyTotal);
				// 生成ky
				kySalaries.add(kySalary);

				// 总数大于kytotal，将剩余部分放到sdSalary中
				if (total > kyTotal) {

					int sdTotal = this.getSdTotal();
					Salary sdSalary = this.copySalary(salary, Salary.SD);

					// 如果total小于等于sdTotal，则将kyTotal以外的数据放到sdSalary中
					if (total <= sdTotal) {
						sdSalary.setMoney(total - kyTotal);
						sdSalaries.add(sdSalary);
					}
					else {
						sdSalary.setMoney(sdTotal - kyTotal);
						sdSalaries.add(sdSalary);

						// 剩余部分放到grSalary中
						Salary grSalary = this.copySalary(salary, Salary.GR);
						grSalary.setMoney(total - sdTotal);

						grSalaries.add(grSalary);
					}
				}
			}
		}

		LogUtil.debug("开用账号----------------------------------------");
		for (Salary kySalary : kySalaries) {
			LogUtil
				.debug("姓名：" + kySalary.getPayeeName() + " 账号：" + kySalary.getShroffNumber() + " 工资：" + kySalary.getMoney());
		}

		LogUtil.debug("首达账号----------------------------------------");
		for (Salary sdSalary : sdSalaries) {
			LogUtil
				.debug("姓名：" + sdSalary.getPayeeName() + " 账号：" + sdSalary.getShroffNumber() + " 工资：" + sdSalary.getMoney());
		}

		LogUtil.debug("个人账号----------------------------------------");
		for (Salary grSalary : grSalaries) {
			LogUtil
				.debug("姓名：" + grSalary.getPayeeName() + " 账号：" + grSalary.getShroffNumber() + " 工资：" + grSalary.getMoney());
		}

		String sdFileName = ExcelUtil.writeExcel(sdSalaries, Salary.HQSD);
		String kyFileName = ExcelUtil.writeExcel(kySalaries, Salary.HQKY);
		String grFileName = ExcelUtil.writeExcel(grSalaries, Salary.HQGR);

		String fileName = ExcelUtil.writeExcel(salaries, PropUtil.getString("salary.hqzbName"));

		// 总工资表
		SdSalary sdSalary = new SdSalary();
		sdSalary.setFileName(fileName);
		sdSalary.setCreateDate(new Date());
		sdSalary.setFilePath(Salary.FILE_PATH);
		sdSalary.setDel(CodeUtil.UN_DEL);
		sdSalary.setCreateUid(erpId);
		this.sdSalaryMapperCustom.insert(sdSalary);

		// 新增首达
		this.createSalaryList(sdSalary, sdFileName);

		// 新增凯用
		this.createSalaryList(sdSalary, kyFileName);
		// 新增个人
		this.createSalaryList(sdSalary, grFileName);

	}

	/**
	 * 新增工资明细表
	 * 
	 * @param sdSalary
	 * @param fileName
	 * @return
	 */
	private int createSalaryList(SdSalary sdSalary, String fileName) {

		SdSalaryList sdSalaryList = new SdSalaryList();
		sdSalaryList.setCreateDate(new Date());
		sdSalaryList.setCreateUid(sdSalary.getCreateUid());
		sdSalaryList.setFileName(fileName);
		sdSalaryList.setFilePath(Salary.FILE_PATH);
		sdSalaryList.setParentId(sdSalary.getId());
		sdSalaryList.setDel(CodeUtil.UN_DEL);
		return this.sdSalaryListMapperCustom.insert(sdSalaryList);
	}

	/**
	 * 车间生成工资表(最多两个表)
	 * 
	 * @param salaries
	 * @param erpId
	 * @throws IOException
	 */
	private void createAndGenerateSalaryTow(List<Salary> salaries, int erpId) throws IOException {

		// sd表
		List<Salary> sdSalaries = new ArrayList<>();
		// gr表
		List<Salary> grSalaries = new ArrayList<>();

		if (salaries.size() > 0) {

			for (Salary salary : salaries) {

				int total = salary.getMoney();
				int sdTotal = this.getSdTotal();

				Salary sdSalary = this.copySalary(salary, Salary.SD);
				sdSalary.setMoney((sdTotal >= total) ? total : sdTotal);

				// 生成sd
				sdSalaries.add(sdSalary);

				// 总数大于sdtotal，将剩余部分放到grSalary中
				if (total > sdTotal) {

					// 剩余部分放到grSalary中
					Salary grSalary = this.copySalary(salary, Salary.GR);
					grSalary.setMoney(total - sdTotal);
					grSalaries.add(grSalary);
				}
			}
		}

		LogUtil.debug("首达账号----------------------------------------");
		for (Salary sdSalary : sdSalaries){
			LogUtil.debug("姓名：" + sdSalary.getPayeeName() + " 账号：" + sdSalary.getShroffNumber() + " 工资：" + sdSalary.getMoney());
		}

		LogUtil.debug("个人账号----------------------------------------");
		for (Salary grSalary : grSalaries){
			LogUtil
				.debug("姓名：" + grSalary.getPayeeName() + " 账号：" + grSalary.getShroffNumber() + " 工资：" + grSalary.getMoney());
		}

		String fileName = ExcelUtil.writeExcel(salaries, PropUtil.getString("salary.cjzbName"));
		String sdFileName = ExcelUtil.writeExcel(sdSalaries, Salary.CJSD);
		String grFileName = ExcelUtil.writeExcel(grSalaries, Salary.CJGR);

		// 总工资表
		SdSalary sdSalary = new SdSalary();
		sdSalary.setFileName(fileName);
		sdSalary.setCreateDate(new Date());
		sdSalary.setFilePath(Salary.FILE_PATH);
		sdSalary.setDel(CodeUtil.UN_DEL);

		sdSalary.setCreateUid(erpId);
		this.sdSalaryMapperCustom.insert(sdSalary);

		// 新增首达
		this.createSalaryList(sdSalary, sdFileName);
		// 新增个人
		this.createSalaryList(sdSalary, grFileName);
	}

	/**
	 * ky：1000到1500随机整数
	 * 
	 * @return
	 */
	private int getKyTotal() {

		return (int) (Math.random() * 500) + 1000;
	}

	/**
	 * sd：4400到4700随机整数
	 * 
	 * @return
	 */
	private int getSdTotal() {

		return (int) (Math.random() * 300) + 4400;
	}

	/**
	 * copySalary
	 *
   * @param salary
   * @param flag
	 * @return
	 */
	private Salary copySalary(Salary salary, String flag) {

		Salary salary2 = new Salary();
		salary2.setPayeeName(salary.getPayeeName());
		salary2.setShroffNumber(salary.getShroffNumber());

		if (flag.equals(Salary.SD)) {
			salary2.setPaymentName(PropUtil.getString("salary.sdName"));
			salary2.setPaymentNumber(PropUtil.getString("salary.sdCard"));// 210436375417
		}
		else if (flag.equals(Salary.KY)) {
			salary2.setPaymentName(PropUtil.getString("salary.kyName"));
			salary2.setPaymentNumber(PropUtil.getString("salary.kyCard"));
		}
		else if (flag.equals(Salary.GR)) {
			salary2.setPaymentName(PropUtil.getString("salary.grName"));
			salary2.setPaymentNumber(PropUtil.getString("salary.grCard"));
		}

		return salary2;
	}

	/**
	 * 根据年月查询工资列表
	 */
	public List<Map<String, Object>> getSalaries(String yearMonth) {

		List<SdSalaryCustom> salaryList = this.sdSalaryMapperCustom.selectByDate(yearMonth);

		List<Map<String, Object>> saleries = new ArrayList<>();
		LogUtil.debug("数量：" + salaryList.size());
		if (salaryList.size() > 0) {

			for (SdSalary sdSalary2 : salaryList) {
				Map<String, Object> salary = new HashMap<>();
				salary.put("salary", sdSalary2);
				LogUtil.debug("文件名：" + sdSalary2.getFileName());
				List<SdSalaryList> salaryLists = this.sdSalaryListMapperCustom.selectByParentId(sdSalary2.getId());
				salary.put("salaryList", salaryLists);

				saleries.add(salary);
			}
		}
		return saleries;
	}
}
