
// ~ Package Declaration
// ==================================================

package com.zhl.oa.service.impl;

import com.alibaba.fastjson.JSON;
import com.zhl.oa.mapper.GateMapper;
import com.zhl.oa.mapper.SdImagesMapper;
import com.zhl.oa.mapper.SdPassMapper;
import com.zhl.oa.mapper.SdVisitMapper;
import com.zhl.oa.mapper.custom.*;
import com.zhl.oa.model.*;
import com.zhl.oa.model.Menu;
import com.zhl.oa.service.CommonService;
import com.zhl.oa.utils.*;
import net.coobird.thumbnailator.Thumbnails;
import org.apache.commons.io.IOUtils;
import org.apache.commons.lang3.StringUtils;
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.IndexedColors;
import org.apache.poi.xssf.usermodel.*;

import java.awt.*;
import java.io.*;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.*;
import java.util.List;

// ~ Comments
// ==================================================

/**
 * 公共serviceImpl.
 *
 * <pre>
 * 历史纪录：
 * 2019年4月13日 张龙
 * 	新建档案
 * </pre>
 *
 * @author <pre>
 * SD
 * 	张龙
 * PG
 * 	张龙
 * UT
 *
 * MA
 *         </pre>
 * @version $Rev$
 * <p>
 * <p/>
 * $Id$
 */
public class CommonServiceImpl implements CommonService {

  // ~ Static Fields
  // ==================================================
  private SortonehyMapperCustom sortonehyMapperCustom;
  private SdSpDetailMapperCustom sdSpDetailMapperCustom;
  private SdImagesMapper sdImagesMapper;
  private SdImagesMapperCustom sdImagesMapperCustom;
  private SdContractMapperCustom sdContractMapperCustom;
  private TelMapperCustom telMapperCustom;
  private GateMapperCustom gateMapperCustom;
  private GateMapper gateMapper;
  private MenuMapperCustom menuMapperCustom;
  private SdVisitMapper sdVisitMapper;
  private SdPassMapper sdPassMapper;
  private SdPassMapperCustom sdPassMapperCustom;
  private SdSpListMapperCustom sdSpListMapperCustom;
  private SdAppProcessMapperCustom sdAppProcessMapperCustom;
  private SdPostSaleMapperCustom sdPostSaleMapperCustom;

  // ~ Fields
  // ==================================================

  // ~ Constructors
  // ==================================================

  // ~ Methods
  // ==================================================


  public SdPostSaleMapperCustom getSdPostSaleMapperCustom() {
    return sdPostSaleMapperCustom;
  }

  public void setSdPostSaleMapperCustom(SdPostSaleMapperCustom sdPostSaleMapperCustom) {
    this.sdPostSaleMapperCustom = sdPostSaleMapperCustom;
  }

  public GateMapper getGateMapper() {
    return gateMapper;
  }

  public void setGateMapper(GateMapper gateMapper) {
    this.gateMapper = gateMapper;
  }

  public SdAppProcessMapperCustom getSdAppProcessMapperCustom() {
    return sdAppProcessMapperCustom;
  }

  public void setSdAppProcessMapperCustom(SdAppProcessMapperCustom sdAppProcessMapperCustom) {
    this.sdAppProcessMapperCustom = sdAppProcessMapperCustom;
  }

  public SdSpListMapperCustom getSdSpListMapperCustom() {
    return sdSpListMapperCustom;
  }

  public void setSdSpListMapperCustom(SdSpListMapperCustom sdSpListMapperCustom) {
    this.sdSpListMapperCustom = sdSpListMapperCustom;
  }

  public SdPassMapperCustom getSdPassMapperCustom() {
    return sdPassMapperCustom;
  }

  public void setSdPassMapperCustom(SdPassMapperCustom sdPassMapperCustom) {
    this.sdPassMapperCustom = sdPassMapperCustom;
  }

  public SdPassMapper getSdPassMapper() {
    return sdPassMapper;
  }

  public void setSdPassMapper(SdPassMapper sdPassMapper) {
    this.sdPassMapper = sdPassMapper;
  }

  public SdVisitMapper getSdVisitMapper() {
    return sdVisitMapper;
  }

  public void setSdVisitMapper(SdVisitMapper sdVisitMapper) {
    this.sdVisitMapper = sdVisitMapper;
  }

  public MenuMapperCustom getMenuMapperCustom() {
    return menuMapperCustom;
  }

  public void setMenuMapperCustom(MenuMapperCustom menuMapperCustom) {
    this.menuMapperCustom = menuMapperCustom;
  }

  public GateMapperCustom getGateMapperCustom() {
    return gateMapperCustom;
  }

