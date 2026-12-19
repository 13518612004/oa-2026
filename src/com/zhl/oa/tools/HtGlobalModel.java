package com.zhl.oa.tools;

import com.alibaba.fastjson.JSON;
import com.zhl.oa.model.SdContractListCustom;
import com.zhl.oa.utils.*;
import org.apache.commons.lang3.StringUtils;
import org.apache.poi.xwpf.usermodel.*;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.*;

import java.io.File;
import java.io.FileOutputStream;
import java.math.BigInteger;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.Map;

public class HtGlobalModel {
  // word文档中的待填参数
  private Map<String, String> paramsMap;
  // 规则列表,变化的,想展示哪些,就写对应序号,1~11
  private List<Integer> ruleList;
  // 动态表格数据
//  private List<TestBzHt.ConfirmTable> confirmTableList;

  private static XWPFDocument xwpfDocument;
  // 规则合并行索引记录
  private int table1RowIndex = 0;
  // 分隔符
  public final static String SEPARATE = "~~";

  public HtGlobalModel() {

  }

  public static void main(String[] args) throws Exception {

    Date date1 = DateUtil.parseDate("2024-05-12");
    Date date2 = DateUtil.parseDate("2024-05-05");
    long differenceInMilli = date1.getTime() - date2.getTime();
    int differenceInDays = (int) (differenceInMilli / (1000*60*60*24));

// 输出结果
    System.out.format("相差的天数: %d天", differenceInDays);
   /* File directory = new File("D:\\测试合同模板\\2024-04");

    // 判断目录是否存在
    if (!directory.exists()) {
      // 如果目录不存在，则创建新的目录
      boolean success = directory.mkdirs();
      if (success) {
        System.out.println("Directory created successfully.");
      } else {
        System.out.println("Failed to create directory.");
      }
    } else {
      System.out.println("Directory already exists.");
    }*/
//    HtGlobalModel testHtModel = new HtGlobalModel();
//    testHtModel.build();
  }

  // 生成word
//  public byte[] build() throws Exception {

  /**
   * 生成合同docx
   *
   * @param contract 合同配置
   * @param conBg    变更明细
   * @throws Exception
   */
  public static void build(SdContractListCustom contract, Map<String, Object> conBg) throws Exception {
    LogUtil.debug("》》》》》》》合同数据：" + JSON.toJSONString(contract));
    xwpfDocument = new XWPFDocument();
    setPageMargin(xwpfDocument, 20, 20, 20, 20);
    // 新建分页符
    createConfirm();
    LogUtil.debug(">>>>>>>>>>>>>>>>>>>> 1");
    LogUtil.debug(">>>>>>>>>>>>>>>>>>>> 2");
    createConfirmTable(contract);
    LogUtil.debug(">>>>>>>>>>>>>>>>>>>> 3");
    createNumAndPriceTable(contract);
    LogUtil.debug(">>>>>>>>>>>>>>>>>>>> 4");
    createContractDetail(contract, conBg);
    LogUtil.debug(">>>>>>>>>>>>>>>>>>>> 1");
    createFoot(contract, xwpfDocument);
    // 签名
    createSigner(contract);

//    xwpfDocument.write(new FileOutputStream("D:\\测试合同模板"+ System.currentTimeMillis() +".docx"));
//    xwpfDocument.write(new FileOutputStream("D:\\测试合同模板\\"+ contract.getContractNo() +".docx"));
//    xwpfDocument.close();
    // 版本信息
    generateModel(xwpfDocument, contract);
//    return null;
  }

  public static void generateModel(XWPFDocument xwpfDocument, SdContractListCustom contract) throws Exception {
    String version = contract.getContractNo();
    if (contract.getVersion() > 1) {
      version = contract.getContractNo() + "_v" + contract.getVersion();
    }

    File directory = new File(PropUtil.getString("eqb.contract.path") + OaUtil.getContractNoYear(contract.getContractNo()));

    // 判断目录是否存在
    if (!directory.exists()) {
      // 如果目录不存在，则创建新的目录
      boolean success = directory.mkdirs();
      if (success) {
        System.out.println("Directory created successfully.");
      } else {
        System.out.println("Failed to create directory.");
      }
    } else {
      System.out.println("Directory already exists.");
    }

    try (FileOutputStream fos = new FileOutputStream(directory + "\\" + version + ".docx")) {
      xwpfDocument.write(fos);
    }

    LogUtil.debug("模板生成完毕");
  }

  // 表头
  private static void createConfirm() {

//    createNewPage();
//    createBreak(3);
//    createNewParagraph("宋体", 12, false, null, null, "附表", 400);
    createNewParagraph("宋体", 20, true, ParagraphAlignment.CENTER, null, "首达汽车定车合同", null);
//    createNewParagraph("微软雅黑", 10, false, null, null, "序列号:23012401004", null);

  }

