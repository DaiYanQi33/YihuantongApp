package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.DiscusspaibanxinxiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.DiscusspaibanxinxiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.DiscusspaibanxinxiView;


/**
 * 评论
 *
 * @author 
 * @email 
 * @date 2025-11-29 12:08:26
 */
public interface DiscusspaibanxinxiService extends IService<DiscusspaibanxinxiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<DiscusspaibanxinxiVO> selectListVO(Wrapper<DiscusspaibanxinxiEntity> wrapper);
   	
   	DiscusspaibanxinxiVO selectVO(@Param("ew") Wrapper<DiscusspaibanxinxiEntity> wrapper);
   	
   	List<DiscusspaibanxinxiView> selectListView(Wrapper<DiscusspaibanxinxiEntity> wrapper);
   	
   	DiscusspaibanxinxiView selectView(@Param("ew") Wrapper<DiscusspaibanxinxiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<DiscusspaibanxinxiEntity> wrapper);

   	

}