  public void setGateMapperCustom(GateMapperCustom gateMapperCustom) {
    this.gateMapperCustom = gateMapperCustom;
  }

  public TelMapperCustom getTelMapperCustom() {
    return telMapperCustom;
  }

  public void setTelMapperCustom(TelMapperCustom telMapperCustom) {
    this.telMapperCustom = telMapperCustom;
  }

  public SdContractMapperCustom getSdContractMapperCustom() {
    return sdContractMapperCustom;
  }

  public void setSdContractMapperCustom(SdContractMapperCustom sdContractMapperCustom) {
    this.sdContractMapperCustom = sdContractMapperCustom;
  }

  public SdImagesMapperCustom getSdImagesMapperCustom() {
    return sdImagesMapperCustom;
  }

  public void setSdImagesMapperCustom(SdImagesMapperCustom sdImagesMapperCustom) {
    this.sdImagesMapperCustom = sdImagesMapperCustom;
  }

  public SdImagesMapper getSdImagesMapper() {
    return sdImagesMapper;
  }

  public void setSdImagesMapper(SdImagesMapper sdImagesMapper) {
    this.sdImagesMapper = sdImagesMapper;
  }

  /**
   * @return 传回 sdSpDetailMapperCustom。
   */
  public SdSpDetailMapperCustom getSdSpDetailMapperCustom() {

    return sdSpDetailMapperCustom;
  }

  /**
   * @param sdSpDetailMapperCustom 要设定的 sdSpDetailMapperCustom。
   */
  public void setSdSpDetailMapperCustom(SdSpDetailMapperCustom sdSpDetailMapperCustom) {

    this.sdSpDetailMapperCustom = sdSpDetailMapperCustom;
  }

  /**
   * @return 传回 sortonehyMapperCustom。
   */
  public SortonehyMapperCustom getSortonehyMapperCustom() {

    return sortonehyMapperCustom;
  }

  /**
   * @param sortonehyMapperCustom 要设定的 sortonehyMapperCustom。
   */
  public void setSortonehyMapperCustom(SortonehyMapperCustom sortonehyMapperCustom) {

    this.sortonehyMapperCustom = sortonehyMapperCustom;
  }

  /*
   * 2019年4月13日 zhangl
   *
   * @see com.zhl.oa.service.CommonService#getSortonehy(int)
   */
  public List<Sortonehy> getSortonehy(int gate2) {

    return this.sortonehyMapperCustom.selectByGate2(gate2);
  }

  /*
   * 2019年9月20日 zhangl
   *
   * @see com.zhl.oa.service.CommonService#getSpDetails(java.lang.Integer)
   */
  public List<SdSpDetail> getSpDetails(Integer ord) {

    return this.getSdSpDetailMapperCustom().selectByOrd(ord);
  }

  /**
   * 根据条件查询类别表（例如：大区）
   *
   * @param sortonehy
   * @return
   * @serialData
   */
  @Override
  public List<Sortonehy> getSortonehy(Sortonehy sortonehy) {
    return this.getSortonehyMapperCustom().selectByParam(sortonehy);
  }

  /**
   * 上传图片
   *
   * @param imagesCustom 图片对象
   * @return
   */
  @Override
  public BaseResult uploadImg(SdImagesCustom imagesCustom) {
    imagesCustom.setFileName(this.unfiedFileName(this.getFileName(imagesCustom.getSuffix())));
    // 获取上传目录
    imagesCustom.setPath(PropUtil.getString("img.upload.url"));

    // 写入图片和缩略图
    BaseResult baseResult = this.writeToFile(imagesCustom);


    // 读取返回数据
    Map<String, Object> data = baseResult.getData();

    if (baseResult.getStatus()) {

      LogUtil.debug("文件路径：" + data.get("filePath"));
      imagesCustom.setPath(data.get("filePath").toString());
//      imagesCustom.setStatus(CodeUtil.ONE); // 正常
      imagesCustom.setDel(CodeUtil.ONE); // 正常 变更为del 210331
      imagesCustom.setUploadDate(new Date());
      this.getSdImagesMapper().insertSelective(imagesCustom);
      data.put("imgId", imagesCustom.getId());
      baseResult.setData(data);
    }

    return baseResult;
  }

  /**
   * 根据图片id查询图片信息
   *
   * @param id
   * @return
   */
  @Override
  public SdImagesCustom getImageById(Integer id) {
    return this.getSdImagesMapperCustom().selectByPrimaryKey(id);
  }