  // 新建表格内容
  private static void createConfirmTable(SdContractListCustom contract) {
    XWPFTable table = xwpfDocument.createTable(2, 4);
    // 设置表格样式
    table.setWidth("100%");
    table.setTableAlignment(TableRowAlign.CENTER);
    table.setCellMargins(80, 50, 80, 50);

    // 基础信息
    List<String> headers = Arrays.asList("合同号", "标准", "客户", "联系人");
//    List<String> datas = Arrays.asList("20240105001 (v2)", "寿光标准", "寿光中汇物流有限公司", "王洪涛13566669999");
    List<String> datas = Arrays.asList(contract.getVersion() > 1 ? contract.getContractNo() + "(v" + contract.getVersion() + ")" : contract.getContractNo(),
            contract.getQybz(), contract.getCompanyName(), contract.getLxrxx());

    XWPFTableRow row = table.getRow(0);
    for (int i = 0; i < headers.size(); i++) {
      XWPFTableCell cell0 = row.getCell(i);
      XWPFParagraph xwpfParagraph0 = cell0.getParagraphArray(0);
      XWPFRun run0 = xwpfParagraph0.createRun();
      run0.setFontFamily("宋体");
      run0.setFontSize(10);
      run0.setBold(true);
      xwpfParagraph0.setAlignment(ParagraphAlignment.CENTER);
      cell0.setVerticalAlignment(XWPFTableCell.XWPFVertAlign.CENTER);
      run0.setText(headers.get(i));
    }

    XWPFTableRow row1 = table.getRow(1);
    for (int i = 0; i < datas.size(); i++) {
      XWPFTableCell cell0 = row1.getCell(i);
      XWPFParagraph xwpfParagraph0 = cell0.getParagraphArray(0);
      XWPFRun run0 = xwpfParagraph0.createRun();
      run0.setFontFamily("宋体");
      run0.setFontSize(10);
      run0.setBold(false);
      xwpfParagraph0.setAlignment(ParagraphAlignment.CENTER);
      cell0.setVerticalAlignment(XWPFTableCell.XWPFVertAlign.CENTER);
      run0.setText(datas.get(i));
    }
  }

  /**
   * 数量价格相关信息
   *
   * @param con 合同明细
   */
  private static void createNumAndPriceTable(SdContractListCustom con) {
    XWPFParagraph paragraph0 = xwpfDocument.createParagraph();
    paragraph0.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph0, 2, 2, 1F);
    createNewRun(paragraph0, 16, "宋体", true, false, "000000", "一、订购标的数量及价格：");

    List<String> headers = Arrays.asList("牵引车", "挂车样式", "规格型号", "颜色(车厢/大梁)", "", "数量", "单 价(元)", "活式运输");
//    List<String> datas = Arrays.asList("解放JH6双驱610马力 (油)", "新国标-鹅颈仓栏~~耐用加强版", "13000*2550*1800", "STR绿", "STR绿", "1", "￥94,000.00", "否");
    String dl = "";
    switch (con.getQydl()) {
      case 1:
        dl = "油";
        break;
      case 2:
        dl = "LNG";
        break;
      case 3:
        dl = "CNG";
        break;
      case 4:
        dl = "电";
        break;
      case 5:
        dl = "甲醇";
        break;
      case 6:
        dl = "氢";
        break;
    }
    List<String> datas = Arrays.asList(con.getQyc() + "(" + dl + ")", con.getN1() + SEPARATE + con.getPack(), con.getGgxx(), con.getN2(), con.getN29(), "1", MoneyToChineseUtils.formatCurrency(con.getPrice()), (con.getSfhy() == 0 ? "是" : "否"));
    List<Integer> widthList = Arrays.asList(1500, 1500, 1400, 900, 900, 600, 1200, 1000);
    XWPFTable table = xwpfDocument.createTable(1, 8);
    // 设置表格样式
    table.setWidth("100%");
    table.setTableAlignment(TableRowAlign.CENTER);
    table.setCellMargins(80, 50, 80, 50);

    // 表头
    XWPFTableRow row = table.getRow(0);
    for (int i = 0; i < headers.size(); i++) {
      XWPFTableCell cell0 = row.getCell(i);
      CTTcPr ctTcPr0 = cell0.getCTTc().addNewTcPr();
      CTTblWidth cellw0 = ctTcPr0.addNewTcW();
      cellw0.setType(STTblWidth.DXA);
      cellw0.setW(BigInteger.valueOf(widthList.get(i)));
      XWPFParagraph xwpfParagraph0 = cell0.getParagraphArray(0);
      XWPFRun run0 = xwpfParagraph0.createRun();
      run0.setFontFamily("宋体");
      run0.setFontSize(10);
      run0.setBold(true);
      xwpfParagraph0.setAlignment(ParagraphAlignment.CENTER);
      cell0.setVerticalAlignment(XWPFTableCell.XWPFVertAlign.CENTER);
      run0.setText(headers.get(i));
    }
    mergeCellsHorizontal(table, 0, 3, 4);

    // 数据
    XWPFTableRow row1 = table.createRow();
    for (int i = 0; i < datas.size(); i++) {
      XWPFTableCell cell0 = row1.getCell(i);
      CTTcPr ctTcPr0 = cell0.getCTTc().addNewTcPr();
      CTTblWidth cellw0 = ctTcPr0.addNewTcW();
      cellw0.setType(STTblWidth.DXA);
      cellw0.setW(BigInteger.valueOf(widthList.get(i)));
      XWPFParagraph xwpfParagraph0 = cell0.getParagraphArray(0);
      XWPFRun run0 = xwpfParagraph0.createRun();
      run0.setFontFamily("宋体");
      run0.setFontSize(10);
      xwpfParagraph0.setAlignment(ParagraphAlignment.CENTER);
      cell0.setVerticalAlignment(XWPFTableCell.XWPFVertAlign.CENTER);

      if (datas.get(i).contains(SEPARATE)) {
        String[] split = datas.get(i).split(SEPARATE);
        run0.setText(split[0]);
        run0.addBreak();
        run0.setText(split[1]);
      } else {
        run0.setText(datas.get(i));
      }
    }
  }

  // 二、上述车辆买受人选装以下配置（单位为mm）：
  private static void createContractDetail(SdContractListCustom con, Map<String, Object> conBg) {
//    createNewParagraph("宋体", 12, true, ParagraphAlignment.LEFT, null, "二、上述车辆买受人选装以下配置（单位为mm）：", 0);

    XWPFParagraph paragraph0 = xwpfDocument.createParagraph();
    paragraph0.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph0, 2, 2, 1F);
    createNewRun(paragraph0, 12, "宋体", true, false, "000000", "二、上述车辆买受人选装以下配置（单位为mm）：");

    List<Integer> widthList = Arrays.asList(1500, 1500, 1400, 900, 900, 600, 1200, 1000);
    XWPFTable table = xwpfDocument.createTable(1, 10);
    // 设置表格样式
