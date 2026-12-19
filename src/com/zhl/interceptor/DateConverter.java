package com.zhl.interceptor;

import com.zhl.oa.utils.LogUtil;
import org.springframework.core.convert.converter.Converter;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * DateConverter
 *
 * @author zhanglong
 * @date 2020/3/25 10:50
 */
public class DateConverter implements Converter<String, Date> {

  @Override
  public Date convert(String source) {

    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    sdf.setLenient(false); // 是否宽松解析，默认true
    try {
      Date date = sdf.parse(source);
      LogUtil.debug("日期转型："+source +"-->" + date);
      return date;
    } catch (ParseException e) {
      e.printStackTrace();
    }
    return null;
  }
}
