package com.zhl.oa.tools;

import java.util.Comparator;

public class Student implements Comparable<Student> {

  private String name;
  private Integer age;

  public Student(String name, Integer age) {
    this.name = name;
    this.age = age;
  }

  public String getName() {
    return name;
  }

  public void setName(String name) {
    this.name = name;
  }

  public Integer getAge() {
    return age;
  }

  public void setAge(Integer age) {
    this.age = age;
  }

  @Override
  public int compareTo(Student other) {
    // 按照年龄升序排列(this前生 后将)
    return Integer.compare(this.age, other.age);
  }

  /**
   * 根据名称升序
   * @return
   */
  public static Comparator<Student> getComparator() {
    return Comparator.comparing(Student::getName);
//    return Comparator.comparing(Student::getName).reversed(); 降序
  }

  @Override
  public String toString() {
    return "Student{" +
            "name='" + name + '\'' +
            ", age=" + age +
            '}';
  }
}
