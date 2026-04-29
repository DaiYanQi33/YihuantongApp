package com.dao;

import com.entity.BingshidanganEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.BingshidanganVO;
import com.entity.view.BingshidanganView;


/**
 * 病史档案
 * 
 * @author 
 * @email 
 * @date 2025-11-29 12:08:25
 */
public interface BingshidanganDao extends BaseMapper<BingshidanganEntity> {
	
	List<BingshidanganVO> selectListVO(@Param("ew") Wrapper<BingshidanganEntity> wrapper);
	
	BingshidanganVO selectVO(@Param("ew") Wrapper<BingshidanganEntity> wrapper);
	
	List<BingshidanganView> selectListView(@Param("ew") Wrapper<BingshidanganEntity> wrapper);

	List<BingshidanganView> selectListView(Pagination page,@Param("ew") Wrapper<BingshidanganEntity> wrapper);

	
	BingshidanganView selectView(@Param("ew") Wrapper<BingshidanganEntity> wrapper);
	

}