  /**
   * 判断登录者是否有审批权限
   *
   * @param uid
   * @return
   */
  @Override
  public boolean hasSpRole(Integer uid) {
    return (OaUtil.containsRole("HT.SPR", uid) || OaUtil.containsRole("HT.NQ.SP", uid));
  }

  /**
   * 获取审批数量
   *
   * @param uid
   * @return
   */
  @Override
  public Map<String, Object> getSpCount(Integer uid) {

    Map<String, Object> result = new HashMap<>();
    /*HT.NQ.SP=262,337

#合同审批人（除销售内勤）:总经理、薛龙、李兆远、李庆建
    HT.SPR=71,92,89,100*/
    Map<String, Integer> params = new HashMap<>();

    if (OaUtil.containsRole("HT.NQ.SP", uid)) {
      // 判断是否为销售内勤
      params.put("status", 0);
      params.put("spUid", 0);

      // 合同审批数
      result.put("htsp", this.getSdContractMapperCustom().selectSpCount(params));
    } else if (OaUtil.containsRole("HT.SPR", uid)) {
      // 是具体审批人
      params.put("status", 0);
      params.put("spUid", uid);
      // 变更审批数
      result.put("htsp", this.getSdContractMapperCustom().selectSpCount(params));
    }

    if (OaUtil.containsRole("HT.NQ.SP", uid)) {
      // 判断是否为销售内勤
      params.put("status", 1);
      params.put("spUid", 0);

      // 合同审批数
      result.put("bgsp", this.getSdContractMapperCustom().selectSpCount(params));
    } else if (OaUtil.containsRole("HT.SPR", uid)) {
      // 是具体审批人
      params.put("status", 1);
      params.put("spUid", uid);
      // 变更审批数
      result.put("bgsp", this.getSdContractMapperCustom().selectSpCount(params));
    }

    return result;
  }

  /**
   * 根据功能id查询图片id
   *
   * @param funId
   * @return
   */
  @Override
  public List<Integer> getImageIds(Integer funId, Integer modelId) {
    return this.getSdImagesMapperCustom().selectIdByFunId(funId, modelId);
  }

  /**
   * 修改上传的图片（添加功能id）
   *
   * @param images
   * @param modelId 模块id
   * @param funId   功能id
   * @param uid
   */
  @Override
  public void updateImages(String images, Integer modelId, Integer funId, Integer uid) {

    SdImagesCustom imagesCustom = new SdImagesCustom();
    imagesCustom.setImages(Arrays.asList(images.split(",")));
    imagesCustom.setModelId(modelId); // 新增模块字段 zhl210331
    imagesCustom.setFunId(funId);
    imagesCustom.setUpdateUid(uid);
    imagesCustom.setUpdateDate(new Date());
    this.getSdImagesMapperCustom().batchUpdate(imagesCustom);
    imagesCustom.setUpdateStr(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(imagesCustom.getUpdateDate()));

    // 给上传的图片添加水印
    List<SdImagesCustom> imageCustomList = this.getSdImagesMapperCustom().selectByIds(imagesCustom);

    for (SdImagesCustom image : imageCustomList) {

      // 添加图片水印
      TileWatermark tw = new TileWatermark();
      tw.setWatermarkColor(Color.BLACK); // new Color(Color(128,128,128))
      tw.setTilePath(image.getPath() + File.separator + image.getFileName()); //"D:\\OaSystem\\upload\\images\\20200228\\8e361c5609bc48b68764b30b885ac845.jpg"
      SimpleDateFormat sdf = new SimpleDateFormat("yyMMddHHmm");
      tw.setWatermarkContent(image.getId() + ":" + sdf.format(image.getUpdateDate()));
      tw.setTileOutputPath(image.getPath() + File.separator); //"D:\\OaSystem\\upload\\images\\20200228\\"
      tw.setTileOutputName(image.getFileName());
      tw.setTileOutputType("jpg");
      tw.setWatermarkAlpha(1f);

      ThumbnailsUtil.watermarkBySingleText(tw);
    }
  }

  /**
   * 获取唯一文件名
   *
   * @param suffix
   * @return
   */
  private String getFileName(String suffix) {
    return UUID.randomUUID().toString().replaceAll("-", "") + CodeUtil.POINT + suffix;
  }

  /**
   * 统一图片的扩展名
   *
   * @param fileName
   * @return
   */
  private String unfiedFileName(String fileName) {

    fileName = fileName.toLowerCase();
    if (fileName.contains(".jpeg")) {
      fileName = fileName.replace("jpeg", "jpg");
    } else if (fileName.contains(".png")) {
      fileName = fileName.replace("png", "jpg");
    } else if (fileName.contains(".bmp")) {
      fileName = fileName.replace("bmp", "jpg");
    } else if (fileName.contains(".gif")) {
      fileName = fileName.replace("gif", "jpg");
    }

    return fileName;
  }


