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

import com.entity.DianzichufangEntity;
import com.entity.view.DianzichufangView;

import com.service.DianzichufangService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 电子处方
 * 后端接口
 * @author 
 * @email 
 * @date 2025-11-29 12:08:25
 */
@RestController
@RequestMapping("/dianzichufang")
public class DianzichufangController {
    @Autowired
    private DianzichufangService dianzichufangService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,DianzichufangEntity dianzichufang,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date kaijushijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date kaijushijianend,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("huanzhe")) {
			dianzichufang.setZhanghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("yisheng")) {
			dianzichufang.setYishengzhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<DianzichufangEntity> ew = new EntityWrapper<DianzichufangEntity>();
        if(kaijushijianstart!=null) ew.ge("kaijushijian", kaijushijianstart);
        if(kaijushijianend!=null) ew.le("kaijushijian", kaijushijianend);


        //查询结果
		PageUtils page = dianzichufangService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, dianzichufang), params), params));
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
    public R list(@RequestParam Map<String, Object> params,DianzichufangEntity dianzichufang,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date kaijushijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date kaijushijianend,
                @RequestParam(required = false) Double yaopinfeiyongstart,
                @RequestParam(required = false) Double yaopinfeiyongend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<DianzichufangEntity> ew = new EntityWrapper<DianzichufangEntity>();
        if(kaijushijianstart!=null) ew.ge("kaijushijian", kaijushijianstart);
        if(kaijushijianend!=null) ew.le("kaijushijian", kaijushijianend);
        if(yaopinfeiyongstart!=null) ew.ge("yaopinfeiyong", yaopinfeiyongstart);
        if(yaopinfeiyongend!=null) ew.le("yaopinfeiyong", yaopinfeiyongend);

        //查询结果
		PageUtils page = dianzichufangService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, dianzichufang), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( DianzichufangEntity dianzichufang){
       	EntityWrapper<DianzichufangEntity> ew = new EntityWrapper<DianzichufangEntity>();
      	ew.allEq(MPUtil.allEQMapPre( dianzichufang, "dianzichufang"));
        return R.ok().put("data", dianzichufangService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(DianzichufangEntity dianzichufang){
        EntityWrapper< DianzichufangEntity> ew = new EntityWrapper< DianzichufangEntity>();
 		ew.allEq(MPUtil.allEQMapPre( dianzichufang, "dianzichufang"));
		DianzichufangView dianzichufangView =  dianzichufangService.selectView(ew);
		return R.ok("查询电子处方成功").put("data", dianzichufangView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        DianzichufangEntity dianzichufang = dianzichufangService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(dianzichufang,deSens);
        return R.ok().put("data", dianzichufang);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        DianzichufangEntity dianzichufang = dianzichufangService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(dianzichufang,deSens);
        return R.ok().put("data", dianzichufang);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增电子处方")
    public R save(@RequestBody DianzichufangEntity dianzichufang, HttpServletRequest request){
        //ValidatorUtils.validateEntity(dianzichufang);
        dianzichufangService.insert(dianzichufang);
        return R.ok().put("data",dianzichufang.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增电子处方")
    @RequestMapping("/add")
    public R add(@RequestBody DianzichufangEntity dianzichufang, HttpServletRequest request){
        //ValidatorUtils.validateEntity(dianzichufang);
        dianzichufangService.insert(dianzichufang);
        return R.ok().put("data",dianzichufang.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改电子处方")
    public R update(@RequestBody DianzichufangEntity dianzichufang, HttpServletRequest request){
        //ValidatorUtils.validateEntity(dianzichufang);
        //全部更新
        dianzichufangService.updateById(dianzichufang);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除电子处方")
    public R delete(@RequestBody Long[] ids){
        dianzichufangService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
