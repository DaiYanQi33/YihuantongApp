package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.*;
import java.lang.*;
import java.math.*;
import com.utils.*;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletRequest;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;
import com.annotation.SysLog;

import com.entity.BingshidanganEntity;
import com.entity.view.BingshidanganView;

import com.service.BingshidanganService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 病史档案
 * 后端接口
 * @author 
 * @email 
 * @date 2025-11-29 12:08:25
 */
@RestController
@RequestMapping("/bingshidangan")
public class BingshidanganController {
    @Autowired
    private BingshidanganService bingshidanganService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,BingshidanganEntity bingshidangan,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("huanzhe")) {
			bingshidangan.setZhanghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("yisheng")) {
			bingshidangan.setYishengzhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<BingshidanganEntity> ew = new EntityWrapper<BingshidanganEntity>();


        //查询结果
		PageUtils page = bingshidanganService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, bingshidangan), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


    /**
     * 前台列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,BingshidanganEntity bingshidangan,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<BingshidanganEntity> ew = new EntityWrapper<BingshidanganEntity>();

        //查询结果
		PageUtils page = bingshidanganService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, bingshidangan), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( BingshidanganEntity bingshidangan){
       	EntityWrapper<BingshidanganEntity> ew = new EntityWrapper<BingshidanganEntity>();
      	ew.allEq(MPUtil.allEQMapPre( bingshidangan, "bingshidangan"));
        return R.ok().put("data", bingshidanganService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(BingshidanganEntity bingshidangan){
        EntityWrapper< BingshidanganEntity> ew = new EntityWrapper< BingshidanganEntity>();
 		ew.allEq(MPUtil.allEQMapPre( bingshidangan, "bingshidangan"));
		BingshidanganView bingshidanganView =  bingshidanganService.selectView(ew);
		return R.ok("查询病史档案成功").put("data", bingshidanganView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        BingshidanganEntity bingshidangan = bingshidanganService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(bingshidangan,deSens);
        return R.ok().put("data", bingshidangan);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        BingshidanganEntity bingshidangan = bingshidanganService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(bingshidangan,deSens);
        return R.ok().put("data", bingshidangan);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增病史档案")
    public R save(@RequestBody BingshidanganEntity bingshidangan, HttpServletRequest request){
        //ValidatorUtils.validateEntity(bingshidangan);
        bingshidanganService.insert(bingshidangan);
        return R.ok().put("data",bingshidangan.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增病史档案")
    @RequestMapping("/add")
    public R add(@RequestBody BingshidanganEntity bingshidangan, HttpServletRequest request){
        //ValidatorUtils.validateEntity(bingshidangan);
        bingshidanganService.insert(bingshidangan);
        return R.ok().put("data",bingshidangan.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改病史档案")
    public R update(@RequestBody BingshidanganEntity bingshidangan, HttpServletRequest request){
        //ValidatorUtils.validateEntity(bingshidangan);
        //全部更新
        bingshidanganService.updateById(bingshidangan);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除病史档案")
    public R delete(@RequestBody Long[] ids){
        bingshidanganService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
