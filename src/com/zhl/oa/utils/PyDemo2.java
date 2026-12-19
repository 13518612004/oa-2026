package com.zhl.oa.utils;

import org.python.util.PythonInterpreter;

import java.util.Properties;

public class PyDemo2 {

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
    interp.exec("sys.path.append('D:\\Programs\\Python\\Python37\\Lib')");//jython自己的
    interp.exec("sys.path.append('D:\\Programs\\Python\\Python37\\Lib\\site-packages')");//jython自己的
//    interp.exec("sys.path.append('F:address.py')");//我们自己写的
    interp.exec("from LAC import LAC ");

    PythonInterpreter interpreter = new PythonInterpreter();
    interpreter.execfile("F:address.py");
//    PyFunction func = (PyFunction)interpreter.get("login",PyFunction.class);
//    String url = "https://www.tianyancha.com/login";
//    String  username = "15160773967";
//    String   password = "yy171827";
//    PyObject pyobj = func.__call__(new PyString(url), new PyString(username),new PyString(password));
//    lac_data
  }

}
