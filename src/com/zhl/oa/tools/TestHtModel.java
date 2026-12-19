package com.zhl.oa.tools;

import org.apache.poi.xwpf.usermodel.*;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.*;

import java.io.FileOutputStream;
import java.math.BigInteger;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

public class TestHtModel {
  // word文档中的待填参数
  private Map<String, String> paramsMap;
  // 规则列表,变化的,想展示哪些,就写对应序号,1~11
  private List<Integer> ruleList;
  // 动态表格数据
//  private List<TestBzHt.ConfirmTable> confirmTableList;

  private XWPFDocument xwpfDocument;
  // 规则合并行索引记录
  private int table1RowIndex = 0;

  public TestHtModel() {

  }

  public static void main(String[] args) throws Exception {
    TestHtModel testHtModel = new TestHtModel();
    testHtModel.build();

  }

  // 生成word
  public byte[] build() throws Exception {
    xwpfDocument = new XWPFDocument();
    setPageMargin(xwpfDocument, 20, 20, 20, 20);
    // 新建分页符
    createConfirm();
    System.out.println(1);
    createSigner();
    System.out.println(2);
    createConfirmTable();
    createNumAndPriceTable();
    createContractDetail();
    createFoot();
    System.out.println(3);
    xwpfDocument.write(new FileOutputStream("D:\\测试合同模板219.docx"));
    xwpfDocument.close();
    System.out.println("模板生成完毕");
    return null;
  }

  // 表头
  private void createConfirm() {

//    createNewPage();
//    createBreak(3);
//    createNewParagraph("宋体", 12, false, null, null, "附表", 400);
    createNewParagraph("宋体", 16, true, ParagraphAlignment.CENTER, null, "首达汽车定车合同", null);
//    createNewParagraph("微软雅黑", 10, false, null, null, "序列号:23012401004", null);

  }

  // 新建表格内容
  private void createConfirmTable() {
    XWPFTable table = xwpfDocument.createTable(3, 4);
    // 设置表格样式
    table.setWidth("100%");
    table.setTableAlignment(TableRowAlign.CENTER);
    table.setCellMargins(80, 50, 80, 50);

    // 基础信息
    XWPFTableRow row0 = table.getRow(0);
    row0.getCell(0).setText("合同号：20240105001 (v2)");
    row0.getCell(1).setText("区域：鲁东区");
    row0.getCell(2).setText("销售人员：张建");
    row0.getCell(3).setText("新旧车: 新车");

    XWPFTableRow row1 = table.getRow(1);
    row1.getCell(0).setText("销售方式: 零售");
    row1.getCell(1).setText("合同日期：2024-01-05");
    row1.getCell(2).setText("出车日期：2024-01-15");
    row1.getCell(3).setText("标准：寿光标准");

    XWPFTableRow row2 = table.getRow(2);
    row2.getCell(0).setText("客户(汽贸):寿光中汇物流有限公司");
    row2.getCell(1).setText("");
    row2.getCell(2).setText("联系人:王洪涛");
    row2.getCell(3).setText("电话:13566669999");

    mergeCellsHorizontal(table, 2, 0, 1);
  }

  /**
   * 数量价格相关信息
   */
  private void createNumAndPriceTable() {
//    createNewParagraph("宋体", 12, true, ParagraphAlignment.LEFT, null, "一、订购标的数量及价格：", 0);

    XWPFParagraph paragraph0 = xwpfDocument.createParagraph();
    paragraph0.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph0, 2, 2, 1F);
    createNewRun(paragraph0, 12, "宋体", true, false, "000000","一、订购标的数量及价格：");

    List<String> headers = Arrays.asList("牵引车", "挂车样式", "规格型号", "颜色(车厢/大梁)", "", "数量", "单 价(元)", "活式运输");
    List<String> datas = Arrays.asList("解放JH6双驱610马力 (油)", "新国标-鹅颈仓栏~~耐用加强版", "13000*2550*1800", "STR绿", "STR绿", "1", "￥94,000.00", "否");
    List<Integer> widthList = Arrays.asList(1500, 1500, 1400, 900, 900, 600, 1200, 1000);
    XWPFTable table = xwpfDocument.createTable(1, 8);
    // 设置表格样式
//    table.setWidth("992000");
//    table.setWidth("13737");
    table.setWidth("100%");
    table.setTableAlignment(TableRowAlign.CENTER);
    table.setCellMargins(80, 50, 80, 50);

