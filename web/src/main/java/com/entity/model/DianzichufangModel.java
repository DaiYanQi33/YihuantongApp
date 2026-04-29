package com.entity.model;

import com.entity.DianzichufangEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 电子处方
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2025-11-29 12:08:25
 */
public class DianzichufangModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 账号
	 */
	
	private String zhanghao;
		
	/**
	 * 姓名
	 */
	
	private String xingming;
		
	/**
	 * 年龄
	 */
	
	private String nianling;
		
	/**
	 * 处方封面
	 */
	
	private String chufangfengmian;
		
	/**
	 * 开具时间
	 */
		
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 
	private Date kaijushijian;
		
	/**
	 * 处方类型
	 */
	
	private String chufangleixing;
		
	/**
	 * 开具机构
	 */
	
	private String kaijujigou;
		
	/**
	 * 药品名称
	 */
	
	private String yaopinmingcheng;
		
	/**
	 * 药品规格
	 */
	
	private String yaopinguige;
		
	/**
	 * 剂型
	 */
	
	private String jixing;
		
	/**
	 * 用法用量
	 */
	
	private String yongfayongliang;
		
	/**
	 * 药品总量
	 */
	
	private String yaopinzongliang;
		
	/**
	 * 药品费用/元
	 */
	
	private Double yaopinfeiyong;
		
	/**
	 * 医生账号
	 */
	
	private String yishengzhanghao;
		
	/**
	 * 医生姓名
	 */
	
	private String yishengxingming;
		
	/**
	 * 联系方式
	 */
	
	private String lianxifangshi;
		
	/**
	 * 科室
	 */
	
	private String keshi;
		
	/**
	 * 职称
	 */
	
	private String zhicheng;
		
	/**
	 * 专长
	 */
	
	private String zhuanzhang;
		
	/**
	 * 跨表用户id
	 */
	
	private Long crossuserid;
		
	/**
	 * 跨表主键id
	 */
	
	private Long crossrefid;
		
	/**
	 * 是否支付
	 */
	
	private String ispay;
				
	
	/**
	 * 设置：账号
	 */
	 
	public void setZhanghao(String zhanghao) {
		this.zhanghao = zhanghao;
	}
	
	/**
	 * 获取：账号
	 */
	public String getZhanghao() {
		return zhanghao;
	}
				
	
	/**
	 * 设置：姓名
	 */
	 
	public void setXingming(String xingming) {
		this.xingming = xingming;
	}
	
	/**
	 * 获取：姓名
	 */
	public String getXingming() {
		return xingming;
	}
				
	
	/**
	 * 设置：年龄
	 */
	 
	public void setNianling(String nianling) {
		this.nianling = nianling;
	}
	
	/**
	 * 获取：年龄
	 */
	public String getNianling() {
		return nianling;
	}
				
	
	/**
	 * 设置：处方封面
	 */
	 
	public void setChufangfengmian(String chufangfengmian) {
		this.chufangfengmian = chufangfengmian;
	}
	
	/**
	 * 获取：处方封面
	 */
	public String getChufangfengmian() {
		return chufangfengmian;
	}
				
	
	/**
	 * 设置：开具时间
	 */
	 
	public void setKaijushijian(Date kaijushijian) {
		this.kaijushijian = kaijushijian;
	}
	
	/**
	 * 获取：开具时间
	 */
	public Date getKaijushijian() {
		return kaijushijian;
	}
				
	
	/**
	 * 设置：处方类型
	 */
	 
	public void setChufangleixing(String chufangleixing) {
		this.chufangleixing = chufangleixing;
	}
	
	/**
	 * 获取：处方类型
	 */
	public String getChufangleixing() {
		return chufangleixing;
	}
				
	
	/**
	 * 设置：开具机构
	 */
	 
	public void setKaijujigou(String kaijujigou) {
		this.kaijujigou = kaijujigou;
	}
	
	/**
	 * 获取：开具机构
	 */
	public String getKaijujigou() {
		return kaijujigou;
	}
				
	
	/**
	 * 设置：药品名称
	 */
	 
	public void setYaopinmingcheng(String yaopinmingcheng) {
		this.yaopinmingcheng = yaopinmingcheng;
	}
	
	/**
	 * 获取：药品名称
	 */
	public String getYaopinmingcheng() {
		return yaopinmingcheng;
	}
				
	
	/**
	 * 设置：药品规格
	 */
	 
	public void setYaopinguige(String yaopinguige) {
		this.yaopinguige = yaopinguige;
	}
	
	/**
	 * 获取：药品规格
	 */
	public String getYaopinguige() {
		return yaopinguige;
	}
				
	
	/**
	 * 设置：剂型
	 */
	 
	public void setJixing(String jixing) {
		this.jixing = jixing;
	}
	
	/**
	 * 获取：剂型
	 */
	public String getJixing() {
		return jixing;
	}
				
	
	/**
	 * 设置：用法用量
	 */
	 
	public void setYongfayongliang(String yongfayongliang) {
		this.yongfayongliang = yongfayongliang;
	}
	
	/**
	 * 获取：用法用量
	 */
	public String getYongfayongliang() {
		return yongfayongliang;
	}
				
	
	/**
	 * 设置：药品总量
	 */
	 
	public void setYaopinzongliang(String yaopinzongliang) {
		this.yaopinzongliang = yaopinzongliang;
	}
	
	/**
	 * 获取：药品总量
	 */
	public String getYaopinzongliang() {
		return yaopinzongliang;
	}
				
	
	/**
	 * 设置：药品费用/元
	 */
	 
	public void setYaopinfeiyong(Double yaopinfeiyong) {
		this.yaopinfeiyong = yaopinfeiyong;
	}
	
	/**
	 * 获取：药品费用/元
	 */
	public Double getYaopinfeiyong() {
		return yaopinfeiyong;
	}
				
	
	/**
	 * 设置：医生账号
	 */
	 
	public void setYishengzhanghao(String yishengzhanghao) {
		this.yishengzhanghao = yishengzhanghao;
	}
	
	/**
	 * 获取：医生账号
	 */
	public String getYishengzhanghao() {
		return yishengzhanghao;
	}
				
	
	/**
	 * 设置：医生姓名
	 */
	 
	public void setYishengxingming(String yishengxingming) {
		this.yishengxingming = yishengxingming;
	}
	
	/**
	 * 获取：医生姓名
	 */
	public String getYishengxingming() {
		return yishengxingming;
	}
				
	
	/**
	 * 设置：联系方式
	 */
	 
	public void setLianxifangshi(String lianxifangshi) {
		this.lianxifangshi = lianxifangshi;
	}
	
	/**
	 * 获取：联系方式
	 */
	public String getLianxifangshi() {
		return lianxifangshi;
	}
				
	
	/**
	 * 设置：科室
	 */
	 
	public void setKeshi(String keshi) {
		this.keshi = keshi;
	}
	
	/**
	 * 获取：科室
	 */
	public String getKeshi() {
		return keshi;
	}
				
	
	/**
	 * 设置：职称
	 */
	 
	public void setZhicheng(String zhicheng) {
		this.zhicheng = zhicheng;
	}
	
	/**
	 * 获取：职称
	 */
	public String getZhicheng() {
		return zhicheng;
	}
				
	
	/**
	 * 设置：专长
	 */
	 
	public void setZhuanzhang(String zhuanzhang) {
		this.zhuanzhang = zhuanzhang;
	}
	
	/**
	 * 获取：专长
	 */
	public String getZhuanzhang() {
		return zhuanzhang;
	}
				
	
	/**
	 * 设置：跨表用户id
	 */
	 
	public void setCrossuserid(Long crossuserid) {
		this.crossuserid = crossuserid;
	}
	
	/**
	 * 获取：跨表用户id
	 */
	public Long getCrossuserid() {
		return crossuserid;
	}
				
	
	/**
	 * 设置：跨表主键id
	 */
	 
	public void setCrossrefid(Long crossrefid) {
		this.crossrefid = crossrefid;
	}
	
	/**
	 * 获取：跨表主键id
	 */
	public Long getCrossrefid() {
		return crossrefid;
	}
				
	
	/**
	 * 设置：是否支付
	 */
	 
	public void setIspay(String ispay) {
		this.ispay = ispay;
	}
	
	/**
	 * 获取：是否支付
	 */
	public String getIspay() {
		return ispay;
	}
			
}