  /**
   * 写入图片和缩略图
   *
   * @param imagesCustom
   * @return
   */
  private BaseResult writeToFile(SdImagesCustom imagesCustom) {

    // 拼接后台文件路径
    String filePath = imagesCustom.getPath() + DateUtil.formatDateUnPattern();

    // 如果目录不存在，则新建目录
    File dir = new File(filePath);
    if (!dir.exists()) {
      dir.mkdir();
    }

    String fileName = filePath + File.separator + imagesCustom.getFileName();


    long imagSize = imagesCustom.getFileSize();

    //  图片限制最大标准
    long imgMaxSize = 2 * 1024 * 1024;
    double scale = 1.0d;

    InputStream inputStream = null;
    ByteArrayOutputStream outputStream = null;
    FileOutputStream fileOutputStream = null;
    try {
      // 主图写入

      // 超出标准进行压缩
      outputStream = new ByteArrayOutputStream();
      if (imagSize <= imgMaxSize) {

        Thumbnails.of(imagesCustom.getInputStream()).scale(1f).outputFormat("jpg").toOutputStream(outputStream);
      } else {
        scale = imgMaxSize * scale / imagSize;
        Thumbnails.of(imagesCustom.getInputStream()).scale(1f).outputFormat("jpg").outputQuality(scale).toOutputStream(outputStream);
        LogUtil.debug("原图片大小:" + imagesCustom.getFileSize() / 1024);
      }

      inputStream = new ByteArrayInputStream(outputStream.toByteArray());

      fileOutputStream = new FileOutputStream(new File(fileName));
      byte[] buffer = new byte[2048];
      IOUtils.copyLarge(inputStream, fileOutputStream, buffer);

      // 缩略图写入
      String smallFileName = filePath + File.separator + "small_" + imagesCustom.getFileName();
      // 生成宽度为400*300的缩略图
      // imagesCustom.getInputStream()
      Thumbnails.of(fileName).size(200, 300).outputFormat("jpg").toFile(new File(smallFileName));

      Map<String, Object> data = new HashMap<>();
      data.put("imageUrl", fileName);
      data.put("smallImageUrl", smallFileName);
      data.put("filePath", filePath);

      return new BaseResult(true, data);
    } catch (Exception e) {
      e.printStackTrace();
      return new BaseResult(false, e.getMessage());
    } finally {

      try {
        if (inputStream != null) {
          inputStream.close();
        }
        if (outputStream != null) {
          outputStream.close();
        }
        if (fileOutputStream != null) {
          fileOutputStream.close();
        }
      } catch (IOException e) {
        e.printStackTrace();
        return new BaseResult(false, e.getMessage());
      }
    }

    /*InputStream inputStream = null;
    ByteArrayOutputStream outputStream = null;

    // 超出出标准进行压缩
    outputStream = new ByteArrayOutputStream();
    if (imagSize <= imgMaxSize) {

      Thumbnails.of(imagesCustom.getInputStream()).scale(1f).outputFormat("jpg").toOutputStream(outputStream);
    } else {
      Thumbnails.of(imagesCustom.getInputStream()).scale(1f).outputFormat("jpg").outputQuality(scale).toOutputStream(outputStream);
      LogUtil.debug("原图片大小:" + imagesCustom.getFileSize() / 1024);
    }

    inputStream = new ByteArrayInputStream(outputStream.toByteArray());

    FileOutputStream fileOutputStream = new FileOutputStream(new File(fileName));
    byte[] buffer = new byte[2048];
    IOUtils.copyLarge(inputStream, fileOutputStream, buffer);*/
  }

  /**
   * 压缩并写入到本地文件中
   *
   * @param inputStream 读取的图片流
   * @param isCompress  是否压缩标识
   * @param scale       压缩比例
   * @param fileName    写入的文件名
   */
  private void compressAndWrite(InputStream inputStream, boolean isCompress, double scale, String fileName) {

    InputStream byteArrayInputStream = null;
    FileOutputStream fileOutputStream = null;
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();

    try {

      // 需要压缩的压
      if (isCompress) {
        Thumbnails.of(inputStream).scale(1f).outputFormat("jpg").outputQuality(scale).toOutputStream(byteArrayOutputStream);
      } else {
        Thumbnails.of(inputStream).scale(1f).outputFormat("jpg").toOutputStream(byteArrayOutputStream);
      }

      byteArrayInputStream = new ByteArrayInputStream(byteArrayOutputStream.toByteArray());

      // 写入到本地磁盘
      fileOutputStream = new FileOutputStream(new File(fileName));
      byte[] buffer = new byte[1024];
      IOUtils.copyLarge(inputStream, fileOutputStream, buffer);

    } catch (IOException e) {
      e.printStackTrace();
    } finally {
      try {
        if (inputStream != null) {
          inputStream.close();
        }
        if (byteArrayInputStream != null) {
          byteArrayInputStream.close();
        }
        if (fileOutputStream != null) {
          fileOutputStream.close();
        }
      } catch (IOException e) {
        e.printStackTrace();
      }
    }
  }

