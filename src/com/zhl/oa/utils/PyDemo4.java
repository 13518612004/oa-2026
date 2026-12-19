package com.zhl.oa.utils;

import org.python.util.PythonInterpreter;

import java.io.UnsupportedEncodingException;
import java.util.Properties;

public class PyDemo4 {
  public static void main(String[] args) {

    Properties props = new Properties();
    props.put("python.console.encoding", "UTF-8"); // Used to prevent: console: Failed to install '': java.nio.charset.UnsupportedCharsetException: cp0.
    props.put("python.security.respectJavaAccessibility", "false"); //don't respect java accessibility, so that we can access protected members on subclasses
    props.put("python.import.site","false");
    Properties preprops = System.getProperties();
    PythonInterpreter.initialize(preprops, props, new String[0]);
    PythonInterpreter interp = new PythonInterpreter();
    interp.exec("import sys");
//    interp.exec("from LAC import LAC");
//    interp.exec("import jionlp as jio");
    interp.exec("sys.path.append('D:\\Programs\\Python\\Python37\\lib')");//jython自己的
    interp.exec("sys.path.append('D:\\Programs\\Python\\Python37\\lib\\site-packages')");//jython自己的
    interp.exec("print(sys.path)");//jython自己的
//    interp.exec("D:\\py_proj\\test1\\myUtils\\test_lac.py");//我们自己写的
//    interp.exec("from LAC import LAC ");



    PythonInterpreter interpreter = new PythonInterpreter();
    interpreter.execfile("D:\\py_proj\\test1\\myUtils\\test_lac.py");
    /*

   // 第一个参数为期望获得的函数（变量）的名字，第二个参数为期望返回的对象类型
//   PyFunction pyFunction = interpreter.get("lac_date", PyFunction.class);
//   PyFunction pyFunction = interpreter.get("test_a", PyFunction.class);
   PyFunction pyFunction = interpreter.get("read_f", PyFunction.class);
   int a = 5, b = 10;
   //调用函数，如果函数需要参数，在Java中必须先将参数转化为对应的“Python类型”
//   PyObject pyobj = pyFunction.__call__(new PyString("江苏省常州市新北区三井街道大名城73栋甲单元102室  宋健13812533579"));
//   PyObject pyobj = pyFunction.__call__(new PyInteger(a), new PyInteger(b));
   PyObject pyobj = pyFunction.__call__();
   System.out.println("the anwser is: " + toUTF8(pyobj.toString().getBytes()));

   */
  }

  public static String toUTF8(byte[] bty) {

    if (bty.length > 0) {
      try {
//        return new String(bty, "UTF-8");
//        return new String(bty, "GB2312");
        return new String(bty, "GBK");
//        return new String(bty, "GB2312");
      } catch (UnsupportedEncodingException e) {
        e.printStackTrace();
      }
    }

    return new String(bty);
  }
}
