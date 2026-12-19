package com.zhl.oa.utils;

import java.awt.*;
import java.awt.image.BufferedImage;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;
import java.util.Random;

/**
 * 公用编号.
 * 
 * <pre>
 * 历史纪录：
 * 2019年4月13日 张龙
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
public class CodeUtil {

	// ~ Static Fields
	// ==================================================

	// "0"字符串
	public static final String ZERO_STR = "0";

	// 0.0 double
	public static final double D_ZERO = 0.0;

	public static final double D_ONE = 1.0;

	/**
	 * yes 标识
	 */
	public static final String Y = "Y";

	/**
	 * no 标识
	 */
	public static final String N = "N";

	/**
	 * zhangl, 2019年4月13日 <br>
	 * 计量单位
	 */
	public static final int SORT_DW = 61;
	/**
	 * zhangl, 2019年4月13日 <br>
	 * 销售大区
	 */
	public static final int SORT_DQ = 82;

	/**
	 * zhangl, 2019年4月13日 <br>
	 * 001
	 */
	public static final String RK_ONE = "001";

	/**
	 * zhangl, 2019年4月14日 <br>
	 * 状态：已入库
	 */
	public static final int COMPLETE1 = 3;
	
	/**
	 * zhangl, 2019年4月14日 <br>
	 * 入库类别：直接入库
	 */
	public static final int ZJRK = 4;
	
	/**
	 * zhangl, 2019年4月14日 <br> 
	 * 成品仓库
	 */
	public static final int CPCK = 2;
	
	/**
	 * zhangl, 2019年4月14日 <br> 
	 * 成品仓库编号
	 */
	public static final String CPCKBH = "-CP_001";
	
	/**
	 * zhangl, 2019年4月15日 <br> 
	 * 品牌
	 */
	public static final String PP = "首达汽车";
	
	/**
	 * zhangl, 2019年4月15日 <br> 
	 * 正常状态
	 */
	public static final int UN_DEL = 1;
	
	/**
	 * zhangl, 2019年4月28日 <br> 
	 * 已删除状态
	 */
	public static final int IS_DEL = 2;
	
	/**
	 * zhangl, 2019年4月15日 <br> 
	 * 单位：台
	 */
	public static final int UNIT_TAI = 238;
	
	/**
	 * zhangl, 2019年4月19日 <br> 
	 * 销售大区
	 */
	public static final int XSDQ = 82;
	
	/**
	 * zhangl, 2019年5月26日 <br> 
	 * 0;不含税;未入库;非样车（已售）;未调车;内销;
	 */
	public static final int ZERO = 0;
	
	/**
	 * zhangl, 2019年5月26日 <br> 
	 * 1;已入库;样车;已调车;
	 */
	public static final int ONE = 1;
		
	/**
	 * zhangl, 2019年5月26日 <br> 
	 * 2;变更选装;下计划完成
	 */
	public static final int TWO = 2;
	
	/**
	 * zhangl, 2019年5月26日 <br> 
	 * 3;变更其它;
	 */
	public static final int THREE = 3;
	
	/**
	 * zhangl, 2019年6月15日 <br> 
	 *    英文点"."
	 */
	public static final String POINT = ".";
	
	/**
	 * zhangl, 2019年6月16日 <br> 
	 * 100
	 */
	public static final int ONE_HUNDRED = 100;
	
	/**
	 * zhangl, 2019年7月15日 <br> 
	 * -1
	 */
	public static final int MINUS_ONE = -1;

	/**
	 * zhangl, 2019年7月15日 <br>
	 * 4
	 */
	public static final int FOUR = 4;
	/**
	 * zhangl, 2020年5月12日 <br>
	 * 5
	 */
	public static final int FIVE = 5;
	/**
	 * 1015 ERP默认
	 */
	public static final int F5 = 1015;

	/**
	 * zhangl, 2019年8月7日 <br> 
	 * 001
	 */
	public static final String ZERO_ZERO_ONE = "001";
	
	/**
	 * zhangl, 2019年8月12日 <br> 
	 * role.properties
	 */
	public static final String PROP_ROLE = "role.properties";

	/**
	 * BigDecimal零
	 */
	public static final BigDecimal B_ZERO = new BigDecimal(0);
	
	// ~ Fields
	// ==================================================

	private static int width = 90;// 定义图片的width
	private static int height = 35;// 定义图片的height
	private static int codeCount = 4;// 定义图片上显示验证码的个数
	private static int xx = 15;
	private static int fontHeight = 20;
	private static int codeY = 26;
	// private static char[] codeSequence = { 'A', 'B', 'C', 'D', 'E', 'F', 'G',
	// 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R',
	// 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', '0', '1', '2', '3', '4', '5', '6',
	// '7', '8', '9' };
	private static char[] codeSequence = { '0', '1', '2', '3', '4', '5', '6', '7', '8', '9' };

	// ~ Constructors
	// ==================================================

	// ~ Methods
	// ==================================================

	/**
	 * 生成一个map集合 code为生成的验证码 codePic为生成的验证码BufferedImage对象
	 * 
	 * @return
	 */
	public static Map<String, Object> generateCodeAndPic() {

		// 定义图像buffer
		BufferedImage buffImg = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
		// Graphics2D gd = buffImg.createGraphics();
		// Graphics2D gd = (Graphics2D) buffImg.getGraphics();
		Graphics gd = buffImg.getGraphics();
		// 创建一个随机数生成器类
		Random random = new Random();
		// 将图像填充为白色
		gd.setColor(Color.WHITE);
		gd.fillRect(0, 0, width, height);

		// 创建字体，字体的大小应该根据图片的高度来定。
		Font font = new Font("Fixedsys", Font.BOLD, fontHeight);
		// 设置字体。
		gd.setFont(font);

		// 画边框。
		gd.setColor(Color.WHITE);
		gd.drawRect(0, 0, width - 1, height - 1);

		// 随机产生40条干扰线，使图象中的认证码不易被其它程序探测到。
		gd.setColor(Color.BLACK);
		for (int i = 0; i < 30; i++) {
			int x = random.nextInt(width);
			int y = random.nextInt(height);
			int xl = random.nextInt(12);
			int yl = random.nextInt(12);
			gd.drawLine(x, y, x + xl, y + yl);
		}

		// randomCode用于保存随机产生的验证码，以便用户登录后进行验证。
		StringBuffer randomCode = new StringBuffer();
		int red = 0, green = 0, blue = 0;

		// 随机产生codeCount数字的验证码。
		for (int i = 0; i < codeCount; i++) {
			// 得到随机产生的验证码数字。
			String code = String.valueOf(codeSequence[random.nextInt(10)]);
			// 产生随机的颜色分量来构造颜色值，这样输出的每位数字的颜色值都将不同。
			red = random.nextInt(255);
			green = random.nextInt(255);
			blue = random.nextInt(255);

			// 用随机产生的颜色将验证码绘制到图像中。
			gd.setColor(new Color(red, green, blue));
			gd.drawString(code, (i + 1) * xx, codeY);

			// 将产生的四个随机数组合在一起。
			randomCode.append(code);
		}
		Map<String, Object> map = new HashMap<String, Object>();
		// 存放验证码
		map.put("code", randomCode);
		// 存放生成的验证码BufferedImage对象
		map.put("codePic", buffImg);
		return map;
	}

	/**
	 * Bigdecimal转整形字符串
	 * @param b
	 * @return
	 */
	public static String bToIntString(BigDecimal b) {
		return (null == b) ? "0" : String.valueOf(b.setScale(0, BigDecimal.ROUND_HALF_UP));
	}

	/**
	 * Bigdecimal转两位小时字符串
	 * @param b
	 * @return
	 */
	public static String bTo2String(BigDecimal b) {
		return (null == b) ? "0" : String.valueOf(b.setScale(2, BigDecimal.ROUND_HALF_UP));
	}

	/**
	 * 格式化为2为BigDecimal
	 * @param b
	 * @return
	 */
	public static BigDecimal bFormatB2(BigDecimal b) {
		return (null == b) ? new BigDecimal(0) : b.setScale(2, BigDecimal.ROUND_HALF_UP);
	}

	/*public static void main(String[] args) throws Exception {

		// 创建文件输出流对象
		OutputStream out = new FileOutputStream("D://" + System.currentTimeMillis() + ".jpg");
		Map<String, Object> map = CodeUtil.generateCodeAndPic();
		ImageIO.write((RenderedImage) map.get("codePic"), "jpeg", out);
		System.out.println("验证码的值为：" + map.get("code"));
	}*/
}
