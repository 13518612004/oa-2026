package com.zhl.demo;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;

public class CurrentDateExample {
  public static void main(String[] args) {
    // 1. 获取当前日期（不包含时间）
    LocalDate currentDate = LocalDate.now();
    System.out.println("当前日期: " + currentDate);
    LocalDate now = LocalDate.now();
    System.out.println(now.plusDays(15));


//    Calendar instance = Calendar.getInstance();
//    instance.set

    LocalDateTime currentDateTime1 = LocalDateTime.now();
    LocalDateTime dateTimeAfter15Days = currentDateTime1.plusDays(15);
    System.out.println("合同日期"+currentDateTime1);
    System.out.println("出车日期"+dateTimeAfter15Days);


    // 2. 获取当前日期和时间
    LocalDateTime currentDateTime = LocalDateTime.now();
    System.out.println("当前日期和时间: " + currentDateTime);

    // 3. 获取带时区的当前日期时间
    ZonedDateTime zonedDateTime = ZonedDateTime.now(ZoneId.of("Asia/Shanghai"));
    System.out.println("上海时区当前日期时间: " + zonedDateTime);

    // 4. 格式化日期为指定格式
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy年MM月dd日");
    String formattedDate = currentDate.format(formatter);
    System.out.println("格式化后的日期: " + formattedDate);

    // 5. 格式化日期时间为指定格式
    DateTimeFormatter dtFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
    String formattedDateTime = currentDateTime.format(dtFormatter);
    System.out.println("格式化后的日期时间: " + formattedDateTime);
  }
}