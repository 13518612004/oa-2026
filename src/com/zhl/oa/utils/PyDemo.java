package com.zhl.oa.utils;

import org.python.util.PythonInterpreter;

import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public class PyDemo {
  public static void main(String[] args) {


    PythonInterpreter interpreter = new PythonInterpreter();
//    interpreter.exec("from LAC import LAC");
//    interpreter.exec("import jionlp as jio");
//    interpreter.exec("import xlwt");
//    interpreter.exec("import time");
//    interpreter.exec("import tkinter");

    Properties props = new Properties();

    props.put("python.home", "D:\\Programs\\Python\\Python37\\Lib");
    Properties preprops = System.getProperties();
//    再执行PythonInterpreter方法之前加上上面的方法，
//    PythonInterpreter.initialize(preprops, props, s);

//    其中preprops 是Properties preprops = System.getProperties();

//    s为传递参数的字符数组 例如：
//    String[] s = {host,port,username,password};
    String[] s = {"python.home","port"};

    PythonInterpreter.initialize(preprops, props, new String[0]);



    try {
//      interpreter.exec("import requests");
//      InputStream is = new FileInputStream("F:天气预报.py");
//      InputStream is = new FileInputStream("F:转换.py");
      InputStream is = new FileInputStream("F:address.py");
      interpreter.execfile(is);
      System.out.println("执行完毕");
      is.close();
    } catch (IOException e) {
      e.printStackTrace();
    }
  }
}
