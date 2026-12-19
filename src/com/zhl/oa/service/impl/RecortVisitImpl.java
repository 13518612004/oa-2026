package com.zhl.oa.service.impl;

import com.zhl.oa.mapper.SdVisitMapper;
import com.zhl.oa.model.SdVisit;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;

public class RecortVisitImpl {

  private SdVisitMapper sdVisitMapper;

  public SdVisitMapper getSdVisitMapper() {
    return sdVisitMapper;
  }

  public void setSdVisitMapper(SdVisitMapper sdVisitMapper) {
    this.sdVisitMapper = sdVisitMapper;
  }

  public void recordVist(SdVisit visit) {
    System.out.println("你好啊:" + visit.toString());
    try {
      String path = "e:\\test\\test\\test3.txt";
      File file = new File(path);
      if (!file.exists()) {
        file.getParentFile().mkdirs();
      }
      file.createNewFile();
// write
      FileWriter fw = new FileWriter(file, true);
      BufferedWriter bw = new BufferedWriter(fw);
      bw.write(visit.toString());
      bw.flush();
      bw.close();
      fw.close();
    } catch (IOException e) {
      e.printStackTrace();
    }
    System.out.println("你好啊2:" + visit.toString());
  }
}