  /**
   * 写入文件
   *
   * @param imagesCustom
   * @return
   */
  private boolean writeToFile2(SdImagesCustom imagesCustom) {

    boolean flag = true;
    OutputStream outputStream = null;

    try {

      outputStream = new FileOutputStream(new File(imagesCustom.getPath() + imagesCustom.getFileName()));

      // 设置缓冲区
      byte[] buffer = new byte[1024 * 2];
      // 每次读取的字符串长度， 如果为-1，代表全部读取完毕
      int len = 0;
      // 输出的文件流保存到本地
      while ((len = imagesCustom.getInputStream().read(buffer)) != -1) {

        outputStream.write(buffer, 0, len);
      }
    } catch (Exception e) {
      e.printStackTrace();
      flag = false;
    } finally {
      if (outputStream != null) {
        try {
          outputStream.close();
        } catch (IOException e) {
          e.printStackTrace();
          flag = false;
        }
      } else {
        outputStream = null;
      }
    }

    return flag;
  }

  /**
   * 读取文件
   *
   * @param imagesCustom
   * @return
   */
  private ByteArrayOutputStream readInputStream(SdImagesCustom imagesCustom) {

    InputStream is = null;
    ByteArrayOutputStream outputStream = null;

    try {
      is = new FileInputStream(new File(imagesCustom.getPath() + imagesCustom.getFileName()));
      outputStream = new ByteArrayOutputStream();

      // 创建缓冲区
      byte[] buffer = new byte[2048];

      int len = 0;

      //  读取输入流中的数据
      while ((len = is.read(buffer)) != -1) {

        outputStream.write(buffer, 0, len);
      }

      outputStream.flush();
    } catch (FileNotFoundException e) {
      e.printStackTrace();
    } catch (IOException e) {
      e.printStackTrace();
    } finally {
      // 关闭输入流
      if (is != null) {
        try {
          is.close();
        } catch (IOException e) {
          e.printStackTrace();
        }
      } else {
        is = null;
      }
    }

    return outputStream;
  }

  /**
   * <pre>
   * description: 根据客户名查询客户
   * author: zhanglong
   * date: 2020/5/7 11:13
   * </pre>
   *
   * @param khmc
   * @return java.util.List<com.zhl.oa.model.Tel>
   **/
  @Override
  public List<Tel> getCompany(String khmc) {
    return this.getTelMapperCustom().selectByName(khmc);
  }

  /**
   * 根据权限字符串拼接查询sql片段
   *
   * @param roleStr
   * @return
   */
  @Override
  public String getQueryPart(String roleStr) {

    if ("0".equals(roleStr)) {
      return null;
    } else {
      String[] roles = roleStr.split(",");
      String createUids = "";

      if (roles.length == 1) {
        createUids += " create_uid = " + roles[0];
      } else if (roles.length > 1) {
        for (int i = 0; i < roles.length; i++) {
          if (i == 0) {
            createUids += "( create_uid = " + roles[i] + " or ";
          } else {
            createUids += " create_uid = " + roles[i] + (((i == (roles.length - 1))) ? " ) " : " or ");
          }
        }
      }
      return createUids;
    }
  }

  /**
   * 查询销售人员
   *
   * @return
   */
  @Override
  public List<Gate> querySaleUsers() {
    return this.getGateMapperCustom().selectSaleUsers();
  }

  /**
   * @return
   */
  public String queryMenus() {
    List<Menu> menus = this.getMenuMapperCustom().selectAll();

    String json = "[";

    if (menus != null) {
      for (Menu menu : menus) {
        json += String.format("{id:%s, pId:%s, name:'%s'},", menu.getId(), menu.getId1(), menu.getMenuname());
      }
      json = json.substring(0, json.lastIndexOf(','));
    }

    json += "]";
    LogUtil.debug("json》》》》》》》》》》》》》》》" + json);

    return json;
  }

  /**
   * 查询领料单位
   *
   * @return
   */
  @Override
  public List<Sortonehy> queryLldw() {
    return this.sortonehyMapperCustom.selectLldw();
  }


