package com.zhl.oa.tools;

import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.io.File;
import java.io.IOException;
import java.net.URL;

public class LoginFrame extends JFrame implements ActionListener {
  private JTextField userText;
  private JPasswordField passwordField;
  private JLabel sliderImageLabel, tipLabel;
  private JPanel contentPanel;
  private JButton loginButton, resetButton;

  public LoginFrame() {
    setTitle("滑动验证码登录");
    setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
    setLocationRelativeTo(null); // 让窗口居中显示

    // 创建用户名文本框和密码输入框
    userText = new JTextField(20);
    passwordField = new JPasswordField(20);

    // 创建滑块验证码图片和提示信息标签
    sliderImageLabel = new JLabel();
    tipLabel = new JLabel("请拖动滑块完成验证");
    tipLabel.setHorizontalAlignment(SwingConstants.CENTER);

    // 创建登录和重置按钮
    loginButton = new JButton("登录");
    resetButton = new JButton("重置");
    loginButton.addActionListener(this); // 绑定监听器
    resetButton.addActionListener(this);

    // 创建面板并添加组件
    contentPanel = new JPanel(new BorderLayout(10, 10));
    JPanel inputPanel = new JPanel(new GridLayout(2, 2, 5, 5));
    inputPanel.add(new JLabel("用户名："));
    inputPanel.add(userText);
    inputPanel.add(new JLabel("密码："));
    inputPanel.add(passwordField);
    contentPanel.add(inputPanel, BorderLayout.NORTH);
    contentPanel.add(sliderImageLabel, BorderLayout.CENTER);
    JPanel buttonPanel = new JPanel(new FlowLayout(FlowLayout.CENTER, 10, 10));
    buttonPanel.add(loginButton);
    buttonPanel.add(resetButton);
    contentPanel.add(buttonPanel, BorderLayout.SOUTH);

    // 设置窗口大小和可见性
    setSize(400, 300);
    setVisible(true);

    // 生成并显示滑块验证码图片
    try {
      URL imgUrl = new URL("https://captcha.com/slider-captcha/demo/img/image.jpg"); // 滑块验证码图片地址（示例）
//      URL imgUrl = new URL("https://captcha.com/slider-captcha/demo/img/image.jpg"); // 滑块验证码图片地址（示例）
      File file = new File("C:\\Users\\xxh\\Desktop\\SliderCaptcha_jb51\\SliderCaptcha\\src\\images\\Pic1.jpg");
//      ImageIcon icon = new ImageIcon(new )
//      ImageIcon sliderImageIcon = new ImageIcon(ImageIO.read(imgUrl));
      ImageIcon sliderImageIcon = new ImageIcon("C:\\Users\\xxh\\Desktop\\SliderCaptcha_jb51\\SliderCaptcha\\src\\images\\Pic1.jpg");
      sliderImageLabel.setIcon(sliderImageIcon);
    } catch (IOException e) {
      e.printStackTrace();
    }
  }

  public void actionPerformed(ActionEvent e) {
    if (e.getSource() == loginButton) {
      // 此处为验证用户名、密码及滑块位置是否正确的代码，省略部分

      // 验证通过后关闭窗口
      dispose();
    } else if (e.getSource() == resetButton) {
      // 重置用户名、密码及滑块验证码
      userText.setText("");
      passwordField.setText("");
      try {
//        URL imgUrl = new URL("https://captcha.com/slider-captcha/demo/img/image.jpg");
        URL imgUrl = new URL("C:\\Users\\xxh\\Desktop\\SliderCaptcha_jb51\\SliderCaptcha\\src\\images\\Pic1.jpg");
//        ImageIcon sliderImageIcon = new ImageIcon(ImageIO.read(imgUrl));
        ImageIcon sliderImageIcon = new ImageIcon("C:\\Users\\xxh\\Desktop\\SliderCaptcha_jb51\\SliderCaptcha\\src\\images\\Pic1.jpg");
        sliderImageLabel.setIcon(sliderImageIcon);
      } catch (IOException ex) {
        ex.printStackTrace();
      }
    }
  }

  public static void main(String[] args) {
    new LoginFrame();
  }
}