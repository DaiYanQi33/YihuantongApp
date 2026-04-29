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


import com.dao.DiscusspaibanxinxiDao;
import com.entity.DiscusspaibanxinxiEntity;
import com.service.DiscusspaibanxinxiService;
import com.entity.vo.DiscusspaibanxinxiVO;
import com.entity.view.DiscusspaibanxinxiView;

@Service("discusspaibanxinxiService")
public class DiscusspaibanxinxiServiceImpl extends ServiceImpl<DiscusspaibanxinxiDao, DiscusspaibanxinxiEntity> implements DiscusspaibanxinxiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<DiscusspaibanxinxiEntity> page = this.selectPage(
                new Query<DiscusspaibanxinxiEntity>(params).getPage(),
                new EntityWrapper<DiscusspaibanxinxiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<DiscusspaibanxinxiEntity> wrapper) {
		  Page<DiscusspaibanxinxiView> page =new Query<DiscusspaibanxinxiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<DiscusspaibanxinxiVO> selectListVO(Wrapper<DiscusspaibanxinxiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public DiscusspaibanxinxiVO selectVO(Wrapper<DiscusspaibanxinxiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<DiscusspaibanxinxiView> selectListView(Wrapper<DiscusspaibanxinxiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public DiscusspaibanxinxiView selectView(Wrapper<DiscusspaibanxinxiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
