package com.zhl.oa.tools;

import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;

public class ReadPython {

  public static void main(String[] args) {
  /*  //首先调用python的解释器
    PythonInterpreter interpreter = new PythonInterpreter();
    //选择执行的的Python语句
    interpreter.exec("a='hello world'; ");
    interpreter.exec("print a;");*/

//    PythonInterpreter interpreter2 = new PythonInterpreter();
//    //我在这里使用相对路径，注意区分
//    interpreter2.execfile("D:\\py_proj\\test1\\spider\\hello.py");

//    D:\py_proj\test1\spider

//    PythonInterpreter interpreter = new PythonInterpreter();
//    interpreter.execfile("D:\\py_proj\\test1\\spider\\ipdw.py");
//    // 第一个参数为期望获得的函数（变量）的名字，第二个参数为期望返回的对象类型
//    PyFunction function = interpreter.get("get_ip", PyFunction.class);
//    String ipStr = "219.146.1.66";
//    // 调用函数，如果函数需要参数，在java中必须先将参数转化为对应的python类型
//    PyObject pyObject = function.__call__(new PyString(ipStr));
//    System.out.println("运行结果："+pyObject.toString());


//    String ip = "219.146.1.66";
//    String[] args1 = new String[] {"python", "D:\\py_proj\\test1\\spider\\ipdw.py", "219.146.1.66"};
//    try {
//      Process process = Runtime.getRuntime().exec(args1); // 执行py文件
////      Process process = Runtime.getRuntime().exec("python D:\\py_proj\\test1\\spider\\hello.py"); // 执行py文件
//
//      BufferedReader in = new BufferedReader(new InputStreamReader(process.getInputStream()));
//      System.out.println("in:"+in.readLine());
//      String line = null;
//      while ((line = in.readLine()) != null) {
//        System.out.println(line);
//      }
//      in.close();
//      process.waitFor();
//    } catch (IOException | InterruptedException e) {
//      e.printStackTrace();
//    }
//        String[] args1 = new String[] {"D:\\Programs\\Python\\Python310\\python.exe", "D:\\py_proj\\test1\\spider\\ipdw.py", "219.146.1.66"};
//        String[] args1 = new String[] {"python", "D:\\py_proj\\test1\\spider\\ipdw.py", "219.146.1.66"};
        String[] args1 = new String[] {"python", "D:\\aa\\ipdw.py", "219.146.1.66"};
        Process pcs;

    try {
      pcs = Runtime.getRuntime().exec(args1);
      pcs.waitFor();

      // 定义py脚本的返回值
      String result = null;
      // 获取cmd的返回值
      BufferedInputStream in = new BufferedInputStream(pcs.getInputStream());
      // 字符流转字节流
      BufferedReader br = new BufferedReader(new InputStreamReader(in));
      // 这里也可以输出文本日志
      String lineStr = null;
//                System.out.println(br.readLine());
      while ((lineStr = br.readLine()) != null) {
        result = lineStr;
//                    System.out.println(br.readLine());
        System.out.println(result);
      }
//
      // 关闭输入流
      br.close();
      in.close();

    } catch (IOException e) {
      e.printStackTrace();
    } catch (InterruptedException e) {
      e.printStackTrace();
    }

  }
}
