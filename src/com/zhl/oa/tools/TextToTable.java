package com.zhl.oa.tools;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.awt.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class TextToTable extends JFrame {
  private JTable table;

  public TextToTable() {
    setTitle("将文本转换为表格");
    setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);

    // 创建数据模型和表格，并添加到面板中
    DefaultTableModel model = new DefaultTableModel();
    model.addColumn("姓名");
    model.addColumn("手机号");
    model.addColumn("地址");
    table = new JTable(model);
    JPanel panel = new JPanel(new BorderLayout());
    panel.add(new JScrollPane(table), BorderLayout.CENTER);

    // 获取文本内容，按行分割并依次添加到表格中
    String text = "张三,13812345678,北京市海淀区\n李四,13987654321,上海市浦东新区\n王五,13655556666,广州市天河区";
    String[] lines = text.split("\n");
    for (String line : lines) {
      String[] fields = line.split(",");
      if (fields.length == 3) // 必须严格按照“姓名，手机号，地址”的顺序来写入文本，不然会产生异常
        model.addRow(fields);
    }

    // 添加面板到窗口并显示
    add(panel);
    pack(); // 根据组件内容调整窗口大小
    setLocationRelativeTo(null); // 屏幕居中显示窗口
    setVisible(true);
  }

//  public static void main(String[] args) {
//    new TextToTable();
//  }


  public static void main(String[] args) {
    String text = " 张晓13812345678北京市海淀区汶河二路18号304";

    // 正则表达式匹配姓名、手机号和地址
//    String regex = "([\\u4e00-\\u9fa5]+)(\\d{11})([\\u4e00-\\u9fa5]+)";
    String regex = "([\\u4e00-\\u9fa5]+)(\\d{11})([\\u4e00-\\u9fa5]+\\d+[号,]?)";
    Pattern pattern = Pattern.compile(regex);
    Matcher matcher = pattern.matcher(text);

    // 提取并输出每条记录的字段值
    while (matcher.find()) {
      String name = matcher.group(1);
      String phone = matcher.group(2);
      String address = matcher.group(3);
      System.out.println("姓名：" + name);
      System.out.println("手机号：" + phone);
      System.out.println("地址：" + address);
    }
  }

}