//    table.setWidth("10000");
    table.setWidth("100%");
    table.setTableAlignment(TableRowAlign.CENTER);
    table.setCellMargins(80, 50, 80, 50);
//    createRow(true, table, Arrays.asList("1", "牵引销", "90焊接式", "牵引座", "自备", "11", "紧绳器", "42个（对焊）", "", ""));
//    createRow(true, table, Arrays.asList("1", "牵引销", con.getN3(), "牵引座", con.getQyz() == 1 ? "厂配" : "自备", "11", "紧绳器", con.getJsq(), "", ""));
    createRow(true, table, Arrays.asList("1", "牵引销", con.getN3(), "", "", "11", "紧绳器", con.getJsq(), "", ""));
    mergeCellsHorizontal(table, 0, 2, 4);
    mergeCellsHorizontal(table, 0, 7, 9);

//    createRow(false, table, Arrays.asList("1", "离地高", "1300", "前直距", "2450", "12", "附 件", "爬梯:左 小框:2个", "", ""));
    createRow(false, table, Arrays.asList("1", "离地高", con.getLdgd() + "", "前直距", con.getQzj() + "", "12", "附 件", "爬梯:" + con.getN27() + " 小框:" + con.getN24(), "", ""));
    mergeCellsHorizontal(table, 1, 7, 9);

    createRow(false, table, Arrays.asList("1", "中心距", con.getZxj() + "", "后直距", con.getHzj() + "", "12", "附 件", "篷杆:" + con.getPgsl() + " 开孔:" + con.getPgksl(), "", ""));
    mergeCellsHorizontal(table, 2, 7, 9);
    mergeCellsVertically(table, 0, 0, 2);
    mergeCellsVertically(table, 5, 1, 2);
    mergeCellsVertically(table, 6, 1, 2);

//    createRow(false, table, Arrays.asList("2", "车 架", "上8:140 下10:140 立5:开孔", "", "", "13", "工具箱", "\t左:2000全铝（2个门）~~\t右:2600网式", "", ""));
    // 上翼板
    String syb = con.getN4(); //+":"+con.getSybbz()+" ";
    // 下翼板
    String xyb = con.getN5(); //+":"+con.getXybbz()+" ";
    // 立板
    String lb = con.getN6() + ":" + con.getLbbz();
    createRow(false, table, Arrays.asList("2", "车 架", syb + xyb + lb, "", "", "13", "工具箱", "\t左:" + con.getN14() + "~~\t右:" + con.getN15(), "", ""));
    mergeCellsHorizontal(table, 3, 2, 4);
    mergeCellsHorizontal(table, 3, 7, 9);

//    createRow(false, table, Arrays.asList("3", "板 簧", "厂配-空悬*标准", "", "", "14", "备胎支架", "右后", "升降器", "1个"));
    String bhbz = MathUtil.getInteger(con.getBhxz()) == 0 ? "（自备）" : "";
    createRow(false, table, Arrays.asList("3", "板 簧", con.getN7() + bhbz, "", "", "14", "备胎支架", con.getN16(), "升降器", con.getN28()));
    mergeCellsHorizontal(table, 4, 2, 4);

//    createRow(false, table, Arrays.asList("4", "横 梁", "异型称(2.5*80)+3道顺梁（24根）", "", "", "15", "ABS", "威伯科", "继动阀", "厂标"));
    createRow(false, table, Arrays.asList("4", "横 梁", con.getN8() + "（" + con.getGclbz() + "）", "", "", "15", "ABS", con.getN17(), "继动阀", con.getN18()));
    mergeCellsHorizontal(table, 5, 2, 4);

//    createRow(false, table, Arrays.asList("5", "边 梁", "高强140*3.0", "", "", "16", "前支腿", "厂标铝合金", "水包空", "3200"));
    createRow(false, table, Arrays.asList("5", "边 梁", con.getN9(), "", "", "16", "前支腿", con.getN19(), "水包空", con.getN20()));
    mergeCellsHorizontal(table, 6, 2, 4);

//    createRow(false, table, Arrays.asList("6", "防水槽", "内防水", "", "", "17", "漆 面", "喷粉", "", ""));
    createRow(false, table, Arrays.asList("6", "防水槽", con.getN26(), "", "", "17", "漆 面", con.getN48(), "", ""));
    mergeCellsHorizontal(table, 7, 2, 4);
    mergeCellsHorizontal(table, 7, 7, 9);

//    createRow(false, table, Arrays.asList("7", "车厢尺寸", "量包角2550\t(40*60方)", "", "", "18", "轮 圈", "钢圈(金固阿凡达) (12个)", "", ""));
    createRow(false, table, Arrays.asList("7", "车厢尺寸", con.getN25() + "\t(" + con.getN10() + ")", "", "", "18", "轮 圈", ("无".equals(con.getN21()) ? con.getN21() : con.getN21() + "（" + con.getGqsl() + "个）"), "", ""));
    mergeCellsHorizontal(table, 8, 2, 4);
    mergeCellsHorizontal(table, 8, 7, 9);

//    createRow(false, table, Arrays.asList("8", "车厢底板", "高强1.8", "", "", "19", "轮 胎", "卡之力CFR11-12PR (12个)", "", ""));
    String dbbz = StringUtils.isEmpty(con.getCxdbbz()) ? "" : "（" + con.getCxdbbz() + "）";
    createRow(false, table, Arrays.asList("8", "车厢底板", con.getN11() + dbbz, "", "", "19", "轮 胎", ("无".equals(con.getN22()) ? con.getN22() : con.getN22() + "（" + con.getGqsl() + "条）"), "", ""));
    mergeCellsHorizontal(table, 9, 2, 4);
    mergeCellsHorizontal(table, 9, 7, 9);