  /**
   * 新增访问记录
   *
   * @param visit
   */
  public void recordDoFilter(SdVisit visit) {
    LogUtil.debug("新增访问开始。。。。");
    LogUtil.debug("新增访问信息：" + visit.toString());
//    this.sdVisitMapper.insert(visit);
    LogUtil.debug("新增访问完成。。。。");

    if (!(visit.getUri().contains("css") || visit.getUri().contains("img") || visit.getUri().contains("js") || visit.getUri().contains("audio"))) {
      LogUtil.debug("记录信息:" + visit.toString());
      try {
        String path = PropUtil.getString("usr.visit.path") + DateUtil.formatDateUnPattern() + ".txt";
        File file = new File(path);
        if (!file.exists()) {
          file.getParentFile().mkdirs();
        }
        file.createNewFile();
        FileWriter fw = new FileWriter(file, true);
        BufferedWriter bw = new BufferedWriter(fw);
        bw.write(String.format("%s,%s,%s,%s,%s,%s%s", visit.getUri().replace("/oa/", "").replace("/", "-"), visit.getVisitDate(), visit.getName(), visit.getUsername(), visit.getSessionId(), visit.getIp(), "\n"));
        bw.flush();
        bw.close();
        fw.close();
      } catch (IOException e) {
        e.printStackTrace();
      }
    }
  }

  public static void writeVisitToExcel() {

    try {

      Calendar c = Calendar.getInstance();
      c.set(Calendar.DAY_OF_MONTH, c.get(Calendar.DAY_OF_MONTH) - 1);
      String date = DateUtil.formatDateUnPattern(c.getTime());

      // 读取文件
      File file = new File("D:\\OaSystem\\visit\\" + date + ".txt");
      LogUtil.debug(file);
      // 读取输入流
      FileInputStream fis = new FileInputStream(file);
      InputStreamReader reader = new InputStreamReader(fis);
      BufferedReader buffReader = new BufferedReader(reader);

      // 创建工作簿
      XSSFWorkbook workbook = new XSSFWorkbook();
      // 在workbook中创建一个sheet对应excel中的sheet
      // XSSFSheet sheet = workbook.getSheetAt(0);
      XSSFSheet sheet = workbook.createSheet("访问记录");
      //  在sheet中添加表头第0行
      XSSFRow row = sheet.createRow(0);

      XSSFFont font = workbook.createFont();
//      font.setBoldweight(XSSFFont.BOLDWEIGHT_BOLD); // 加粗
      font.setBold(true); // 加粗
      font.setFontName("微软雅黑");
      font.setFontHeightInPoints((short) 12);

      String[] title = new String[]{"链接", "时间", "人员", "编号", "序号", "地址"};
      // 创建单元格，设置表头
      for (int i = 0; i < 6; i++) {
//        XSSFCell cell = row.createCell(i);
        XSSFCell cell = row.createCell(i);
        cell.setCellValue(title[i]);
        XSSFCellStyle cellStyle = workbook.createCellStyle();
        cellStyle.setBorderLeft(BorderStyle.NONE);
        cellStyle.setLeftBorderColor(IndexedColors.BLACK.getIndex());
        cellStyle.setBorderRight(BorderStyle.THIN);
        cellStyle.setBorderTop(BorderStyle.THIN);
        cellStyle.setBorderBottom(BorderStyle.THIN);
//        cellStyle.setAlignment(XSSFCellStyle.ALIGN_CENTER);
        cellStyle.setAlignment(HorizontalAlignment.CENTER);
        cellStyle.setFont(font);
        cell.setCellStyle(cellStyle);
      }

      String strTmp = "";
      int index = 1;
      while ((strTmp = buffReader.readLine()) != null) {
        if (StringUtils.isNotEmpty(strTmp)) {

          LogUtil.debug(strTmp);
          LogUtil.debug("大小：" + strTmp.split(",").length);

          String[] datas = strTmp.split(",");
          XSSFRow row1 = sheet.createRow(index);
          for (int i = 0; i < datas.length; i++) {
            XSSFCell cell = row1.createCell(i);
            cell.setCellValue(datas[i]);

            XSSFCellStyle cellStyle1 = workbook.createCellStyle();
//            cellStyle1.setBorderLeft((short)0);
            cellStyle1.setBorderLeft(BorderStyle.NONE);
            cellStyle1.setLeftBorderColor(IndexedColors.BLACK.getIndex());
            cellStyle1.setBorderRight(BorderStyle.THIN);
            cellStyle1.setBorderTop(BorderStyle.THIN);
            cellStyle1.setBorderBottom(BorderStyle.THIN);
            if (i == 0) {
              cellStyle1.setAlignment(HorizontalAlignment.LEFT);
            } else {
              cellStyle1.setAlignment(HorizontalAlignment.CENTER);
            }
            cell.setCellStyle(cellStyle1);
          }
          index++;
        }
      }
      buffReader.close();

      FileOutputStream fos = new FileOutputStream("D:\\OaSystem\\visit\\" + DateUtil.formatDateUnPattern() + ".xlsx");
      workbook.write(fos);
      fos.close();

    } catch (Exception e) {
      e.printStackTrace();
    }
  }