    // 表头
    XWPFTableRow row = table.getRow(0);
    for (int i = 0; i < headers.size(); i++) {
//      row.getCell(i).setText(headers.get(i));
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

      if (datas.get(i).contains("~~")) {
        String[] split = datas.get(i).split("~~");
        run0.setText(split[0]);
        run0.addBreak();
        run0.setText(split[1]);
      } else {
        run0.setText(datas.get(i));
      }
    }
  }

  // 二、上述车辆买受人选装以下配置（单位为mm）：
  private void createContractDetail() {
//    createNewParagraph("宋体", 12, true, ParagraphAlignment.LEFT, null, "二、上述车辆买受人选装以下配置（单位为mm）：", 0);

    XWPFParagraph paragraph0 = xwpfDocument.createParagraph();
    paragraph0.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph0, 2, 2, 1F);
    createNewRun(paragraph0, 12, "宋体", true, false, "000000","二、上述车辆买受人选装以下配置（单位为mm）：");

    List<Integer> widthList = Arrays.asList(1500, 1500, 1400, 900, 900, 600, 1200, 1000);
    XWPFTable table = xwpfDocument.createTable(1, 10);
    // 设置表格样式
//    table.setWidth("10000");
    table.setWidth("100%");
    table.setTableAlignment(TableRowAlign.CENTER);
    table.setCellMargins(80, 50, 80, 50);