//    createRow(false, table, Arrays.asList("9", "栏板样式", "6节下开，上两层分体对开", "", "", "20", "车 桥", "富华-10T*1840*ABS*碟刹", "", ""));
    createRow(false, table, Arrays.asList("9", "栏板样式", con.getN12(), "", "", "20", "车 桥", con.getN23(), "", ""));
    mergeCellsHorizontal(table, 10, 2, 4);
    mergeCellsHorizontal(table, 10, 7, 9);

//    createRow(false, table, Arrays.asList("10", "后门样式", "对开全封，外防水方管", "", "", "21", "后边梁4.0", "是", "青藏线", "否"));
//    createRow(false, table, Arrays.asList("10", "后门样式", con.getN13(), "", "", "21", "后边梁4.0", con.getScc() == 0 ? "是" : "否", "青藏线", con.getQzx() == 0 ? "是" : "否"));
    createRow(false, table, Arrays.asList("10", "后门样式", con.getN13(), "", "", "21", "后边梁4.0", (con.getScc() != null && con.getScc() == 0) ? "是" : "否", "青藏线", con.getQzx() == 0 ? "是" : "否"));
    mergeCellsHorizontal(table, 11, 2, 4);
    LogUtil.debug("合同变更明细：" + JSON.toJSONString(conBg));
/*    createRowBz(false, table, Arrays.asList("其它~~选装~~项目",
            "1、外观严格按照公告做ssss~~" +
            "2、加3根顺梁(900元)~~" +
            "3、加1个小框(200元)~~" +
            "4、加6个紧绳器(90元)~~" +
            "5、后尾加蓬杆吊架~~" +
            "6、第1.3.5节站柱做一体销式~~" +
            "7、边篷三件套前置~~" +
            "8、刹车阀用康健，气囊用进口气囊，防护网铝制~~" +
            "9、申请编码202401041914000377087~~" +
            "加配金额总计：1190元~~" +
            "优惠价：1190元~~" +
            "运杂费：0元~~" +
            "              ~~" +
            "~~" +
            "====== 以下是变更记录 ======~~" +
            "~~" +
            "1、轮胎：从卡之力CFR11-12PR变更为卡之力CFR11-18PR。~~" +
            "《第2版(张建20240110)》", "", "", "", "", "", "", "", ""));*/
    // 合同选项
    String htxx = "";
    if (conBg.get("qtxz") != null) {
      htxx += StringUtils.replace(conBg.get("qtxz").toString(), "\n", SEPARATE) +
              "~~优惠价：" + MoneyToChineseUtils.formatCurrency(con.getYhj()) + "元~~" +
              "运杂费：" + MoneyToChineseUtils.formatCurrency(con.getYf()) + "元~~" +
              "              ~~" +
              "~~";
    }

    if (StringUtils.isNotEmpty(conBg.get("bgjl").toString())) {
      htxx += "====== 以下是变更记录 ======~~" +
              "~~" +
              StringUtils.replace(conBg.get("bgjl").toString(), "\n", SEPARATE);
    }
    createRowBz(false, table, Arrays.asList("其它~~选装~~项目", htxx, "", "", "", "", "", "", "", ""));
    mergeCellsHorizontal(table, 12, 1, 9);
    System.out.println("挂车样式："+con.getN1());
    System.out.println("挂车样式："+con.getN1().contains("新国标"));
    if (con.getN1().contains("新国标")) {
      createRowBz(false, table, Arrays.asList("备注", "盘式车轴需配合牵引车的液力缓速器使用，未按要求使用的，出现问题不予以三包。青藏线及特殊路况不适合标准车型，请订购时根据使用工况特殊定制!为保证买方订购车辆生产的准确性及交货日期，在车辆订购完毕后 24 小时内如有配置变更请及时通知，超期不予变更或由买方承担相应费用。未经公司同意，严禁对车辆进行私自改装、 拆卸、焊接等操作，因私自改装、拆卸、焊接等操作造成车辆损坏、故障、产生不良后果的，责任自负，我司将不予保修。~~", "", "", "", "", "", "", "", ""));
    }
    else {
      createRowBz(false, table, Arrays.asList("备注", "青藏线及特殊路况不适合标准车型，请订购时根据使用工况特殊定制！（为保证客户订购车辆生产的准确性及交货日期，在车辆订购完毕后24小时内如有配置变更请及时通知，超期不予变更或由客户承担相应费用。未经公司同意，严禁对车辆进行私自改装，拆卸、焊接等操作，因私自改装、拆卸、焊接等操作造成车辆损坏、故障的（产生不良后果的），我司将不予保修，（不享受我公司售后保障）。使用库存桥上户，出现损失客户自行承担。~~", "", "", "", "", "", "", "", ""));
    }
    mergeCellsHorizontal(table, 13, 1, 9);
  }

  /**
   * 创建合同明细说明
   */
