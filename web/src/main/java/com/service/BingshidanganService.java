package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.BingshidanganEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.BingshidanganVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.BingshidanganView;


/**
 * 病史档案
 *
 * @author 
 * @email 
 * @date 2025-11-29 12:08:25
 */
public interface BingshidanganService extends IService<BingshidanganEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<BingshidanganVO> selectListVO(Wrapper<BingshidanganEntity> wrapper);
   	
   	BingshidanganVO selectVO(@Param("ew") Wrapper<BingshidanganEntity> wrapper);
   	
   	List<BingshidanganView> selectListView(Wrapper<BingshidanganEntity> wrapper);
   	
   	BingshidanganView selectView(@Param("ew") Wrapper<BingshidanganEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<BingshidanganEntity> wrapper);

   	

}