//    List<String> values = Arrays.asList("1","牵引销","90焊接式","牵引座","自备","10","后门样式","对开全封，外防水方管","","");
    createRow(true, table, Arrays.asList("1", "牵引销", "90焊接式", "牵引座", "自备", "11", "紧绳器", "42个（对焊）", "", ""));
    mergeCellsHorizontal(table, 0, 7, 9);

    createRow(false, table, Arrays.asList("1", "离地高", "1300", "前直距", "2450", "12", "附 件", "爬梯:左 小框:2个", "", ""));
    mergeCellsHorizontal(table, 1, 7, 9);

    createRow(false, table, Arrays.asList("1", "中心距", "900", "后直距", "1850", "12", "附 件", "篷杆:26 开孔:26", "", ""));
    mergeCellsHorizontal(table, 2, 7, 9);
    mergeCellsVertically(table, 0, 0, 2);
    mergeCellsVertically(table, 5, 1, 2);
    mergeCellsVertically(table, 6, 1, 2);

    createRow(false, table, Arrays.asList("2", "车 架", "上8:140 下10:140 立5:开孔", "", "", "13", "工具箱", "\t左:2000全铝（2个门）~~\t右:2600网式", "", ""));
    mergeCellsHorizontal(table, 3, 2, 4);
    mergeCellsHorizontal(table, 3, 7, 9);

    createRow(false, table, Arrays.asList("3", "板 簧", "厂配-空悬*标准", "", "", "14", "备胎支架", "右后", "升降器", "1个"));
    mergeCellsHorizontal(table, 4, 2, 4);

    createRow(false, table, Arrays.asList("4", "横 梁", "异型称(2.5*80)+3道顺梁（24根）", "", "", "15", "ABS", "威伯科", "继动阀", "厂标"));
    mergeCellsHorizontal(table, 5, 2, 4);

    createRow(false, table, Arrays.asList("5", "边 梁", "高强140*3.0", "", "", "16", "前支腿", "厂标铝合金", "水包空", "3200"));
    mergeCellsHorizontal(table, 6, 2, 4);

    createRow(false, table, Arrays.asList("6", "防水槽", "内防水", "", "", "17", "漆 面", "喷粉", "", ""));
    mergeCellsHorizontal(table, 7, 2, 4);
    mergeCellsHorizontal(table, 7, 7, 9);

    createRow(false, table, Arrays.asList("7", "车厢尺寸", "量包角2550\t(40*60方)", "", "", "18", "轮 圈", "钢圈(金固阿凡达) (12个)", "", ""));
    mergeCellsHorizontal(table, 8, 2, 4);
    mergeCellsHorizontal(table, 8, 7, 9);

    createRow(false, table, Arrays.asList("8", "车厢底板", "高强1.8", "", "", "19", "轮 胎", "卡之力CFR11-12PR (12个)", "", ""));
    mergeCellsHorizontal(table, 9, 2, 4);
    mergeCellsHorizontal(table, 9, 7, 9);

    createRow(false, table, Arrays.asList("9", "栏板样式", "6节下开，上两层分体对开", "", "", "20", "车 桥", "富华-10T*1840*ABS*碟刹", "", ""));
    mergeCellsHorizontal(table, 10, 2, 4);
    mergeCellsHorizontal(table, 10, 7, 9);

    createRow(false, table, Arrays.asList("10", "后门样式", "对开全封，外防水方管", "", "", "21", "后边梁4.0", "是", "青藏线", "否"));
    mergeCellsHorizontal(table, 11, 2, 4);
    createRowBz(false, table, Arrays.asList("其它~~选装~~项目", "1、外观严格按照公告做~~" +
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
            "《第2版(张建20240110)》", "", "", "", "", "", "", "", ""));
    mergeCellsHorizontal(table, 12, 1, 9);
    createRowBz(false, table, Arrays.asList("备注", "青藏线及特殊路况不适合标准车型，请订购时根据使用工况特殊定制！（为保证客户订购车辆生产的准确性及交货日期，在车辆订购完毕后24小时内如有配置变更请及时通知，超期不予变更或由客户承担相应费用。未经公司同意，严禁对车辆进行私自改装，拆卸、焊接等操作，因私自改装、拆卸、焊接等操作造成车辆损坏、故障的（产生不良后果的），我司将不予保修，（不享受我公司售后保障）。使用库存桥上户，出现损失客户自行承担。~~", "", "", "", "", "", "", "", ""));
    mergeCellsHorizontal(table, 13, 1, 9);
  }

  /**
   * 创建合同明细说明
   */
  private void createFoot() {
    String black = "000000";
    XWPFParagraph paragraph = xwpfDocument.createParagraph();
    setParagraphSpacing(paragraph, 3, 0 , 1F);
    paragraph.setAlignment(ParagraphAlignment.LEFT);
    paragraph.setFirstLineIndent(20 * 20);
    createNewRun(paragraph, 11, "宋体", true, false, black, "本合同范围内车款总价值为人民币￥：");
    createNewRun(paragraph, 11, "宋体", true, true, black,"2292500");
    createNewRun(paragraph, 11, "宋体", true, false, black,"元，大写：");
    createNewRun(paragraph, 11, "宋体", true, true, black,"贰佰贰拾玖万贰仟伍佰元整。");

    // 新建一行（三）
    XWPFParagraph paragraph1 = xwpfDocument.createParagraph();
    setParagraphSpacing(paragraph1, 2, 0 , 1F);
    paragraph1.setAlignment(ParagraphAlignment.LEFT);
    createNewRun(paragraph1, 11, "宋体", true, false, black,"三、付款方式：");
    createNewRun(paragraph1, 11, "宋体", false, false, black,"买受人在签订本订单后预付定金￥：");
    createNewRun(paragraph1, 11, "宋体", false, true, black,"350000.00");
    createNewRun(paragraph1, 11, "宋体", false, false, black,"元,余款 ￥：");
    createNewRun(paragraph1, 11, "宋体", false, true, black,"1942500.00");
    createNewRun(paragraph1, 11, "宋体", false, false, black,"元，在提车前全部结清。");

    // 新建一行（四）
    XWPFParagraph paragraph2 = xwpfDocument.createParagraph();
    paragraph2.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph2, 2, 0 , 1F);
    createNewRun(paragraph2, 11, "宋体", true, false, black,"四、预计交付日期：");
    createNewRun(paragraph2, 11, "宋体", false, true, black,"20天");
    createNewRun(paragraph2, 11, "宋体", false, false, black,"。以实际交车为准(实际交车日期可能有偏差)。如因天气等不可抗拒原因，交货日期顺延。");

    // 新建一行（五）
    XWPFParagraph paragraph3 = xwpfDocument.createParagraph();
    paragraph3.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph3, 2, 0 , 1F);
    createNewRun(paragraph3, 11, "宋体", true, false, black,"五、交货方式：");
    createNewRun(paragraph3, 11, "宋体", false, true, black,"自提");
    createNewRun(paragraph3, 11, "宋体", false, false, black,"。车辆生产完成后我公司负责通知买受人，如果买受人七日内不付款提车，我公司有权作调剂处理，交车日期另行协商。超过十五天不提车的将收取占库费100元/辆/天，超过一个月不提车视为违约我公司有权对标的物作出任何处理，不再退还定金。");
    createNewRun(paragraph3, 11, "宋体", true, false, "ff0000","超过十五天不提车的将收取占库费100元/辆/天，");
    createNewRun(paragraph3, 11, "宋体", false, false, black,"不再退还定金。");

    // 新建一行（六）
    XWPFParagraph paragraph4 = xwpfDocument.createParagraph();
    paragraph4.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph4, 2, 0 , 1F);
    createNewRun(paragraph4, 11, "宋体", true, false, black,"六、如更新、维修的车辆，我公司生产的大梁等部件可能与您的原车件有所不同，恕不另行通知。");

    // 新建一行（七）
    XWPFParagraph paragraph5 = xwpfDocument.createParagraph();
    paragraph5.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph5, 2, 0 , 1F);
    createNewRun(paragraph5, 11, "宋体", true, false, black,"七、请认真确认后签字，一切以合同为准。");

    // 新建一行（八）
    XWPFParagraph paragraph6 = xwpfDocument.createParagraph();
    paragraph6.setAlignment(ParagraphAlignment.LEFT);
    setParagraphSpacing(paragraph6, 2, 0 , 1F);
    createNewRun(paragraph6, 11, "宋体", true, false, black,"八、违约责任：");
    createNewRun(paragraph6, 11, "宋体", false, false, black,"以《合同法》协商解决。协商不成的，由蒙阴县人民法院管辖。");
    XWPFParagraph paragraph7 = xwpfDocument.createParagraph();
    paragraph7.setAlignment(ParagraphAlignment.CENTER);
    setParagraphSpacing(paragraph7, 12, 0 , 1F);
    createNewRun(paragraph7, 12, "宋体", true, false, black,"--------------------- 以下无正文 ---------------------");
