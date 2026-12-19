package com.zhl.oa.erp;

import java.io.InputStream;
import java.io.OutputStreamWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

import com.zhl.oa.utils.LogUtil;

/**
 * 合同
 * @author 张龙
 *
 */
public class Contract {

	void createContract() {
		
		String json = "{session:\"d96a5da23779939d9950263b75e5199392fea7c64797f0025d160d2775400253413118aea3cc3eba24f147fd250a53feca6f00a38cd3a610\",cmdkey:\"__sys_dosave\", datas:[";
//        json += " {id:\"ord\", val:\"2001\"},";		//数据唯一标识
        json += " {id:\"company\", val:\"0\"},";		//关联客户
        json += " {id:\"htid\", val:\"20190210002\"},";		//合同编号
        json += " {id:\"title\", val:\"......\"},";		//合同主题
        json += " {id:\"date3\", val:\"2019-02-10\"},";		//签订日期
        json += " {id:\"date1\", val:\"2019-02-10\"},";		//开始日期
        json += " {id:\"date2\", val:\"2020-02-09\"},";		//结束日期
        json += " {id:\"cateid\", val:\"0\"},";		//销售人员
        json += " {id:\"person2id\", val:\"0\"},";		//对方代表
        json += " {id:\"sort\", val:\"193\"},";		//合同分类
        json += " {id:\"complete1\", val:\"195\"},";		//合同状态
        json += " {id:\"bz\", val:\"14\"},";		//币　　种
        json += " {id:\"premoney\", val:\"0.00000\"},";		//合同总额
        json += " {id:\"yhtype\", val:\"0\"},";		//优惠方式
        json += " {id:\"money1\", val:\"0.00000\"},";		//优惠后总额
        json += " {id:\"fqhk\", val:\"1\"},";		//回款计划
        json += " {id:\"paybackMode\", val:\"1\"},";		//收款类型
        json += " {id:\"invoicePlan\", val:\"2\"},";		//开票计划
        json += " {id:\"invoiceMode\", val:\"0\"},";		//开票类型
        json += " {id:\"extras\", val:\"0\"},";		//运杂费
        json += " {id:\"repairOrderid\", val:\"0\"},";		//repairOrderid
        json += " {id:\"@contractlist\", val:\"......\"},";		//
        json += " {id:\"jh_intro3\", val:\"......\"},";		//付款方式
        json += " {id:\"jh_intro4\", val:\"......\"},";		//交货地址
        json += " {id:\"jh_intro5\", val:\"......\"},";		//交货方式
        json += " {id:\"jh_intro6\", val:\"......\"},";		//交货时间
        json += " {id:\"jh_intro1\", val:\"......\"},";		//配件
        json += " {id:\"jh_intro2\", val:\"......\"},";		//备注
        json += " {id:\"yh_money\", val:\"0.00000\"},";		//优惠金额
        json += " {id:\"yh_zk\", val:\"1.00\"},";		//折扣
        json += " {id:\"invoicePlanType\", val:\"204\"},";		//票据类型
        json += " {id:\"@danh_18\", val:\"......\"},";		//牵引车
        json += " {id:\"@meju_19\", val:\"810\"},";		//动力
        json += " {id:\"@meju_12\", val:\"799\"},";		//挂车样式
        json += " {id:\"@danh_13\", val:\"......\"},";		//规格型号
        json += " {id:\"@danh_14\", val:\"......\"},";		//车厢颜色
        json += " {id:\"@danh_15\", val:\"......\"},";		//大梁颜色
        json += " {id:\"@meju_55\", val:\"992\"},";		//上翼板
        json += " {id:\"@meju_56\", val:\"1010\"},";		//下翼板
        json += " {id:\"@meju_20\", val:\"814\"},";		//立板
        json += " {id:\"@Numr_21\", val:\"......\"},";		//离地高
        json += " {id:\"@Numr_22\", val:\"......\"},";		//后转半径
        json += " {id:\"@Numr_23\", val:\"......\"},";		//前转半径
        json += " {id:\"@Numr_24\", val:\"......\"},";		//中心距
        json += " {id:\"@meju_25\", val:\"817\"},";		//牵引销
        json += " {id:\"@meju_26\", val:\"819\"},";		//牵引座
        json += " {id:\"@meju_27\", val:\"1165\"},";		//板簧
        json += " {id:\"@meju_28\", val:\"1026\"},";		//贯穿梁
        json += " {id:\"@meju_29\", val:\"821\"},";		//边梁
        json += " {id:\"@meju_30\", val:\"824\"},";		//防水槽
        json += " {id:\"@danh_31\", val:\"......\"},";		//车厢尺寸
        json += " {id:\"@danh_32\", val:\"......\"},";		//车厢底板
        json += " {id:\"@meju_33\", val:\"827\"},";		//侧栏板样式
        json += " {id:\"@meju_34\", val:\"839\"},";		//后门样式
        json += " {id:\"@meju_35\", val:\"938\"},";		//蓬杆类型
        json += " {id:\"@Numr_46\", val:\"......\"},";		//蓬杆数量
        json += " {id:\"@meju_47\", val:\"943\"},";		//爬梯
        json += " {id:\"@meju_48\", val:\"946\"},";		//小框
        json += " {id:\"@danh_36\", val:\"......\"},";		//紧绳器
        json += " {id:\"@meju_37\", val:\"883\"},";		//工具箱左
        json += " {id:\"@meju_45\", val:\"910\"},";		//工具箱右
        json += " {id:\"@meju_38\", val:\"875\"},";		//备胎支架
        json += " {id:\"@meju_39\", val:\"881\"},";		//备胎升降器
        json += " {id:\"@meju_40\", val:\"846\"},";		//ABS
        json += " {id:\"@meju_41\", val:\"866\"},";		//水包空
        json += " {id:\"@meju_42\", val:\"850\"},";		//轮圈
        json += " {id:\"@danh_43\", val:\"......\"},";		//轮圈数
        json += " {id:\"@danh_62\", val:\"sdsd001\"},";		//轮胎型号
        json += " {id:\"@danh_50\", val:\"......\"},";		//轮胎个数
        json += " {id:\"@meju_44\", val:\"861\"},";		//车桥
        json += " {id:\"@date_51\", val:\"......\"},";		//交付日期
        json += " {id:\"@Numr_52\", val:\"......\"},";		//预付定金
        json += " {id:\"@Numr_53\", val:\"......\"},";		//余款
        json += " {id:\"@meju_54\", val:\"982\"},";		//交货方式
        json += " {id:\"@beiz_65\", val:\"......\"},";		//公告信息
        json += " {id:\"intro\", val:\"......\"},";		//合同概要
        json += " {id:\"chance\", val:\"0\"}";		//关联项目
        json += "]}";
        try{
            URL url = new URL("http://192.168.0.6:81/SYSA/mobilephone/salesmanage/contract/add.asp");
            HttpURLConnection cn = (HttpURLConnection) url.openConnection();  
            cn.setDoOutput(true);  
            cn.setDoInput(true);  
            cn.setUseCaches(false);  
            cn.setInstanceFollowRedirects(true);  
            cn.setRequestMethod("POST");
            //接口规定content-type值必须为application/zsml，本案例采用utf-8编码，该编码为默认编码方式，也可不写。
            cn.setRequestProperty("Content-Type", "application/zsml; charset=utf-8");
            cn.connect(); 
            OutputStreamWriter out = new OutputStreamWriter(cn.getOutputStream(), StandardCharsets.UTF_8);
            out.append(json);  
            out.flush();  
            out.close();
            int length = cn.getContentLength();
            InputStream is = cn.getInputStream();  
            if (length != -1) {  
                byte[] data = new byte[length];  
                byte[] temp = new byte[512];  
                int readLen = 0;  
                int destPos = 0;  
                while ((readLen = is.read(temp)) > 0) {  
                    System.arraycopy(temp, 0, data, destPos, readLen);  
                    destPos += readLen;  
                }  
                String result = new String(data, StandardCharsets.UTF_8);
                LogUtil.debug(result);  //输出接口返回结果
            }
        } catch(Exception e) {
            LogUtil.debug(e.getMessage());
        }
    }
	
	public static void main(String[] args) {
		Contract contract = new Contract();
		contract.createContract();
	}
}
