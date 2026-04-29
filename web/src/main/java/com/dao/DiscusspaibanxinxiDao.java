package com.dao;

import com.entity.DiscusspaibanxinxiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.DiscusspaibanxinxiVO;
import com.entity.view.DiscusspaibanxinxiView;


/**
 * 评论
 * 
 * @author 
 * @email 
 * @date 2025-11-29 12:08:26
 */
public interface DiscusspaibanxinxiDao extends BaseMapper<DiscusspaibanxinxiEntity> {
	
	List<DiscusspaibanxinxiVO> selectListVO(@Param("ew") Wrapper<DiscusspaibanxinxiEntity> wrapper);
	
	DiscusspaibanxinxiVO selectVO(@Param("ew") Wrapper<DiscusspaibanxinxiEntity> wrapper);
	
	List<DiscusspaibanxinxiView> selectListView(@Param("ew") Wrapper<DiscusspaibanxinxiEntity> wrapper);

	List<DiscusspaibanxinxiView> selectListView(Pagination page,@Param("ew") Wrapper<DiscusspaibanxinxiEntity> wrapper);

	
	DiscusspaibanxinxiView selectView(@Param("ew") Wrapper<DiscusspaibanxinxiEntity> wrapper);
	

}
