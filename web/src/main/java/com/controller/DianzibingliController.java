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

import com.entity.DianzibingliEntity;
import com.entity.view.DianzibingliView;

import com.service.DianzibingliService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 电子病历
 * 后端接口
 * @author 
 * @email 
 * @date 2025-11-29 12:08:25
 */
@RestController
@RequestMapping("/dianzibingli")
public class DianzibingliController {
    @Autowired
    private DianzibingliService dianzibingliService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,DianzibingliEntity dianzibingli,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date jiuzhenriqistart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date jiuzhenriqiend,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("huanzhe")) {
			dianzibingli.setZhanghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("yisheng")) {
			dianzibingli.setYishengzhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<DianzibingliEntity> ew = new EntityWrapper<DianzibingliEntity>();
        if(jiuzhenriqistart!=null) ew.ge("jiuzhenriqi", jiuzhenriqistart);
        if(jiuzhenriqiend!=null) ew.le("jiuzhenriqi", jiuzhenriqiend);


        //查询结果
		PageUtils page = dianzibingliService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, dianzibingli), params), params));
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
    public R list(@RequestParam Map<String, Object> params,DianzibingliEntity dianzibingli,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date jiuzhenriqistart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date jiuzhenriqiend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<DianzibingliEntity> ew = new EntityWrapper<DianzibingliEntity>();
        if(jiuzhenriqistart!=null) ew.ge("jiuzhenriqi", jiuzhenriqistart);
        if(jiuzhenriqiend!=null) ew.le("jiuzhenriqi", jiuzhenriqiend);

        //查询结果
		PageUtils page = dianzibingliService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, dianzibingli), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( DianzibingliEntity dianzibingli){
       	EntityWrapper<DianzibingliEntity> ew = new EntityWrapper<DianzibingliEntity>();
      	ew.allEq(MPUtil.allEQMapPre( dianzibingli, "dianzibingli"));
        return R.ok().put("data", dianzibingliService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(DianzibingliEntity dianzibingli){
        EntityWrapper< DianzibingliEntity> ew = new EntityWrapper< DianzibingliEntity>();
 		ew.allEq(MPUtil.allEQMapPre( dianzibingli, "dianzibingli"));
		DianzibingliView dianzibingliView =  dianzibingliService.selectView(ew);
		return R.ok("查询电子病历成功").put("data", dianzibingliView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        DianzibingliEntity dianzibingli = dianzibingliService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(dianzibingli,deSens);
        return R.ok().put("data", dianzibingli);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        DianzibingliEntity dianzibingli = dianzibingliService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(dianzibingli,deSens);
        return R.ok().put("data", dianzibingli);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增电子病历")
    public R save(@RequestBody DianzibingliEntity dianzibingli, HttpServletRequest request){
        //ValidatorUtils.validateEntity(dianzibingli);
        dianzibingliService.insert(dianzibingli);
        return R.ok().put("data",dianzibingli.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增电子病历")
    @RequestMapping("/add")
    public R add(@RequestBody DianzibingliEntity dianzibingli, HttpServletRequest request){
        //ValidatorUtils.validateEntity(dianzibingli);
        dianzibingliService.insert(dianzibingli);
        return R.ok().put("data",dianzibingli.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改电子病历")
    public R update(@RequestBody DianzibingliEntity dianzibingli, HttpServletRequest request){
        //ValidatorUtils.validateEntity(dianzibingli);
        //全部更新
        dianzibingliService.updateById(dianzibingli);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除电子病历")
    public R delete(@RequestBody Long[] ids){
        dianzibingliService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