  /**
   * 新增访问记录到数据库
   */
  @Override
  public void createVisit() {
    Calendar c = Calendar.getInstance();
    c.set(Calendar.DAY_OF_MONTH, c.get(Calendar.DAY_OF_MONTH) - 1);
    String date = DateUtil.formatDateUnPattern(c.getTime());

    try {
      // 读取文件
      File file = new File("D:\\OaSystem\\visit\\" + date + ".txt");
      LogUtil.debug(file);
      // 读取输入流
      FileInputStream fis = new FileInputStream(file);
      InputStreamReader reader = new InputStreamReader(fis);
      BufferedReader buffReader = new BufferedReader(reader);

      String strTmp = "";
      while ((strTmp = buffReader.readLine()) != null) {
        if (StringUtils.isNotEmpty(strTmp)) {
          LogUtil.debug(strTmp);
          LogUtil.debug("大小：" + strTmp.split(",").length);
          String[] datas = strTmp.split(",");

          SdVisit visit = new SdVisit();
          visit.setUri(datas[0]);
          visit.setVisitDate(datas[1]);
          visit.setName(datas[2]);
          visit.setUsername(datas[3]);
          visit.setSessionId(datas[4]);
          visit.setIp(datas[5]);
          this.sdVisitMapper.insert(visit);
        }
      }
      writeVisitToExcel();
    } catch (Exception e) {
      OaUtil.rollBack(e);
    }
  }

  /**
   * 新增查询出门证
   *
   * @param sdPass
   * @return
   */
  @Override
  public String createQueryPass(SdPass sdPass) {
    String rs = "";
    try {
      sdPass.setPassNo(this.query_maxNo());
      sdPass.setDel(CodeUtil.ONE);
      sdPass.setPrt(CodeUtil.ZERO);

//      sdPass.getConNo()
      Integer version = this.sdPassMapperCustom.selectMaxVer(sdPass.getConNo());
      sdPass.setVersion((null == version) ? CodeUtil.ONE : (++version));

      this.sdPassMapper.insert(sdPass);
      SdPass pass = sdPassMapperCustom.selectByPrimaryKey(sdPass.getOrd());
      rs = JSON.toJSONString(pass);
    } catch (Exception e) {
      Map<String, String> map = new HashMap<>();
      map.put("msg", OaUtil.rollBack(e));
      rs = JSON.toJSONString(map);
    }
    return rs;
  }

  /**
   * 查询出门证的最大编号
   *
   * @return
   */
  private String query_maxNo() {
    String date = DateUtil.formatDateUnPattern();
    String maxNo = this.getSdPassMapperCustom().selectMaxNo(date);
    if (null == maxNo) {
      maxNo = date + "001";
    } else {
      Long curNo = Long.valueOf(maxNo) + 1;
      maxNo = String.valueOf(curNo);
    }
    return maxNo;
  }

  /**
   * 根据合同号查询出门证
   *
   * @param contractNo
   * @return
   */
  @Override
  public SdPass queryCmzByNo(String contractNo) {

    List<SdPass> sdPasses = this.sdPassMapperCustom.selectByNo(contractNo);

    // 循环查看是否有等于该合同号的出门证
    for (SdPass pass : sdPasses
    ) {
      String[] conNos = pass.getConNo().split(",");
      for (String conNo : conNos
      ) {
        if (conNo.equals(contractNo)) {
          return pass;
        }
      }
    }
    return new SdPass();
  }