//  private static void createFoot(SdContractListCustom con) {
//    String black = "000000";
//    XWPFParagraph paragraph = xwpfDocument.createParagraph();
//    setParagraphSpacing(paragraph, 3, 0, 1F);
//    paragraph.setAlignment(ParagraphAlignment.LEFT);
//    paragraph.setFirstLineIndent(20 * 20);
//    createNewRun(paragraph, 11, "宋体", true, false, black, "本合同范围内车款总价值为人民币：");
////    createNewRun(paragraph, 11, "宋体", true, true, black,"2292500");
//    createNewRun(paragraph, 11, "宋体", true, true, black, MoneyToChineseUtils.formatCurrency(con.getCjj()));
//    createNewRun(paragraph, 11, "宋体", true, false, black, "元，大写：");
//    createNewRun(paragraph, 11, "宋体", true, true, black, MoneyToChineseUtils.convert(con.getCjj().doubleValue()) + "。");
//
//    // 新建一行（三）
//    XWPFParagraph paragraph1 = xwpfDocument.createParagraph();
//    setParagraphSpacing(paragraph1, 2, 0, 1F);
//    paragraph1.setAlignment(ParagraphAlignment.LEFT);
//    createNewRun(paragraph1, 11, "宋体", true, false, black, "三、付款方式：");
//    createNewRun(paragraph1, 11, "宋体", false, false, black, "买受人在签订本订单后预付定金：");
//    createNewRun(paragraph1, 11, "宋体", false, true, black, MoneyToChineseUtils.formatCurrency(con.getDj()));
//    createNewRun(paragraph1, 11, "宋体", false, false, black, "元,余款 ￥：");
//    createNewRun(paragraph1, 11, "宋体", false, true, black, MoneyToChineseUtils.formatCurrency(con.getCjj().subtract(MathUtil.getBigDecimal(con.getDj()))));
//    createNewRun(paragraph1, 11, "宋体", false, false, black, "元，在提车前全部结清。");
//
//    // 新建一行（四）
//    XWPFParagraph paragraph2 = xwpfDocument.createParagraph();
//    paragraph2.setAlignment(ParagraphAlignment.LEFT);
//    setParagraphSpacing(paragraph2, 2, 0, 1F);
//    createNewRun(paragraph2, 11, "宋体", true, false, black, "四、预计交付日期：");
//    createNewRun(paragraph2, 11, "宋体", false, true, black, "20天");
//    createNewRun(paragraph2, 11, "宋体", false, false, black, "。以实际交车为准(实际交车日期可能有偏差)。如因天气等不可抗拒原因，交货日期顺延。");
//
//    // 新建一行（五）
//    XWPFParagraph paragraph3 = xwpfDocument.createParagraph();
//    paragraph3.setAlignment(ParagraphAlignment.LEFT);
//    setParagraphSpacing(paragraph3, 2, 0, 1F);
//    createNewRun(paragraph3, 11, "宋体", true, false, black, "五、交货方式：");
//    createNewRun(paragraph3, 11, "宋体", false, true, black, "自提");
//    createNewRun(paragraph3, 11, "宋体", false, false, black, "。车辆生产完成后我公司负责通知买受人，如果买受人七日内不付款提车，我公司有权作调剂处理，交车日期另行协商。超过十五天不提车的将收取占库费100元/辆/天，超过一个月不提车视为违约我公司有权对标的物作出任何处理，不再退还定金。");
//    createNewRun(paragraph3, 11, "宋体", true, false, "ff0000", "超过十五天不提车的将收取占库费100元/辆/天，");
//    createNewRun(paragraph3, 11, "宋体", false, false, black, "不再退还定金。");
//
//    // 新建一行（六）
//    XWPFParagraph paragraph4 = xwpfDocument.createParagraph();
//    paragraph4.setAlignment(ParagraphAlignment.LEFT);
//    setParagraphSpacing(paragraph4, 2, 0, 1F);
//    createNewRun(paragraph4, 11, "宋体", true, false, black, "六、如更新、维修的车辆，我公司生产的大梁等部件可能与您的原车件有所不同，恕不另行通知。");
//
//    // 新建一行（七）
//    XWPFParagraph paragraph5 = xwpfDocument.createParagraph();
//    paragraph5.setAlignment(ParagraphAlignment.LEFT);
//    setParagraphSpacing(paragraph5, 2, 0, 1F);
//    createNewRun(paragraph5, 11, "宋体", true, false, black, "七、请认真确认后签字，一切以合同为准。");
//
//    // 新建一行（八）
//    XWPFParagraph paragraph6 = xwpfDocument.createParagraph();
//    paragraph6.setAlignment(ParagraphAlignment.LEFT);
//    setParagraphSpacing(paragraph6, 2, 0, 1F);
//    createNewRun(paragraph6, 11, "宋体", true, false, black, "八、违约责任：");
//    createNewRun(paragraph6, 11, "宋体", false, false, black, "以《合同法》协商解决。协商不成的，由蒙阴县人民法院管辖。");
//    XWPFParagraph paragraph7 = xwpfDocument.createParagraph();
//    paragraph7.setAlignment(ParagraphAlignment.CENTER);
//    setParagraphSpacing(paragraph7, 12, 0, 1F);
////    createNewRun(paragraph7, 12, "宋体", true, false, black,"--------------------- 以下无正文 ---------------------");
////    createNewParagraph("宋体", 12, true, ParagraphAlignment.CENTER, null, "—————————————————————————————— 以下无合同内容 ——————————————————————————————", null);
//  }
  public static void createFoot(SdContractListCustom con, XWPFDocument xwpfDocument) {
    String black = "000000";
    XWPFParagraph paragraph = xwpfDocument.createParagraph();
    setParagraphSpacing(paragraph, 3, 0, 1F);
    paragraph.setAlignment(ParagraphAlignment.LEFT);
    paragraph.setFirstLineIndent(20 * 20);
    createNewRun(paragraph, 11, "宋体", true, false, black, "本合同范围内车款总价值为人民币：");
//    createNewRun(paragraph, 11, "宋体", true, true, black,"2292500");
    createNewRun(paragraph, 11, "宋体", true, true, black, MoneyToChineseUtils.formatCurrency(con.getCjj()));
    createNewRun(paragraph, 11, "宋体", true, false, black, "元，大写：");
    createNewRun(paragraph, 11, "宋体", true, true, black, MoneyToChineseUtils.convert(con.getCjj().doubleValue()) + "。");

    // 新建一行（三）
    XWPFParagraph paragraph1 = xwpfDocument.createParagraph();
    setParagraphSpacing(paragraph1, 2, 0, 1F);
    paragraph1.setAlignment(ParagraphAlignment.LEFT);
    createNewRun(paragraph1, 11, "宋体", true, false, black, "三、付款方式：");
    createNewRun(paragraph1, 11, "宋体", false, false, black, "买方在签订合同后支付人民币：");
    createNewRun(paragraph1, 11, "宋体", false, true, black, MoneyToChineseUtils.formatCurrency(con.getDj()));
    createNewRun(paragraph1, 11, "宋体", false, false, black, "元作为定金；余款：");
    createNewRun(paragraph1, 11, "宋体", false, true, black, MoneyToChineseUtils.formatCurrency(con.getCjj().subtract(MathUtil.getBigDecimal(con.getDj()))));
    createNewRun(paragraph1, 11, "宋体", false, false, black, "元，在提车前全部结清，合同自定金到账之日起生效。");

    // 新建一行（四）
    XWPFParagraph paragraph2 = xwpfDocument.createParagraph();
    paragraph2.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph2, 2, 0, 1F);