//    createNewParagraph("宋体", 12, true, ParagraphAlignment.CENTER, null, "—————————————————————————————— 以下无合同内容 ——————————————————————————————", null);
  }

  /**
   * 签名项目
   */
  private void createSigner() {
    createNewParagraph("宋体", 5, true, ParagraphAlignment.CENTER, null, "", null);
    XWPFTable table0 = xwpfDocument.createTable(1, 2);
    // 设置表格样式
    table0.setWidth("98.5%");
    System.out.println("宽度："+table0.getWidth());
    table0.setTableAlignment(TableRowAlign.CENTER);
    table0.setCellMargins(80, 200, 80, 50);
    setBorderColor(table0, "b6b6b6");
    XWPFTableRow row0 = table0.getRow(0);
    createSimpleRow(row0, 0, "委托代理人：~~\t\t\t张三~~~~日期：2024年1月24日", 2250, true, 12);
    createSimpleRow(row0, 1, "委托代理人（签字/盖章）：~~~~~~日期：2024年1月24日", 2250, true, 12);
    createNewParagraph("宋体", 2, true, ParagraphAlignment.CENTER, null, "", null);

  }
  /**
   * 设置段落缩进
   * @param left   左缩进值 磅
   * @param right  右缩进值 磅
   */
  public static void setParagraphInd(XWPFParagraph paragraph , float left , float right){
    CTPPr ppr = paragraph.getCTP().getPPr();
    if (ppr == null) {
      ppr = paragraph.getCTP().addNewPPr();
    }
    CTInd ctInd = ppr.isSetInd() ? ppr.getInd() : ppr.addNewInd();
    if(left >= 0){
      ctInd.setLeft(BigInteger.valueOf(Math.round(left * 20)));
    }
    if(right >= 0){
      ctInd.setRight(BigInteger.valueOf(Math.round(right * 20)));
    }
  }


  /**
   * 创建一个run
   * @param paragraph
   * @param fontSize
   * @param fontFamily
   * @param bold
   * @param underline
   * @param text
   */
  private void createNewRun(XWPFParagraph paragraph, int fontSize, String fontFamily, boolean bold, boolean underline, String color, String text) {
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
  private void createNewParagraph(String fontFamily, Integer fontSize, Boolean bold, ParagraphAlignment alignment, UnderlinePatterns underline, String text, Integer indent) {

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
  private void mergeCellsVertically(XWPFTable table, int col, int fromRow, int toRow) {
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
  private void mergeCellsHorizontal(XWPFTable table, int row, int fromCell, int toCell) {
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
  private void createRow(Boolean firstCreate, XWPFTable table, List<String> values) {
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
  private void createRowBz(Boolean firstCreate, XWPFTable table, List<String> values) {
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
  private void createConRow(XWPFTableRow row0, int col, String value, int width, boolean bold) {
    createSimpleRow(row0, col, value, width, bold, 10);
  }

  /**
   * 创建普通行
   * @param row0 行
   * @param col  列
   * @param value 值
   * @param width 宽度
   * @param bold  加粗
   * @param fontSize 字号
   */
  private void createSimpleRow(XWPFTableRow row0, int col, String value, int width, boolean bold, int fontSize) {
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
   * @param before        段前  磅
   * @param after         段后  磅
   * @param multiple      几倍行距
   */
  public static void setParagraphSpacing(XWPFParagraph paragraph , float before , float after , float multiple) {
    CTPPr ppr = paragraph.getCTP().getPPr();
    if (ppr == null) {
      ppr = paragraph.getCTP().addNewPPr();
    }
    CTSpacing spacing = ppr.isSetSpacing()? ppr.getSpacing() : ppr.addNewSpacing();
    spacing.setBefore(Math.round(before * 20));
    spacing.setAfter(Math.round(after * 20));
    spacing.setLine(Math.round(240 * multiple));
    spacing.setLineRule(STLineSpacingRule.AUTO);
  }

  /**
   * 设置边框颜色
   * @param table
   * @param color
   */
  private void setBorderColor(XWPFTable table, String color) {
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
