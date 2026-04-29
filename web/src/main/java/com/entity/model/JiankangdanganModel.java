package com.entity.model;

import com.entity.JiankangdanganEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 健康档案
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2025-11-29 12:08:25
 */
public class JiankangdanganModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 姓名
	 */
	
	private String xingming;
		
	/**
	 * 性别
	 */
	
	private String xingbie;
		
	/**
	 * 年龄
	 */
	
	private String nianling;
		
	/**
	 * 头像
	 */
	
	private String touxiang;
		
	/**
	 * 身高/m
	 */
	
	private Double shengao;
		
	/**
	 * 体重/kg
	 */
	
	private Double tizhong;
		
	/**
	 * 血压/mmHg
	 */
	
	private Integer xueya;
		
	/**
	 * 心率/bpm
	 */
	
	private Integer xinlv;
		
	/**
	 * 血糖/mmol/L
	 */
	
	private Double xuetang;
		
	/**
	 * 血氧饱和度/%
	 */
	
	private Integer xueyangbaohedu;
		
	/**
	 * 饮食习惯
	 */
	
	private String yinshixiguan;
		
	/**
	 * 运动频率
	 */
	
	private String yundongpinlv;
		
	/**
	 * 记录时间
	 */
		
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 
	private Date jilushijian;
				
	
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
	 * 设置：性别
	 */
	 
	public void setXingbie(String xingbie) {
		this.xingbie = xingbie;
	}
	
	/**
	 * 获取：性别
	 */
	public String getXingbie() {
		return xingbie;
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
	 * 设置：头像
	 */
	 
	public void setTouxiang(String touxiang) {
		this.touxiang = touxiang;
	}
	
	/**
	 * 获取：头像
	 */
	public String getTouxiang() {
		return touxiang;
	}
				
	
	/**
	 * 设置：身高/m
	 */
	 
	public void setShengao(Double shengao) {
		this.shengao = shengao;
	}
	
	/**
	 * 获取：身高/m
	 */
	public Double getShengao() {
		return shengao;
	}
				
	
	/**
	 * 设置：体重/kg
	 */
	 
	public void setTizhong(Double tizhong) {
		this.tizhong = tizhong;
	}
	
	/**
	 * 获取：体重/kg
	 */
	public Double getTizhong() {
		return tizhong;
	}
				
	
	/**
	 * 设置：血压/mmHg
	 */
	 
	public void setXueya(Integer xueya) {
		this.xueya = xueya;
	}
	
	/**
	 * 获取：血压/mmHg
	 */
	public Integer getXueya() {
		return xueya;
	}
				
	
	/**
	 * 设置：心率/bpm
	 */
	 
	public void setXinlv(Integer xinlv) {
		this.xinlv = xinlv;
	}
	
	/**
	 * 获取：心率/bpm
	 */
	public Integer getXinlv() {
		return xinlv;
	}
				
	
	/**
	 * 设置：血糖/mmol/L
	 */
	 
	public void setXuetang(Double xuetang) {
		this.xuetang = xuetang;
	}
	
	/**
	 * 获取：血糖/mmol/L
	 */
	public Double getXuetang() {
		return xuetang;
	}
				
	
	/**
	 * 设置：血氧饱和度/%
	 */
	 
	public void setXueyangbaohedu(Integer xueyangbaohedu) {
		this.xueyangbaohedu = xueyangbaohedu;
	}
	
	/**
	 * 获取：血氧饱和度/%
	 */
	public Integer getXueyangbaohedu() {
		return xueyangbaohedu;
	}
				
	
	/**
	 * 设置：饮食习惯
	 */
	 
	public void setYinshixiguan(String yinshixiguan) {
		this.yinshixiguan = yinshixiguan;
	}
	
	/**
	 * 获取：饮食习惯
	 */
	public String getYinshixiguan() {
		return yinshixiguan;
	}
				
	
	/**
	 * 设置：运动频率
	 */
	 
	public void setYundongpinlv(String yundongpinlv) {
		this.yundongpinlv = yundongpinlv;
	}
	
	/**
	 * 获取：运动频率
	 */
	public String getYundongpinlv() {
		return yundongpinlv;
	}
				
	
	/**
	 * 设置：记录时间
	 */
	 
	public void setJilushijian(Date jilushijian) {
		this.jilushijian = jilushijian;
	}
	
	/**
	 * 获取：记录时间
	 */
	public Date getJilushijian() {
		return jilushijian;
	}
			
}