//    createNewRun(paragraph2, 11, "宋体", true, false, black, "四、预计交付日期：");
    createNewRun(paragraph2, 11, "宋体", true, false, black, "四、");
    // 交付天数

    // 20251026 update
//    createNewRun(paragraph2, 11, "宋体", false, true, black, OaUtil.getDifferInDays(con.getHtrq(), con.getCcrq()));

//    createNewRun(paragraph2, 11, "宋体", false, true, black, PropUtil.getString("contract.duration.day"));

    createNewRun(paragraph2, 11, "宋体", false, false, black, "预计交付日期以订单下达当日合同生效为前提。订单下达当日因买方定金、签章未完成等造成合同未生效的，交付日期后延；如遇天气，政府政策等不可抗力，交付日期顺延，以实际交车为准。");

    // 新建一行（五）
    XWPFParagraph paragraph3 = xwpfDocument.createParagraph();
    paragraph3.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph3, 2, 0, 1F);
    createNewRun(paragraph3, 11, "宋体", true, false, black, "五、交货方式：");
    createNewRun(paragraph3, 11, "宋体", false, true, black, "自提");
    createNewRun(paragraph3, 11, "宋体", false, false, black, "。车辆生产完成后，如果买方七日内不付款提车，我公司有权作调剂处理，交车日期另行协商。");
    createNewRun(paragraph3, 11, "宋体", true, false, "ff0000", "超过十天不提车的将收取占库费100元/辆/天，");
    createNewRun(paragraph3, 11, "宋体", false, false, black, "超过一个月不提车视为违约，我公司有权对标的物作出任何处理，定金不再退还。");

    // 新建一行（六）
    XWPFParagraph paragraph4 = xwpfDocument.createParagraph();
    paragraph4.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph4, 2, 0, 1F);
    createNewRun(paragraph4, 11, "宋体", true, false, black, "六、提车人需提供有效的提车凭证及身份证明。");

    // 新建一行（七）
    XWPFParagraph paragraph5 = xwpfDocument.createParagraph();
    paragraph5.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph5, 2, 0, 1F);
    createNewRun(paragraph5, 11, "宋体", true, false, black, "七、如更新、维修的车辆，我公司生产的大梁等部件可能与您的原车件有所不同，恕不另行通知。");

    // 新建一行（八）
    XWPFParagraph paragraph6 = xwpfDocument.createParagraph();
    paragraph6.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph6, 2, 0, 1F);
    createNewRun(paragraph6, 11, "宋体", true, false, black, "八、买方在提车/收车时须认真检查卖方所提供的车辆证件、手续是否齐全，并对该车的外观使用性能进行检查确认，有异议的，应在3日内书面提出，未提出书面异议视为验收合格，售后三包以交车时提供的售后服务手册为准。因下列原因造成车辆损坏、其他财产或第三人人身和财产损失，由买方负责:");
    createNewRun(paragraph6, 11, "宋体", false, false, black, "(1)买方运输、移动、保管、维修车辆不善;(2)未经卖方出具的书面文件(盖公章)许可，自行拆卸或改装车辆;(3)正常的自然磨损或腐蚀;(4)买方违反国家法规、随车资料的规定使用、保养、维修车辆;(5)买方在车辆上使用了非卖方公司指定的零部件; (6)其他卖方不负责的情况。");

    // 新建一行（九）
    XWPFParagraph paragraph7 = xwpfDocument.createParagraph();
    paragraph7.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph7, 2, 0, 1F);
    createNewRun(paragraph7, 11, "宋体", true, false, black, "九、违约责任:");
    createNewRun(paragraph7, 11, "宋体", false, false, black, "以《中华人民共和国民法典》等相关法律法规协商解决，协商不成的，双方一致同意由蒙阴县人民法院管辖。");

    XWPFParagraph paragraph8 = xwpfDocument.createParagraph();
    paragraph8.setAlignment(ParagraphAlignment.CENTER);
    setParagraphSpacing(paragraph8, 12, 0, 1F);
