package com.zhl.oa.tools;

public class RadomCode {

  public static void main(String[] args) {
    String[] zf = new String[] {"A","B","C","D","E","F","G","H","J","K","L","M","N","P","Q","R","S","T","U","V","W","X","Y","Z","a","b","c","d","e","f","g","h","i","g","k","m","n","p","q","r","s","t","u","v","w","x","y","z"};
    String[] sz = new String[] {"0","1","2","3","4","5","6","7","8","9"};
    String[] fh = new String[] {"!", "#", "@", ",", ".", "^", "-", "+","[","]"};
    System.out.println(zf.length);
    System.out.println(sz.length);
    int i = 0;
    while (i < 20) {
//      System.out.println((int)(Math.random()*10)+(int)(Math.random()*10));
      String a = zf[getZfIndex()]+sz[getRandom()]+zf[getZfIndex()]+sz[getRandom()]+zf[getZfIndex()]+sz[getRandom()];
      String b = zf[getZfIndex()]+sz[getRandom()]+fh[getRandom()]+zf[getZfIndex()]+sz[getRandom()]+fh[getRandom()]+zf[getZfIndex()]+sz[getRandom()];
      System.out.println(a+ "\t" + b);
      i++;
    }



  }

  private static int getZfIndex() {
    int zfIndex = 0;
    while ((zfIndex == 0) || (zfIndex > 47)) {
      zfIndex = (int)(Math.random()*10) * (int)(Math.random()*10);
    }
    return zfIndex;
  }

  private static int getRandom() {
    return (int)(Math.random()*10);
  }
}
