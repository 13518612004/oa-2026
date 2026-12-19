
// ~ Package Declaration
// ==================================================

package com.zhl.oa.utils;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.Map;

import freemarker.template.Configuration;
import freemarker.template.Template;
import freemarker.template.Version;

// ~ Comments
// ==================================================

/**
 * TODO: 填入Class说明.
 * 
 * <pre>
 * 历史纪录：
 * 2019年11月3日 张龙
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
public class WordUtil {

	// ~ Static Fields
	// ==================================================

	// ~ Fields
	// ==================================================

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================
	
	 public void test(){
     Map<String,Object> dataMap = new HashMap<String, Object>();
     try {
         //编号
         dataMap.put("id", "123456");
         //日期
         dataMap.put("date", new SimpleDateFormat("yyyy年MM月dd日").format(new SimpleDateFormat("yyyy-MM-dd").parse("2018-09-19")));
         //附件张数
         dataMap.put("number", 1);
         //受款人
         dataMap.put("payee", "张三");
         //付款用途
         dataMap.put("use_of_payment", "test乱世大军阀老司机地方了数据两地分居老司机地方了就熟练度杰弗里斯家里开的房间乱世大军阀离开家水力发电领导说街坊邻居上了飞机玩儿破解欧文巨额偶见矢量发动机酸辣粉吉林省地方加圣灵丹方剂");
         //大写金额
         dataMap.put("capitalization_amount", "伍佰元整"); //MoneyUtils.change(100.20)
         //小写金额
         dataMap.put("lowercase_amount", "500");
         //Configuration 用于读取ftl文件
         Configuration configuration = new Configuration(new Version("2.3.0"));
         configuration.setDefaultEncoding("utf-8");

         /**
          * 以下是两种指定ftl文件所在目录路径的方式，注意这两种方式都是
          * 指定ftl文件所在目录的路径，而不是ftl文件的路径
          */
         //指定路径的第一种方式（根据某个类的相对路径指定）
//             configuration.setClassForTemplateLoading(this.getClass(), "");

         //指定路径的第二种方式，我的路径是C：/a.ftl
         configuration.setDirectoryForTemplateLoading(new File("D:/"));

         //输出文档路径及名称
         File outFile = new File("D:/报销信息导出.doc");

         //以utf-8的编码读取ftl文件
         Template template = configuration.getTemplate("报销信息导出.ftl", "utf-8");
         Writer out = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(outFile), StandardCharsets.UTF_8), 10240);
         template.process(dataMap, out);
         out.close();
     } catch (Exception e) {
         e.printStackTrace();
     }

	 }
	 
	 public static void main(String[] args) {

		WordUtil util = new WordUtil();
		util.test();
	}
}