//    createNewRun(paragraph7, 12, "宋体", true, false, black,"--------------------- 以下无正文 ---------------------");
//    createNewParagraph("宋体", 12, true, ParagraphAlignment.CENTER, null, "—————————————————————————————— 以下无合同内容 ——————————————————————————————", null);
  }

  /**
   * 签名项目
   */
  private static void createSigner(SdContractListCustom contact) {
    createNewParagraph("宋体", 16, true, ParagraphAlignment.CENTER, null, "", null);
    XWPFTable table0 = xwpfDocument.createTable(1, 2);
    // 设置表格样式
    table0.setWidth("100%");
    LogUtil.debug("宽度：" + table0.getWidth());
    table0.setTableAlignment(TableRowAlign.CENTER);
    table0.setCellMargins(80, 200, 80, 50);
    setBorderColor(table0, "ffffff");
    XWPFTableRow row0 = table0.getRow(0);
//    createSimpleRow(row0, 0, "委托代理人：~~\t\t\t张三~~~~日期：2024年1月24日", 2250, true, 12);
    createSimpleRow(row0, 0, "(供方)委托代理人（签字/盖章）：~~~~\t\t\t" + contact.getSalesUser() + "~~~~日期：" + DateUtil.formatDateZ(), 2250, true, 12);
    createSimpleRow(row0, 1, "(需方)委托代理人（签字/盖章）：~~~~\t\t\t ~~~~日期：  年  月  日", 2250, true, 12);
    createNewParagraph("宋体", 2, true, ParagraphAlignment.CENTER, null, "", null);

  }

  /**
   * 设置段落缩进
   *
   * @param left  左缩进值 磅
   * @param right 右缩进值 磅
   */
  public static void setParagraphInd(XWPFParagraph paragraph, float left, float right) {
    CTPPr ppr = paragraph.getCTP().getPPr();
    if (ppr == null) {
      ppr = paragraph.getCTP().addNewPPr();
    }
    CTInd ctInd = ppr.isSetInd() ? ppr.getInd() : ppr.addNewInd();
    if (left >= 0) {
      ctInd.setLeft(BigInteger.valueOf(Math.round(left * 20)));
    }
    if (right >= 0) {
      ctInd.setRight(BigInteger.valueOf(Math.round(right * 20)));
    }
  }


  /**
   * 创建一个run
   *
   * @param paragraph
   * @param fontSize
   * @param fontFamily
   * @param bold
   * @param underline
   * @param text
   */
  private static void createNewRun(XWPFParagraph paragraph, int fontSize, String fontFamily, boolean bold, boolean underline, String color, String text) {
    XWPFRun run1 = paragraph.createRun();
    run1.setFontSize(fontSize);
    run1.setFontFamily(fontFamily);
    run1.setText(text);
    run1.setColor(color);
    if (bold) {
      run1.setBold(true);
    }
    if (underline) {
      run1.setUnderline(UnderlinePatterns.SINGLE);
    }
  }

  /**
   * 创建新页
   */
  private void createNewPage() {
    XWPFParagraph paragraph = xwpfDocument.createParagraph();
    paragraph.setPageBreak(true);
  }

  /**
   * 回车
   */
  private void createBreak(int time) {
    XWPFParagraph paragraph = xwpfDocument.createParagraph();
    XWPFRun run = paragraph.createRun();
    for (int i = 0; i < time; i++) {
      run.addBreak(BreakClear.ALL);
    }
  }

  /**
   * 新建段落
   *
   * @param fontFamily 字体
   * @param fontSize   字号
   * @param bold       是否加粗
   * @param alignment  对齐方式
   * @param underline  下划线
   * @param text       文本
   * @param indent     缩进
   */
  private static void createNewParagraph(String fontFamily, Integer fontSize, Boolean bold, ParagraphAlignment alignment, UnderlinePatterns underline, String text, Integer indent) {

    XWPFParagraph xwpfParagraph0 = xwpfDocument.createParagraph();
    // 判断对齐方式
    if (alignment != null) {
      xwpfParagraph0.setAlignment(alignment);
    }
    // 缩进
    if (indent != null) {
      xwpfParagraph0.setFirstLineIndent(indent);
    }

    XWPFRun run0 = xwpfParagraph0.createRun();
    run0.setFontFamily(fontFamily);
    run0.setFontSize(fontSize);
    run0.setBold(bold);
    // 下划线
    if (underline != null) {
      run0.setUnderline(underline);
    }
    run0.setText(text);
  }

  /**
   * 合并行
   *
   * @param table   要合并单元格的表格
   * @param col     要合并哪一列的单元格
   * @param fromRow 从哪一行开始合并单元格
   * @param toRow   合并到哪一个行
   */
  private static void mergeCellsVertically(XWPFTable table, int col, int fromRow, int toRow) {
    for (int rowIndex = fromRow; rowIndex <= toRow; rowIndex++) {
      XWPFTableCell cell = table.getRow(rowIndex).getCell(col);
      if (rowIndex == fromRow) {
        // The first merged cell is set with RESTART merge value
        cell.getCTTc().addNewTcPr().addNewVMerge().setVal(STMerge.RESTART);
      } else {
        // Cells which join (merge) the first one, are set with CONTINUE
        cell.getCTTc().addNewTcPr().addNewVMerge().setVal(STMerge.CONTINUE);
      }
    }
  }

  /**
   * @Description: 跨列合并
   * table      要合并单元格的表格
   * row        要合并哪一行的单元格
   * fromCell   开始合并的单元格
   * toCell     合并到哪一个单元格
   */
  private static void mergeCellsHorizontal(XWPFTable table, int row, int fromCell, int toCell) {
    for (int cellIndex = fromCell; cellIndex <= toCell; cellIndex++) {
      XWPFTableCell cell = table.getRow(row).getCell(cellIndex);
      if (cellIndex == fromCell) {
        // The first merged cell is set with RESTART merge value
        cell.getCTTc().addNewTcPr().addNewHMerge().setVal(STMerge.RESTART);
      } else {
        // Cells which join (merge) the first one, are set with CONTINUE
        cell.getCTTc().addNewTcPr().addNewHMerge().setVal(STMerge.CONTINUE);
      }
    }
  }

  /**
   * @param firstCreate 是否是首次创建,因为第一次不需要调用createRow,调用getRow即可
   * @param table       表格对象
   * @param values      值列表
   */
  private static void createRow(Boolean firstCreate, XWPFTable table, List<String> values) {
    XWPFTableRow row0 = null;
    if (firstCreate) {
      row0 = table.getRow(0);
    } else {
      row0 = table.createRow();
    }
    List<Integer> widthList = Arrays.asList(400, 1000, 1100, 1000, 1000, 400, 1000, 1100, 1000, 1000);
    List<Boolean> boldList = Arrays.asList(true, true, false, true, false, true, true, false, true, false);

    for (int i = 0; i < values.size(); i++) {
      createConRow(row0, i, values.get(i), widthList.get(i), boldList.get(i));
    }
  }

  /**
   * @param firstCreate 是否是首次创建,因为第一次不需要调用createRow,调用getRow即可
   * @param table       表格对象
   * @param values      值列表
   */
  private static void createRowBz(Boolean firstCreate, XWPFTable table, List<String> values) {
    XWPFTableRow row0 = null;
    if (firstCreate) {
      row0 = table.getRow(0);
    } else {
      row0 = table.createRow();
    }
    List<Integer> widthList = Arrays.asList(400, 1000, 1100, 1000, 1000, 400, 1000, 1100, 1000, 1000);
    List<Boolean> boldList = Arrays.asList(true, false, false, false, false, true, true, false, true, false);

    for (int i = 0; i < values.size(); i++) {
      createConRow(row0, i, values.get(i), widthList.get(i), boldList.get(i));
    }
  }

  /**
   * 新增合同行
   *
   * @param row0  行
   * @param col   列
   * @param value cellValue
   * @param width 列宽
   * @param bold  是否加粗
   */
  private static void createConRow(XWPFTableRow row0, int col, String value, int width, boolean bold) {
    createSimpleRow(row0, col, value, width, bold, 10);
  }

  /**
   * 创建普通行
   *
   * @param row0     行
   * @param col      列
   * @param value    值
   * @param width    宽度
   * @param bold     加粗
   * @param fontSize 字号
   */
  private static void createSimpleRow(XWPFTableRow row0, int col, String value, int width, boolean bold, int fontSize) {
    XWPFTableCell cell0 = row0.getCell(col);

    CTTcPr tcpr0 = cell0.getCTTc().addNewTcPr();
    CTTblWidth cellw0 = tcpr0.addNewTcW();
    cellw0.setType(STTblWidth.DXA);
    cellw0.setW(BigInteger.valueOf(width));

    XWPFParagraph xwpfParagraph0 = cell0.getParagraphArray(0);
    XWPFRun run0 = xwpfParagraph0.createRun();
    run0.setFontFamily("宋体");
    run0.setFontSize(fontSize);
    run0.setBold(bold);
    run0.setVerticalAlignment(String.valueOf(TextAlignment.CENTER));
    if (value.contains("~~")) {
      xwpfParagraph0.setAlignment(ParagraphAlignment.LEFT);
      String[] values = value.split("~~");
      int length = values.length;
      for (int i = 0; i < length; i++) {
        run0.setText(values[i]);
        if (i < length - 1) {
          run0.addBreak();
        }
      }
    } else {
      xwpfParagraph0.setAlignment(ParagraphAlignment.CENTER);
      run0.setText(value);
    }
    cell0.setVerticalAlignment(XWPFTableCell.XWPFVertAlign.CENTER);
  }

  /**
   * 设置页边距 单位 磅
   */
  public static void setPageMargin(XWPFDocument document, int left, int top, int right, int bottom) {
    //一磅 = 20缇
    CTBody body = document.getDocument().getBody();
    CTSectPr sectPr = body.isSetSectPr() ? body.getSectPr() : body.addNewSectPr();
    CTPageMar ctpagemar = sectPr.isSetPgMar() ? sectPr.getPgMar() : sectPr.addNewPgMar();
    ctpagemar.setLeft(new BigInteger((left * 20) + ""));
    ctpagemar.setTop(new BigInteger((top * 20) + ""));
    ctpagemar.setRight(new BigInteger((right * 20) + ""));
    ctpagemar.setBottom(new BigInteger((bottom * 20) + ""));
  }

  /**
   * 调整段落间距【对应word段落设置-间距设置】
   *
   * @param before   段前  磅
   * @param after    段后  磅
   * @param multiple 几倍行距
   */
  public static void setParagraphSpacing(XWPFParagraph paragraph, float before, float after, float multiple) {
    CTPPr ppr = paragraph.getCTP().getPPr();
    if (ppr == null) {
      ppr = paragraph.getCTP().addNewPPr();
    }
    CTSpacing spacing = ppr.isSetSpacing() ? ppr.getSpacing() : ppr.addNewSpacing();
    spacing.setBefore(Math.round(before * 20));
    spacing.setAfter(Math.round(after * 20));
    spacing.setLine(Math.round(240 * multiple));
    spacing.setLineRule(STLineSpacingRule.AUTO);
  }

  /**
   * 设置边框颜色
   *
   * @param table
   * @param color
   */
  private static void setBorderColor(XWPFTable table, String color) {
    CTTblBorders borders = table.getCTTbl().getTblPr().addNewTblBorders();
    CTBorder hBorder = borders.addNewInsideH();
    hBorder.setVal(STBorder.Enum.forString("single"));  // 线条类型
    hBorder.setSz(new BigInteger("1")); // 线条大小
    hBorder.setColor(color); // 设置颜色  "000000"

    CTBorder vBorder = borders.addNewInsideV();
    vBorder.setVal(STBorder.Enum.forString("single"));
    vBorder.setSz(new BigInteger("1"));
    vBorder.setColor(color);

    CTBorder lBorder = borders.addNewLeft();
    lBorder.setVal(STBorder.Enum.forString("single"));
    lBorder.setSz(new BigInteger("1"));
    lBorder.setColor(color);

    CTBorder rBorder = borders.addNewRight();
    rBorder.setVal(STBorder.Enum.forString("single"));
    rBorder.setSz(new BigInteger("1"));
    rBorder.setColor(color);

    CTBorder tBorder = borders.addNewTop();
    tBorder.setVal(STBorder.Enum.forString("single"));
    tBorder.setSz(new BigInteger("1"));
    tBorder.setColor(color);

    CTBorder bBorder = borders.addNewBottom();
    bBorder.setVal(STBorder.Enum.forString("single"));
    bBorder.setSz(new BigInteger("1"));
    bBorder.setColor(color);

//    table.createRow(); // 增加一行
  }
}
