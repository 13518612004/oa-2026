package com.zhl.oa.tools;


import java.util.*;


public class TempSql {

  public static void sort() {
    String[] arr = {"apple", "banana", "orange", "grape"};

    Arrays.stream(arr)
            .sorted(Comparator.naturalOrder())
            .forEach(System.out::println);


//    ArrayList<String> list = new ArrayList<>();
//    list.add("张删");
//    list.add("李四");
//    list.add("王五");
//    list.add("赵六");
//    Arrays.stream(list).sorted(Comparator.naturalOrder()).forEach(System.out::println);
  }

  static void sortMap() {
    ArrayList<Map<String, String>> list = new ArrayList<Map<String, String>>();
//    list.add(getData("张三"));
//    list.add(getData("李四"));
//    list.add(getData("王五"));
//    list.add(getData("赵六"));

    list.add(getData("8","张三"));
    list.add(getData("5","李四"));
    list.add(getData("3","王五"));
    list.add(getData("7","赵六"));
    System.out.println("排序前" + list);

    Collections.sort(list, new Comparator<Map<String, String>>() {
      @Override
      public int compare(Map<String, String> o1, Map<String, String> o2) {
        String str1 = o1.get("name");
        String str2 = o2.get("name");
        // 1前升序， 2前降序
        return str1.compareTo(str2);
      }
    });

    System.out.println("排序后："+list);
  }

  static void sortChat() {

    ArrayList<Map<String, String>> list = new ArrayList<Map<String, String>>();
    list.add(getData("8","张三"));
    list.add(getData("5","李四"));
    list.add(getData("3","王五"));
    list.add(getData("7","赵六"));
    System.out.println("排序前" + list);

    // 按照map中的a字段降序排列
    Comparator<Map<String, String>> comparator = Comparator.comparing(map -> map.get("name"));
    list.sort(comparator.reversed());
    list.forEach(System.out::println);
  }

  static void sortBean() {
    List<Student> list = new ArrayList<>();
    list.add(new Student("Alice", 25));
    list.add(new Student("Bob", 30));
    list.add(new Student("Charlie", 15));
    System.out.println("原始数据："+list);

    // 按照年龄升序排列
    Collections.sort(list);
    System.out.println("按照年龄升序排列："+list);

    // 按照姓名排序
    list.sort(Student.getComparator());
    System.out.println("按照姓名排序：");
    list.forEach(System.out::println);
  }

  static private HashMap<String, String> getData(String a, String b) {
    HashMap<String, String> map = new HashMap<>();
    map.put("sid", a);
    map.put("name", b);
    return  map;
//    Comparator<ArrayList<Gate>> comparator = Comparator.comparing(gate -> gate.get())
  }


  public static void main(String[] args) {
    sortBean();
//    sortChat();
//    sortMap();
//    sort();

    /*String conNo = "8485," +
            "8568," +
            "9175," +
            "9204," +
            "9351," +
            "9356," +
            "9410," +
            "9455," +
            "9707," +
            "9780," +
            "9781," +
            "10045," +
            "10104," +
            "10205";
    int d = 104040085;

    String[] conNos = conNo.split(",");
    for (String con: conNos
         ) {
      System.out.println("update product set order1 = '"+d+"' where  ord = " + con +"\n go"  );
      d++;
    }*/
  }
}
