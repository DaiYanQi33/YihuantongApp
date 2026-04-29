package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.BingshidanganDao;
import com.entity.BingshidanganEntity;
import com.service.BingshidanganService;
import com.entity.vo.BingshidanganVO;
import com.entity.view.BingshidanganView;

@Service("bingshidanganService")
public class BingshidanganServiceImpl extends ServiceImpl<BingshidanganDao, BingshidanganEntity> implements BingshidanganService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<BingshidanganEntity> page = this.selectPage(
                new Query<BingshidanganEntity>(params).getPage(),
                new EntityWrapper<BingshidanganEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<BingshidanganEntity> wrapper) {
		  Page<BingshidanganView> page =new Query<BingshidanganView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<BingshidanganVO> selectListVO(Wrapper<BingshidanganEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public BingshidanganVO selectVO(Wrapper<BingshidanganEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<BingshidanganView> selectListView(Wrapper<BingshidanganEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public BingshidanganView selectView(Wrapper<BingshidanganEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
