package com.entity.view;

import com.entity.PopupremindEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 弹窗提醒
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2025-11-29 12:08:26
 */
@TableName("popupremind")
public class PopupremindView  extends PopupremindEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public PopupremindView(){
	}
 
 	public PopupremindView(PopupremindEntity popupremindEntity){
 	try {
			BeanUtils.copyProperties(this, popupremindEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