  /**
   * 修改打印数据
   *
   * @param sdPassCustom
   * @return
   */
  @Override
  public BaseResult updateCmzPrt(SdPassCustom sdPassCustom) {

    BaseResult br = new BaseResult();

    try {
      SdPass sdPass = this.sdPassMapperCustom.selectByPrimaryKey(sdPassCustom.getOrd());
      if (sdPass != null) {
        if (null == sdPass.getPrt()) {
          sdPass.setPrt(CodeUtil.ONE);
        } else {
          sdPass.setPrt(sdPass.getPrt() + 1);
        }

        if (null == sdPass.getPrtInfo()) {
          sdPass.setPrtInfo(sdPassCustom.getUname() + "," + DateUtil.formatDateTimeM());
        } else {
          sdPass.setPrtInfo(sdPass.getPrtInfo() + ";" + sdPassCustom.getUname() + "," + DateUtil.formatDateTimeM());
        }
        this.sdPassMapper.updateByPrimaryKey(sdPass);
      }
    } catch (Exception e) {
      br.setStatus(false);
      br.setMsg(OaUtil.rollBack(e));
    }
    return br;
  }

  @Override
  public List<SdSpListCustom> querySpList(int spId) {

    List<SdSpListCustom> sdSpList = this.sdSpListMapperCustom.selectSpModel(spId);

    for (SdSpListCustom custom : sdSpList
    ) {
      List<Gate> gates = this.gateMapperCustom.selectSortByIds(custom.getRoles());
      custom.setListGate(gates);
    }
    LogUtil.debug("审批列表：" + JSON.toJSONString(sdSpList));
    return sdSpList;
  }

  @Override
  public List<SdAppProcessCustom> queryAppProcessList(SdAppProcessCustom appProcessCustom) {
    List<SdAppProcessCustom> appProcessList = this.sdAppProcessMapperCustom.selectBySpAndFun(appProcessCustom);
    LogUtil.debug("列表：" + JSON.toJSONString(appProcessList));
    if (appProcessList.size() > 0) {
      for (SdAppProcessCustom appProcess : appProcessList
      ) {
        String spUsers = "";
        // 1、查询待审人员名称
        List<Gate> dsUsers = this.gateMapperCustom.selectSortByIds(appProcess.getAppUid());
        LogUtil.debug("审批人：" + JSON.toJSONString(dsUsers));
        for (Gate g : dsUsers
        ) {
          if (StringUtils.isNotEmpty(g.getName())) {
            spUsers += g.getName() + ",";
          }
        }
        appProcess.setAppUid(StringUtils.removeEnd(spUsers, ","));

        // 2、查询已审人名称
        List<Gate> ysUsers = this.gateMapperCustom.selectSortByIds(appProcess.getSpUid() + "");
        LogUtil.debug("完成审批人：" + JSON.toJSONString(ysUsers));
        String ysUser = "";
        for (Gate g2 : ysUsers
        ) {
          if (StringUtils.isNotEmpty(g2.getName())) {
            ysUser += g2.getName() + ",";
          }
        }
        appProcess.setSpPerson(StringUtils.removeEnd(ysUser, ","));
      }
    }
    return appProcessList;
  }

  @Override
  public void updateGateLoginfo(Gate gate) {
    Gate gate1 = this.gateMapper.selectByPrimaryKey(gate.getOrd());
    gate1.setLoginfo(gate.getLoginfo());
    this.gateMapperCustom.updateLoginfo(gate1);
  }

  /**
   * 根据合同号查询对应的维修列表
   *
   * @param contractNo
   * @return
   */
  @Override
  public String queryWxInfo(String contractNo) {

    List<SdPostSaleCustom> sdPostSaleCustoms = sdPostSaleMapperCustom.selectByContractNo(contractNo);
    String wxRemark = "";
    int flag = 0;
    for (SdPostSaleCustom postSale : sdPostSaleCustoms
    ) {
      wxRemark += postSale.getPsNo() + ":" + postSale.getTmoney().setScale(0, BigDecimal.ROUND_HALF_UP) + "元";
      if (flag > 0) {
        wxRemark += "\n";
      }
      flag++;
    }

    return wxRemark;
  }

  public static void main(String[] args) {

//    String a = "sldfjlslfdjsl,sljdflsjfsd,sdfsdf";
//    System.out.println(StringUtils.removeEnd(a, ","));


//    String a = "/oa/sales/initSalesTask";
//    System.out.println(a.contains("/oa/"));
//    writeVisitToExcel();
    /*System.out.println("完成。。。。。。。。。。。");

    try {
      String filePath = "D:\\OaSystem\\visit\\20220519.txt";
      FileInputStream fin = new FileInputStream(filePath);
      InputStreamReader reader = new InputStreamReader(fin);
      BufferedReader buffReader = new BufferedReader(reader);
      String strTmp = "";
      while((strTmp = buffReader.readLine()) != null){
        if (StringUtils.isNotEmpty(strTmp)) {
          System.out.println(strTmp);
          System.out.println("大小："+strTmp.split(",").length);
        }
      }
      buffReader.close();
    } catch (Exception e) {
      e.printStackTrace();
    }*/


  }
}
