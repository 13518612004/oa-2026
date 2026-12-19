package com.zhl.oa.tools;

import com.alibaba.fastjson.JSON;
import com.zhl.oa.utils.ExcelReader;

import java.io.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;

public class GeMonthlyRept {

  public static void monthlyRept(String file, String fileMT) {

//    String file = "F:\\spring\\data\\数据变更\\系统数据变更-2301.xlsx";
//    String fileMT = "F:\\spring\\data\\数据变更\\系统数据变更汇总2023.xlsx";
    HashMap<String, ArrayList> monthTotal = getMonthTotal(fileMT);
    try {
      ArrayList<ArrayList<String>> arrayLists = ExcelReader.xlsx_reader(file);
      System.out.println(JSON.toJSONString(arrayLists));


      // 部门list
      ArrayList<HashMap> deptList = new ArrayList<>();
      // 总数量
      int mTotal = 0;
      // 问题类型list
      ArrayList<HashMap> typeList = new ArrayList<>();
      // 人员名称
      ArrayList<String> personX = new ArrayList<>();
      // 人员数量
      ArrayList<Integer> personD = new ArrayList<>();
      // 比例
      ArrayList<Double> bl = new ArrayList<>();
      // 月份名称
      ArrayList<String> totalX = new ArrayList<>();
      // 月度数量
      ArrayList<Integer> totalD = new ArrayList<>();
      // 同期
      int tq = 0;
      // 上期
      int sq = 0;

      for (int i = 0; i < arrayLists.size(); i++) {
        // 获取没列数据
        ArrayList list = arrayLists.get(i);
        if (i == 0) {
          ArrayList newList = new ArrayList();
          for (int j = 0; j < list.size(); j++) {
            list.set(j, String.valueOf(list.get(j)) + j);
          }
          System.out.println(JSON.toJSONString(list));
        } else {

          // 同期
          if (i == 1) {
            tq = Integer.valueOf(list.get(23).toString());
          }
          if (i == 2) {
            sq = Integer.valueOf(list.get(23).toString());
          }
          // 上期
          // 问题数量
          Integer num = Integer.valueOf(list.get(10).toString());
          mTotal += num;

          // 增加部门数据
          addTypeData(deptList, list, 3, 10);
          // 增加类型数据
          addTypeData(typeList, list, 9, 10);

          // 循环新增人员和问题数量
          boolean personFlag = true;
          for (int j = 0; j < personX.size(); j++) {
            if (personX.get(j).equals(list.get(2).toString())) {
              // 新增数量
              personD.set(j, personD.get(j) + num);
              personFlag = false;
            }
          }
          // 若查数据，则新增名称和数量
          if (personFlag) {
            personX.add(list.get(2).toString());
            personD.add(num);
          }
        }
      }

      String tqbl = (new BigDecimal(1.0 * (mTotal - tq) / tq * 100)).setScale(1, BigDecimal.ROUND_HALF_UP).toString();
      String sqbl = (new BigDecimal(1.0 * (mTotal - sq) * 100 / sq)).setScale(1, BigDecimal.ROUND_HALF_UP).toString();

      bl.add(Double.parseDouble(tqbl));
      bl.add(Double.parseDouble(sqbl));

      HashMap<String, ArrayList> personMap = sortPersonAsc(personX, personD);

      HashMap data = new HashMap();

      sortListAsc(deptList);
      sortListAsc(typeList);

      data.put("dept", deptList);
      data.put("dtype", typeList);
      data.put("personX", personMap.get("personX"));
      data.put("personD", personMap.get("personD"));
      data.put("m_total", mTotal);
      data.put("bl", bl);
      data.put("totalx", monthTotal.get("totalx"));
      data.put("totald", monthTotal.get("totald"));
      String dataStr = JSON.toJSONString(data);
      System.out.println(dataStr);
      ByteArrayInputStream stream = new ByteArrayInputStream(dataStr.getBytes());
      saveJson(stream, "data.json");
//      FileInputStream fis  = dataStr

//      sortListAsc(deptList);
//      sortListAsc(typeList);
//      System.out.println("部门排序："+ JSON.toJSONString(deptList));
//      System.out.println("分类排序："+ JSON.toJSONString(typeList));

    } catch (IOException e) {
      e.printStackTrace();
    }
  }

  /**
   * 增加部门、类型数据
   *
   * @param dataList  部门、类型
   * @param list      数据源
   * @param nameIndex 名称索引
   * @param valIndex  数值索引
   */
  private static void addTypeData(ArrayList<HashMap> dataList, ArrayList list, int nameIndex, int valIndex) {
    boolean flag = true;
    for (HashMap map : dataList) {
      if (map.get("name").equals(list.get(nameIndex))) {
        Integer value = Integer.valueOf(map.get("value").toString());
        map.put("value", value + Integer.valueOf(list.get(valIndex).toString()));
        flag = false;
      }
    }
    // 如果不存在，则新增部门
    if (flag) {
      HashMap newMap = new HashMap();
      newMap.put("name", list.get(nameIndex));
      newMap.put("value", Integer.valueOf(list.get(valIndex).toString()));
      dataList.add(newMap);
    }
  }

