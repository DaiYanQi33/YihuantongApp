package com.entity.view;

import com.entity.JiankangdanganEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 健康档案
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2025-11-29 12:08:25
 */
@TableName("jiankangdangan")
public class JiankangdanganView  extends JiankangdanganEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public JiankangdanganView(){
	}
 
 	public JiankangdanganView(JiankangdanganEntity jiankangdanganEntity){
 	try {
			BeanUtils.copyProperties(this, jiankangdanganEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
