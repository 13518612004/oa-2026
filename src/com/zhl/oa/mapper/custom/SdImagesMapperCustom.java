package com.zhl.oa.mapper.custom;

import com.zhl.oa.model.SdImages;
import com.zhl.oa.model.SdImagesCustom;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface SdImagesMapperCustom {

  /**
   * 根据主键查询
   *
   * @param id
   * @return
   */
  SdImagesCustom selectByPrimaryKey(Integer id);

  /**
   * 给图片添加功能id
   *
   * @param imagesCustom
   */
  void batchUpdate(SdImagesCustom imagesCustom);

  /**
   * 根据功能id查询图片id
   *
   * @param funId
   * @return
   */
  List<Integer> selectIdByFunId(@Param("funId") Integer funId, @Param("modelId") Integer modelId);

  /**
   * 根据功能id查询图片信息
   * @param funId
   * @return
   */
  List<SdImages> selectByFunId(@Param("funId") Integer funId);

  /**
   * 根据ids查询图片信息
   *
   * @param imagesCustom
   * @return
   */
  List<SdImagesCustom> selectByIds(SdImagesCustom imagesCustom);
}