  /**
   * 取数量最大的前五名
   *
   * @param personX 名称
   * @param personD 数量
   * @return
   */
  private static HashMap<String, ArrayList> sortPersonAsc(ArrayList<String> personX, ArrayList<Integer> personD) {

    for (int i = 0; i < personD.size() - 1; i++) {
      for (int j = 0; j < personD.size() - 1 - i; j++) {
        if (personD.get(j) > personD.get(j + 1)) {
          Integer data = personD.get(j);
          personD.set(j, personD.get(j + 1));
          personD.set(j + 1, data);
          String name = personX.get(j);
          personX.set(j, personX.get(j + 1));
          personX.set(j + 1, name);
        }
      }
    }

    int index = 0;
    if (personD.size() - 5 > 0) {
      index = personD.size() - 5;
    }

    ArrayList<String> newPersonX = new ArrayList<>();
    ArrayList<Integer> newPersonD = new ArrayList<>();

    for (int x = index; x < personD.size(); x++) {
      newPersonX.add(personX.get(x));
      newPersonD.add(personD.get(x));
    }

//    System.out.println(JSON.toJSONString(newPersonX));
//    System.out.println(JSON.toJSONString(newPersonD));
    HashMap map = new HashMap();
    map.put("personX", newPersonX);
    map.put("personD", newPersonD);
    return map;
  }

  /**
   * 升序排列数据
   *
   * @param dataList
   */
  private static void sortListAsc(ArrayList<HashMap> dataList) {

    for (int i = 0; i < dataList.size() - 1; i++) {
      for (int j = 0; j < dataList.size() - 1 - i; j++) {
        HashMap data1 = dataList.get(j);
        Integer val1 = Integer.valueOf(data1.get("value").toString());
        HashMap data2 = dataList.get(j + 1);
        Integer val2 = Integer.valueOf(data2.get("value").toString());
        // 若val1大于val2，则交换位置
        if (val1 > val2) {
          HashMap data3 = new HashMap();
          data3 = data2;
          dataList.set(j + 1, dataList.get(j));
          dataList.set(j, data3);
        }
      }
    }
//    return dataList;
  }

  /**
   * 获取月份和数量
   *
   * @param file
   * @return
   */
  private static HashMap<String, ArrayList> getMonthTotal(String file) {
    HashMap<String, ArrayList> map = new HashMap<>();
    try {
      ArrayList<ArrayList<String>> list = ExcelReader.xlsx_reader(file, 0, 1);
      ArrayList<String> totalx = new ArrayList<>();
      ArrayList<Integer> totald = new ArrayList<>();

      for (int i = 0; i < list.size(); i++) {
        ArrayList mt = list.get(i);
        totalx.add(mt.get(0).toString());
        totald.add(Integer.valueOf(mt.get(1).toString()));
      }
      map.put("totalx", totalx);
      map.put("totald", totald);
//      System.out.println(JSON.toJSONString(map));
    } catch (IOException e) {
      e.printStackTrace();
    }
    return map;
  }

  // 保存文件
  private static void saveJson(InputStream inputStream, String fileName) {

    OutputStream os = null;
    try {
      String path = "F:\\spring\\data\\数据处理\\charts\\2023看板";

      // 2、保存到临时文件
      // 1K的数据缓冲
      byte[] bs = new byte[1024];
      // 读取到的数据长度

      int len;
      // 输出的文件流保存到本地文件
      File tempFile = new File(path);

      if (!tempFile.exists()) {
        tempFile.mkdirs();
      }

      os = new FileOutputStream(tempFile.getPath() + File.separator + fileName);

      // 开始读取
      while ((len = inputStream.read(bs)) != -1) {
        os.write(bs, 0, len);
      }

    } catch (IOException e) {
      e.printStackTrace();
    } catch (Exception e) {
      e.printStackTrace();
    } finally {
      // 完毕，关闭所有链接
      try {
        os.close();
        inputStream.close();
      } catch (IOException e) {
        e.printStackTrace();
      }
    }
  }

  public static void main(String[] args) {
    String file = "F:\\spring\\data\\数据变更\\系统数据变更-2301.xlsx";
    String fileMT = "F:\\spring\\data\\数据变更\\系统数据变更汇总2023.xlsx";
    monthlyRept(file, fileMT);
  }
}
