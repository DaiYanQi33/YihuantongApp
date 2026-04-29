
<template>
<view>
<mescroll-uni @init="mescrollInit" :up="upOption" :down="downOption" @down="downCallback" @up="upCallback" @scroll="scrollChange">
	<view class="content">
		<view class="container" :style='{"width":"100%","padding":"20rpx","position":"relative","background":"#FEF9F3","height":"auto"}'>
			<swiper :style='{"width":"100%","background":"#fff","height":"640rpx"}' class="swiper" :indicator-dots='false' :autoplay='false' :circular='false' indicator-active-color='#000000' indicator-color='rgba(0, 0, 0, .3)' :duration='500' :interval='5000' :vertical='false'>
				<swiper-item :style='{"width":"100%","borderRadius":"20rpx","background":"none","height":"640rpx"}' v-for="(swiper,index) in swiperList" :key="index">
					<img :style='{"width":"100%","objectFit":"contain","borderRadius":"20rpx","display":"block","height":"640rpx"}' v-if="swiper.substring(0,4)=='http'" :src="swiper" @tap="imgView(swiper)">
					<img :style='{"width":"100%","objectFit":"contain","borderRadius":"20rpx","display":"block","height":"640rpx"}' v-else :src="baseUrl+swiper" @tap="imgView(baseUrl+swiper)">
				</swiper-item>
			</swiper>
			<view :style='{"padding":"0","margin":"40rpx 0 0","flexWrap":"wrap","background":"none","display":"flex","width":"100%","height":"auto"}' class="detail-content">
				<view :style='{"padding":"20rpx","margin":"0 0 20rpx 0","flexWrap":"wrap","background":"#fff","display":"flex","width":"100%","justifyContent":"space-between","height":"auto"}' class="detail-list-item price">
					<view :style='{"padding":"0 20rpx","margin":"10rpx 0 0 0","borderRadius":"40rpx","background":"#ff6600","display":"flex","height":"50rpx"}' v-if="storeupFlag==1" @click="shoucang">
						<text class="icon iconfont icon-shoucang11" :style='{"margin":"0 4rpx 0 0","lineHeight":"50rpx","fontSize":"32rpx","color":"#fff"}'></text>
						<text :style='{"color":"#fff","lineHeight":"50rpx","fontSize":"30rpx"}'>已收藏</text>
					</view>
					<view :style='{"padding":"0 10rpx 0 0","margin":"10rpx 0 0 0","borderRadius":"26rpx","background":"#219BE8","display":"flex","width":"auto","justifyContent":"space-between","height":"50rpx"}' v-if="storeupFlag==0" @click="shoucang">
						<text class="icon iconfont icon-shoucang11" :style='{"color":"#27357C","alignItems":"center","borderRadius":"100%","background":"#fff","display":"flex","width":"50rpx","fontSize":"32rpx","justifyContent":"center","height":"50rpx"}'></text>
						<text :style='{"margin":"0 10rpx","lineHeight":"50rpx","fontSize":"32rpx","color":"#FFFFFF"}'>收藏</text>
					</view>
				</view>

				<view :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}' class="detail-list-item title">
					<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}' class="lable">医生姓名：</view>
					<view :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' class="text" >{{detail.yishengxingming}}</view>
				</view>

				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>医生账号：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.yishengzhanghao}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>联系方式：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.lianxifangshi}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>科室：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.keshi}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>职称：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.zhicheng}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>专长：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.zhuanzhang}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>坐诊日期：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.zuozhenriqi}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>坐诊时段：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.zuozhenshiduan}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>开始时间：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.kaishishijian}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>结束时间：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.jieshushijian}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>可接诊人数：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.kejiezhenrenshu}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>挂号费（元）：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.guahaofei}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>评论数：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.discussnum}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>评分：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.totalscore}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>收藏数：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.storeupnum}}</view>
				</view>




				<view v-if="userid" class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>审核状态：</view>
					<view v-if="detail.sfsh=='是'" class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}'>通过</view>
					<view v-if="detail.sfsh=='否'" class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}'>不通过</view>
					<view v-if="detail.sfsh=='待审核'" class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}'>待审核</view>
				</view>
				<view v-if="userid" class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>审核回复</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}'>{{detail.shhf}}</view>
				</view>

				<view class="detail-list-item rich" :style='{"margin":"0 0 24rpx 0","borderColor":"#ccc","borderWidth":"0","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"32rpx","fontWeight":"400"}'>个人介绍：</view>
					<view class="rich-text" :style='{"padding":"24rpx 24rpx 24rpx 0","margin":"0","lineHeight":"48rpx","fontSize":"32rpx","color":"#4A4A4A"}'>
						<rich-text :nodes="detail.gerenjieshao"></rich-text>
					</view>
				</view>


				<view class="time-content" :style='{"width":"100%","margin":"20rpx 0 0","height":"auto"}'>
					<view class="comoment-header" :style='{"width":"100%","boxShadow":"0px 2rpx 8rpx 0px #cccccc","background":"#FFFFFF","justifyContent":"space-between","display":"flex","height":"auto"}'>
						<view :style='{"padding":"0 24rpx","lineHeight":"80rpx","fontSize":"28rpx","color":"#333"}'>评论</view>
						<view :style='{"padding":"0 20rpx","margin":"6rpx ","background":"#219BE8","display":"flex"}' @click="onCommentTap" class="btn-comment-content" style="display: flex;align-items: center;">
							<view :style='{"margin":"0 8rpx 0 0","lineHeight":"80rpx","fontSize":"28rpx","color":"#fff"}' class="cuIcon-add"></view>
							<view :style='{"color":"#fff","lineHeight":"80rpx","fontSize":"28rpx"}'>添加评论</view>
						</view>
					</view>
				
					<view :style='{"border":"none","padding":"24rpx","margin":"24rpx 0 0 0","borderRadius":"0","background":"#FFFFFF","width":"100%","position":"relative","height":"auto"}' v-for="(item,index) in commentList" v-bind:key="index" class="cu-item comment-item">
						<view :style='{"boxShadow":"0 8rpx 16rpx rgba(0,0,0,.1)","position":"absolute","right":"20rpx","top":"0","background":"#fff"}' v-if="item.istop">
							<span class="icon iconfont icon-jiantou24" :style='{"color":"#000"}'></span>
						</view>
						<view :style='{"width":"100%","display":"flex","height":"auto"}'>
							<image :style='{"width":"60rpx","margin":"0 8rpx 0 0","borderRadius":"100%","display":"block","height":"60rpx"}' v-if="item.avatarurl" mode="aspectFill" :src="baseUrl+item.avatarurl"></image>
							<view :style='{"color":"#000000","lineHeight":"60rpx","fontSize":"28rpx"}' class="text-grey">{{item.nickname}}</view>
						</view>
						<view :style='{"margin":"8rpx 0","lineHeight":"1.5","fontSize":"28rpx","color":"#000000"}' class="text-gray text-content text-df">
							<rich-text :nodes="item.content"></rich-text>
						</view>
						<view :style='{"margin":"8rpx 0","lineHeight":"1.5","fontSize":"28rpx","color":"#000000"}' class="text-gray text-content text-df">
							<uni-rate disabled :value="item.score" disabled-color="#ffca3e" />
						</view>
						<view :style='{"width":"100%","margin":"16rpx 0 0 0","alignItems":"center","justifyContent":"flex-end","display":"flex","height":"60rpx"}'>
							<view v-if="!comzanChange(item)&&!comcaiChange(item)" :style='{"alignItems":"center","borderRadius":"30rpx 0px 0px 30rpx","color":"#fff","display":"flex","width":"160rpx","justifyContent":"center","height":"60rpx"}' @click="comzanClick(item)">
								<span class="icon iconfont icon-zan07" :style='{"color":"#219BE8","fontSize":"28rpx"}'></span>
								<span :style='{"fontSize":"28rpx","display":"none"}'>赞</span>
								<span :style='{"color":"#219BE8","fontSize":"28rpx"}'>({{item.thumbsupnum}})</span>
							</view>
							<view v-if="comzanChange(item)" :style='{"alignItems":"center","borderRadius":"30rpx 0px 0px 30rpx","color":"#fff","background":"none","display":"flex","width":"160rpx","justifyContent":"center","height":"60rpx"}' @click="comzanClick(item)">
								<span class="icon iconfont icon-zan10" :style='{"color":"#219BE8","fontSize":"28rpx"}'></span>
								<span :style='{"fontSize":"28rpx","display":"none"}'>已赞</span>
								<span :style='{"color":"#219BE8","fontSize":"28rpx"}'>({{item.thumbsupnum}})</span>
							</view>
							<view v-if="!comzanChange(item)&&!comcaiChange(item)" :style='{"alignItems":"center","borderRadius":"0px 30rpx 30rpx 0px","background":"none","display":"flex","width":"160rpx","justifyContent":"center","height":"60rpx"}' @click="comcaiClick(item)">
								<span class="icon iconfont icon-cai01" :style='{"color":"#9DA9B8","fontSize":"28rpx"}'></span>
								<span :style='{"fontSize":"28rpx","display":"none"}'>踩</span>
								<span :style='{"color":"#9DA9B8","fontSize":"28rpx"}'>({{item.crazilynum}})</span>
							</view>
							<view v-if="comcaiChange(item)" :style='{"alignItems":"center","borderRadius":"0px 30rpx 30rpx 0px","background":"none","display":"flex","width":"160rpx","justifyContent":"center","height":"60rpx"}' @click="comcaiClick(item)">
								<span class="icon iconfont icon-cai16" :style='{"color":"#9DA9B8","fontSize":"28rpx"}'></span>
								<span :style='{"color":"#000","fontSize":"28rpx","display":"none"}'>已踩</span>
								<span :style='{"color":"#9DA9B8","fontSize":"28rpx"}'>({{item.crazilynum}})</span>
							</view>
						</view>
						<view :style='{"color":"#858585","lineHeight":"24rpx","fontSize":"24rpx"}' class="margin-top-sm text-gray text-df">{{item.addtime}}</view>
						<view v-if="item.reply" :style='{"margin":"8rpx 0","lineHeight":"1.5","fontSize":"28rpx","color":"#000000"}' class="text-gray text-content text-df">
							回复:<rich-text :nodes="item.reply"></rich-text>
						</view>
						<view style="display: flex;display: flex;justify-content: flex-end;padding: 6rpx 0;" v-if="user&&user.id==item.userid">
							<view style="color: #999;font-size: 16rpx;" @click="delClick(item.id)">删除</view>
						</view>
					</view>
				</view>

				<view class="bottom-content bg-white tabbar border shop" :style='{"padding":"0","margin":"40rpx 0 0","borderRadius":"20rpx 20rpx 0px 0px","flexWrap":"wrap","background":"none","display":"flex","width":"100%","justifyContent":"center","height":"auto"}'>

					<button :style='{"border":"2rpx solid #C66EFC50","padding":"20rpx 40rpx","outline":"none","margin":"0 20rpx 20rpx 0","alignItems":"center","borderRadius":"10rpx","color":"#C66EFC","background":"#EDCFFF50","display":"flex","width":"auto","justifyContent":"center","height":"auto"}' v-if="userid&&isAuth('paibanxinxi','预约')" @tap="onAcrossTap('zaixianyuyue','是','','','')" class="cu-btn bg-brown round shadow-blur" >预约</button>
					<button :style='{"border":"2rpx solid #C66EFC50","padding":"20rpx 40rpx","outline":"none","margin":"0 20rpx 20rpx 0","alignItems":"center","borderRadius":"10rpx","color":"#C66EFC","background":"#EDCFFF50","display":"flex","width":"auto","justifyContent":"center","height":"auto"}' v-if="!userid&&isAuthFront('paibanxinxi','预约')" @tap="onAcrossTap('zaixianyuyue','是','','','')" class="cu-btn bg-brown round shadow-blur" >预约</button>
					<button :style='{"border":"2rpx solid #219BE850","padding":"20rpx 40rpx","outline":"none","margin":"0 20rpx 20rpx 0","alignItems":"center","borderRadius":"10rpx","color":"#219BE8","background":"#F2F9FF","display":"flex","width":"auto","justifyContent":"center","height":"auto"}' v-if="userid&&isAuth('paibanxinxi','审核')" @tap="onSHTap">审核</button>
					<button :style='{"border":"2rpx solid #219BE850","padding":"20rpx 40rpx","outline":"none","margin":"0 20rpx 20rpx 0","alignItems":"center","borderRadius":"10rpx","color":"#219BE8","background":"#F2F9FF","display":"flex","width":"auto","justifyContent":"center","height":"auto"}' v-if="!userid&&isAuthFront('paibanxinxi','审核')" @tap="onSHTap">审核</button>
					<button :style='{"border":"2rpx solid #219BE850","padding":"20rpx 40rpx","outline":"none","margin":"0 20rpx 20rpx 0","alignItems":"center","borderRadius":"10rpx","color":"#219BE8","background":"#F2F9FF","display":"flex","width":"auto","justifyContent":"center","height":"auto"}' v-if="userid&&isAuth('paibanxinxi','私聊')" @tap="chatClick">联系TA</button>
					<button :style='{"border":"2rpx solid #219BE850","padding":"20rpx 40rpx","outline":"none","margin":"0 20rpx 20rpx 0","alignItems":"center","borderRadius":"10rpx","color":"#219BE8","background":"#F2F9FF","display":"flex","width":"auto","justifyContent":"center","height":"auto"}' v-if="!userid&&isAuthFront('paibanxinxi','私聊')" @tap="chatClick">联系TA</button>
				</view>
			</view>
		</view>
		<!-- 确认完成弹窗 -->
		<uni-popup class="popup-content" ref="popup" type="center">
			<form class="popup-form" style="background: #fff;width: 300px;display: block;border-radius: 10px;padding: 20px;text-align: center;">
				<view class=" margin-top" style="border: 1px solid #666;line-height: 30px;border-radius: 5px;margin-bottom: 10px">
					<picker @change="sfshChange" :value="sfshIndex" :range="sfshOptions">
						<view class="uni-input">{{detail.sfsh?detail.sfsh:'选择审核结果'}}</view>
					</picker>
				</view>
				<view class="" style="border: 1px solid #666;border-radius: 5px;margin-bottom: 10px;text-align: left;padding: 10px">
					<!-- <view class="title">审核回复</view> -->
					<textarea style="width: 200px;" v-model="detail.shhf" placeholder="审核回复"></textarea>
					<!-- <input v-model="douyinId" placeholder="审核回复" name="input"></input> -->
				</view>
				<view class="btn-content">
					<button style="margin: 0 10px" @tap="onCloseWinTap" class="cu-btn bg-cyan">取消</button>
					<button style="margin: 0 10px" @tap="onFinishTap" class="cu-btn bg-red">确认</button>
				</view>
			</form>
		</uni-popup>
		<view v-if="scrollTop>200" @tap="scrollTopClick" :style='{"boxShadow":"0 8rpx 16rpx rgba(0,0,0,.3)","borderRadius":"50%","textAlign":"center","bottom":"20%","background":"#ff000030","width":"60rpx","lineHeight":"60rpx","position":"fixed","right":"20rpx","height":"60rpx","zIndex":"999"}'>
			<span class="icon iconfont icon-jiantou07" :style='{"color":"#fff"}'></span>
		</view>
	</view>
</mescroll-uni>
	<uni-popup class="popup-content" ref="chatPopup" type="bottom" :maskClick="true" @change="clearChat">
		<view class="popup-chat">
			<scroll-view :scrollTop="scrollTop2" scroll-y="true" style="background: #eee;">
				<view class="chat-content" id="chat-content">
					<view v-bind:key="item.id" v-for="item in chatList">
						<div v-if="item.addtime" style="width: 100%;text-align: center;font-size: 10px;color: #666;">{{timeFormat(item.addtime)}}</div>
						<view v-if="item.uid==user.id" class="right-content">
							<view v-if="item.format==1" class="text-content">{{item.content}}</view>
							<img v-else-if="item.format==2" :src="item.content?baseUrl + item.content:''" @click="preViewImg(baseUrl + item.content)"
								style="width: 100px;height: 100px;object-fit: cover;" />
							<video :src="baseUrl + item.content" v-else-if="item.format==3" style="width: 150px;" controls></video>
							<img :src="mpic?baseUrl + mpic:''" alt=""
								style="width: 40px;border-radius: 50%;height: 40px;margin: 0 0 0 10px;object-fit: cover;" />
						</view>
						<view v-else class="left-content">
							<img :src="fpic?baseUrl + fpic:''" alt=""
								style="width: 40px;border-radius: 50%;height: 40px;margin: 0 10px 0 0;object-fit: cover;" />
							<view v-if="item.format==1" class="text-content">{{item.content}}</view>
							<img v-else-if="item.format==2" :src="item.content?baseUrl + item.content:''" @click="preViewImg(baseUrl + item.content)"
								style="width: 100px;height: 100px;object-fit: cover;" />
							<video :src="baseUrl + item.content" v-else-if="item.format==3" style="width: 150px;" controls></video>
						</view>
						<view class="clear-float"></view>
					</view>
				</view>
			</scroll-view>
			<view style="">
				<input v-model="chatForm.content" placeholder="请输入内容" confirm-type="send" @confirm="addChat"
					style="width: calc(100% - 20px);font-size: 14px;background: #eee;margin: 0 10px 10px;padding: 0 10px;">
				</input>
				<view style="display: flex;justify-content: space-around;">
					<button @click="addChat" style="width: auto;padding: 0 10px;background: #29A19C;font-size: 14px;border: none;color: #fff;">发送</button>
					<button @click="uploadSuccess" style="width: auto;padding: 0 10px;background: #0BB2C7;font-size: 14px;border: none;color: #fff;">上传图片</button>
					<button @click="uploadSuccess2" style="width: auto;padding: 0 10px;background: #0BB2C7;font-size: 14px;border: none;color: #fff;">上传视频</button>
					<button v-if="showSaveType" @click="saveGood" style="width: auto;padding: 0 10px;background: #eebebf;font-size: 14px;border: none;color: #fff;">详情图发送</button>
				</view>
				
			</view>
		</view>
	</uni-popup>
</view>
</template>

<script>
	import uniRate from "@/components/uni-rate/uni-rate.vue";
	import timeMethod from '@/utils/timeMethod'
	export default {
		data() {
			return {
				btnColor: ['#409eff','#67c23a','#909399','#e6a23c','#f56c6c','#356c6c','#351c6c','#f093a9','#a7c23a','#104eff','#10441f','#a21233','#503319'],
				id: '',
				userid: '',
				detail: {},
				swiperList: [],
				commentList: [],
				mescroll: null, //mescroll实例对象
				downOption: {
					auto: false //是否在初始化后,自动执行下拉回调callback; 默认true
				},
				upOption: {
					noMoreSize: 3, //如果列表已无数据,可设置列表的总数量要大于半页才显示无更多数据;避免列表数据过少(比如只有一条数据),显示无更多数据会不好看; 默认5
					textNoMore: '~ 没有更多了 ~',
					onScroll: true,
					toTop: false
				},
				hasNext: true,
				user: {},
				sfshIndex: -1,
				sfshOptions: ['待审核','通过','不通过'],
				storeupFlag: 0,
				count: 0,
				timer: null,
				title:'',
				chatList: [],
				scrollTop2: 0,
				chatForm: {
					content: ''
				},
				fpic: '',
				fname: '',
				fid: '',
				mpic: uni.getStorageSync('frontHeadportrait'),
				showSaveType: true,
				scrollTop: 0,
			}
		},
		components: {
			uniRate,
		},
		computed: {
			baseUrl() {
				return this.$base.url;
			},
			username() {
				return uni.getStorageSync("nickname")
			},
		},
		async onLoad(options) {
			// #ifdef APP-PLUS
			let page = getCurrentPages()
			this.href = this.baseUrl + 'front/h5/#/' + page[page.length - 1].route
			// #endif
			let table = uni.getStorageSync("nowTable");
			// 获取用户信息
			let res = await this.$api.session(table);
			this.user = res.data;
			this.id = options.id;
			if(options.userid) {
				this.userid = options.userid;
			}
			// 渲染数据
			this.init();
			this.hasNext = true
			// 重新加载数据
			if (this.mescroll) this.mescroll.resetUpScroll()
		},
		// #ifdef MP-WEIXIN
		onShareAppMessage(){
			var obj = {
				title: this.title,
				imageUrl: this.swiperList[0]?this.baseUrl + this.swiperList[0]: ''
			}
			return obj
		},
		// #endif
		onUnload() {
			if(this.timer) {
				clearInterval(this.timer);
			}
		},
		async onShow(options) {
			let table = uni.getStorageSync("nowTable");
			// 获取用户信息
			let res = await this.$api.session(table);
			this.user = res.data;
			this.btnColor = this.btnColor.sort(()=> {
				return (0.5-Math.random());
			});
			this.getStoreup();
			let cleanType = uni.getStorageSync('discusspaibanxinxiCleanType')
			if(cleanType){
				uni.removeStorageSync('discusspaibanxinxiCleanType')
				this.mescroll.num = 1
				this.upCallback(this.mescroll)
				this.init(2);
			}
			let crossCleanType = uni.getStorageSync('crossCleanType')
			if(crossCleanType) {
				uni.removeStorageSync('crossCleanType')
				res = await this.$api.info('paibanxinxi', this.id);
				let reg=new RegExp('http://localhost:8080/yihuan0uk3zbq2/upload','g')//g代表全部
				if(res.data.gerenjieshao){
					res.data.gerenjieshao = res.data.gerenjieshao.replace(reg, this.$base.url + 'upload');
				}
				this.detail = res.data;
				this.title = this.detail.yishengxingming
			}
		},
		destroyed: function() {
			//window.clearInterval(this.inter);
		},
		methods: {
			scrollChange(e){
				this.scrollTop = e.scrollTop
			},
			scrollTopClick(){
				uni.pageScrollTo({
					scrollTop: 0
				})
			},
			imgView(url){
				let arr = []
				for(let x in this.swiperList){
					arr.push(this.swiperList[x].substr(0,4)=='http'?this.swiperList[x]:this.baseUrl + this.swiperList[x])
				}
				uni.previewImage({
					current: url,
					urls: arr
				})
			},
			// 拨打电话
			callClick(row){
				uni.makePhoneCall({
					phoneNumber: row
				})
			},
			// 支付
			onPayTap(){
				let that = this
				if(!this.user){
					this.$utils.msg("请先登录")
					setTimeout(()=>{
						that.$utils.jump('../login/login')
					},1500)
					return false
				}
				if(this.detail.sfsh!='是') {
					this.$utils.msg("请审核通过后再操作");
					return
				}
				uni.setStorageSync('paytable','paibanxinxi');
				uni.setStorageSync('payObject',this.detail);
				this.$utils.jump('../pay-confirm/pay-confirm?type=1')
			},
			onDetailTap(item) {
				uni.setStorageSync("useridTag",this.userid);
				this.$utils.jump(`./detail?id=${item.id}&userid=`+this.userid)
			},
			// 收藏
			async getStoreup() {
				if(!this.user){
					return false
				}
				let params = {
					page: 1,
					limit: 1,
					refid : this.id,
					tablename : 'paibanxinxi',
					userid: this.user.id,
					type: '1',
				}
				let res = await this.$api.list(`storeup`, params);
				this.storeupFlag = res.data.list.length;
			},
			async shoucang(){
				let that = this
				if(!this.user){
					this.$utils.msg("请先登录")
					setTimeout(()=>{
						that.$utils.jump('../login/login')
					},1500)
					return false
				}
				let _this = this;
				let params = {
					page: 1,
					limit: 1,
					refid : _this.detail.id,
					tablename : 'paibanxinxi',
					userid: _this.user.id,
					type: '1',
				}
				let res = await _this.$api.list(`storeup`, params);
				if (res.data.list.length == 1) {
					let storeupId = res.data.list[0].id;
					uni.showModal({
						title: '提示',
						content: '是否取消',
						success: async function(res) {
							if (res.confirm) {
								_this.detail.storeupnum--
								await _this.$api.update('paibanxinxi',_this.detail)
								await _this.$api.del('storeup', JSON.stringify([storeupId]));
								_this.$utils.msg('取消成功');
								_this.getStoreup();
							}
						}
					});
					return;
				}
				uni.showModal({
					title: '提示',
					content: '是否收藏',
					success: async function(res) {
						if (res.confirm) {
							await _this.$api.add('storeup', {
								userid: _this.user.id,
								name: _this.detail.yishengxingming,
								picture: _this.swiperList[0],
								refid: _this.detail.id,
								tablename: 'paibanxinxi',
								type: '1'
							});
							_this.detail.storeupnum++
							await _this.$api.update('paibanxinxi',_this.detail)
							_this.$utils.msg('收藏成功');
							_this.getStoreup();
						}
					}
				});
			},
			// 跨表
			async onAcrossTap(tableName,crossOptAudit,crossOptPay,statusColumnName,tips,statusColumnValue,type=1){
				let that = this
				if(!this.user){
					this.$utils.msg("请先登录")
					setTimeout(()=>{
						that.$utils.jump('../login/login')
					},1500)
					return false
				}
				if(crossOptAudit=='是'&&this.detail.sfsh!='是') {
					this.$utils.msg("请审核通过后再操作");
					return
				}
				uni.setStorageSync('crossTable','paibanxinxi');
				uni.setStorageSync(`crossObj`, this.detail);
				uni.setStorageSync(`statusColumnName`, statusColumnName);
				uni.setStorageSync(`statusColumnValue`, statusColumnValue);
				uni.setStorageSync(`tips`, tips);
				if(statusColumnName!=''&&!statusColumnName.startsWith("[")) {
					var obj = uni.getStorageSync('crossObj');
					for (var o in obj){
						if(o==statusColumnName && obj[o]==statusColumnValue){
							this.$utils.msg(tips);
							return
						}
					}
				}
				this.$utils.jump(`../${tableName}/add-or-update?cross=true`);
			},
			// 获取详情
			async init(type=1){
				if(this.timer) {
					clearInterval(this.timer);
				}
				let res = await this.$api.info('paibanxinxi', this.id);
				if (res.data.touxiang) {
					this.fpic = res.data.touxiang.split(',')[0]
				} else if (res.data.headportrait) {
					this.fpic = res.data.headportrait.split(',')[0]
				}
				let reg=new RegExp('http://localhost:8080/yihuan0uk3zbq2/upload','g')//g代表全部
				if(res.data.gerenjieshao){
					res.data.gerenjieshao = res.data.gerenjieshao.replace(reg, this.$base.url + 'upload').replace(/<img/g,'<img style="width: 100%;"');
				}
				this.detail = res.data;

				this.title = this.detail.yishengxingming






				// 轮播图片
				this.swiperList = this.detail.touxiang ? this.detail.touxiang.split(",") : [];
				








				//修改富文本的图片样式
				if(this.detail.gerenjieshao) {
					this.detail.gerenjieshao = this.detail.gerenjieshao.replace(/img src/gi,"img style=\"width:100%;\" src");
				}
				





				if(type==2){
					this.detail.discussnum++
					await this.$api.update('paibanxinxi',this.detail)
				}
			},
			// mescroll组件初始化的回调,可获取到mescroll对象
			mescrollInit(mescroll) {
				this.mescroll = mescroll;
			},

			/*下拉刷新的回调 */
			downCallback(mescroll) {
				this.hasNext = true
				mescroll.resetUpScroll()
			},

			/*上拉加载的回调: mescroll携带page的参数, 其中num:当前页 从1开始, size:每页数据条数,默认10 */
			async upCallback(mescroll) {
				if(uni.getStorageSync("appUserid")){
					let res = await this.$api.list('discusspaibanxinxi', {
						page: mescroll.num,
						limit: 10,
						refid: Number(this.id),
						sort: 'istop',
						order: 'desc',
					});
					// 如果是第一页数据置空
					if (mescroll.num == 1) this.commentList = [];
					for(let x in res.data.list){
						if(res.data.list[x].content){
							res.data.list[x].content = res.data.list[x].content.replace(/img src/gi,"img style=\"width:100%;\" src")
						}
					}
					this.commentList = this.commentList.concat(res.data.list);
					if (res.data.list.length == 0) this.hasNext = false;
				}
				mescroll.endSuccess(mescroll.size, this.hasNext);

			},
			comzanChange(row){
				if(row.tuserids){
					let arr = String(row.tuserids).split(',')
					for(let x in arr){
						if(arr[x] == this.user.id){
							return true
						}
					}
				}
				return false
			},
			async comzanClick(row){
				if(!this.user){
					return false
				}
				if(!this.comzanChange(row)){
					row.thumbsupnum++
					if(row.tuserids){
						row.tuserids = row.tuserids + ',' + this.user.id
					}else {
						row.tuserids = this.user.id
					}
					await this.$api.update('discusspaibanxinxi',row)
					this.$utils.msg('点赞成功');
				}else {
					row.thumbsupnum--
					let arr = String(row.tuserids).split(',')
					for(let x in arr){
						if(arr[x] == this.user.id){
							arr.splice(x,1)
						}
					}
					row.tuserids = arr.join(',')
					await this.$api.update('discusspaibanxinxi',row)
					this.$utils.msg('取消成功');
				}
				this.$forceUpdate()
			},
			comcaiChange(row){
				if(row.cuserids){
					let arr = String(row.cuserids).split(',')
					for(let x in arr){
						if(arr[x] == this.user.id){
							return true
						}
					}
				}
				return false
			},
			async comcaiClick(row){
				if(!this.user){
					return false
				}
				if(!this.comcaiChange(row)){
					row.crazilynum++
					if(row.cuserids){
						row.cuserids = row.cuserids + ',' + this.user.id
					}else {
						row.cuserids = this.user.id
					}
					await this.$api.update('discusspaibanxinxi',row)
					this.$utils.msg('点踩成功');
				}else {
					row.crazilynum--
					let arr = String(row.cuserids).split(',')
					for(let x in arr){
						if(arr[x] == this.user.id){
							arr.splice(x,1)
						}
					}
					row.cuserids = arr.join(',')
					await this.$api.update('discusspaibanxinxi',row)
					this.$utils.msg('取消成功');
				}
				this.$forceUpdate()
			},



			onChatTap() {
				this.$utils.jump('../chat/chat')
			},
			// 下载
			download(url ){
				if(!url){
					return false
				}
				let _this = this;
				url=_this.$base.url +  url;
				uni.downloadFile({
					url: url,
					success: (res) => {
						if (res.statusCode === 200) {
							_this.$utils.msg('下载成功');
							// #ifdef H5
							 window.open(url);
							// #endif
							// #ifndef H5
							uni.saveFile({
								tempFilePath: res.tempFilePath, //临时路径
								success: function(obj) {
									uni.showToast({
										icon: 'success',
										mask: true,
										title: '下载成功' , 
										duration: 2000,
									});
									setTimeout(() => {
										console.log('obj.savedFilePath',obj.savedFilePath);
										var filePath = obj.savedFilePath;
										uni.openDocument({ //新开页面打开文档，支持格式：doc, xls, ppt, pdf, docx, xlsx, pptx。
											filePath: filePath,
											showMenu: true,
											success: function(res) {
												console.log('打开文档成功');
											}
										});
									}, 2000)
								}
							});
							// #endif
						}
					}
				});
			},
			//
			onCartTabTap() {
				this.$utils.tab('../shop-cart/shop-cart')
			},
			// 添加评论
			async onCommentTap() {
				let that = this
				if(!this.user){
					this.$utils.msg("请先登录")
					setTimeout(()=>{
						that.$utils.jump('../login/login')
					},1500)
					return false
				}
				let res = {}
				let obj = {
					page: 1,
					limit: 1,
					refid: this.id,
					userid: uni.getStorageSync('appUserid')
				}
				res = await this.$api.page('discusspaibanxinxi',obj)
				if(res.data.list.length){
					this.$utils.msg('每个人只能评论一次');
					return;
				}
				this.$utils.jump(`../discusspaibanxinxi/add-or-update?refid=${this.id}` )
			},
			delClick(id){
				let that = this
				uni.showModal({
					title: '提示',
					content: '是否删除此评论？',
					async success(res) {
						if(res.confirm){
							await that.$api.del('discusspaibanxinxi',JSON.stringify([id]))
							that.$utils.msg('删除成功')
							that.detail.discussnum--
							await that.$api.update('paibanxinxi',that.detail)
							setTimeout(()=>{
								that.upCallback(that.mescroll)
							},1500)
						}
					}
				})
			},
			onSHTap() {
				if(this.detail.sfsh=='是'||this.detail.sfsh=='否') {
					this.$utils.msg('已审核完成');
					return;
				}
				this.$refs.popup.open()
			},
			// 完成审核
			async onFinishTap() {
				if(!this.detail.sfsh){
					this.$utils.msg('请选择审核状态');
					return
				}
				if(!this.detail.shhf){
					this.$utils.msg('请填写审核回复');
					return
				}
				if(this.detail.sfsh=="通过"){
					this.detail.sfsh = '是'
				}
				if(this.detail.sfsh=="不通过"){
					this.detail.sfsh = '否'
				}
				if(this.detail.sfsh=="待审核"){
					this.detail.sfsh = '待审核'
				}
				await this.$api.update('paibanxinxi', this.detail);
				if(this.detail.sfsh!="待审核"){
					let rs = await this.$api.query('yisheng',{
						yishengzhanghao: this.detail.yishengzhanghao
					})
					if(rs.data.email) {
						await this.$api.getPublic('yisheng/sendemail/content',{
							email: rs.data.email,
							title: '排班信息',
							content: `你提交的“排班信息”申请${this.detail.sfsh=='是'?'审核通过':'审核不通过'}`,
						})
					}
					await this.$api.add('popupremind',{
						userid: rs.data.id,
						title: '排班信息',
						type: '个人',
						brief: this.detail.sfsh=='是'?'审核通过':'审核不通过',
						content: `你提交的“排班信息”申请${this.detail.sfsh=='是'?'审核通过':'审核不通过'}`,
						remindtime: this.$utils.getCurDateTime(),
					})
				}
				this.$utils.msg('审核成功');
				this.$refs.popup.close();
			},
			// 关闭窗口
			onCloseWinTap() {
				this.$refs.popup.close()
			},
			sfshChange(e){
				this.sfshIndex = e.target.value
				this.detail.sfsh = this.sfshOptions[this.sfshIndex]
				this.$forceUpdate()
			},
			
			async chatClick() {
				let that = this
				if(!this.user){
					this.$utils.msg("请先登录")
					setTimeout(()=>{
						that.$utils.jump('../login/login')
					},1500)
					return false
				}
				let user = uni.getStorageSync("appUserid")?JSON.parse(uni.getStorageSync('userSession')):{}
				if(this.detail.yishengzhanghao == user.yishengzhanghao){
					this.$utils.msg('不能给自己发信息！');
					return false
				}
				let res = await this.$api.query('yisheng',{
					yishengzhanghao: this.detail.yishengzhanghao
				})
				this.fid = res.data.id
				this.fname = res.data.yishengzhanghao
				if (res.data.touxiang) {
					this.fpic = res.data.touxiang.split(',')[0]
				} else if (res.data.headportrait) {
					this.fpic = res.data.headportrait.split(',')[0]
				}
				this.getChatList()
				uni.connectSocket({
					url: 'ws' + this.$base.url.split('http')[1] + '/ws?user_id=' + uni.getStorageSync("appUserid") + '&to_id=' + this.fid
				})
				uni.onSocketMessage((res)=> {
					this.getChatList()
				})
				this.$refs.chatPopup.open()
			},
			async saveGood(){
				this.showSaveType = false
				let _this = this;
				let res = await _this.$api.page('friend', {
					uid: _this.user.id,
					fid: _this.fid,
				})
				if(!res.data.list.length){
					await _this.$api.add('friend',{
						uid: _this.user.id,
						fid: _this.fid,
						name: _this.fname,
						picture: _this.fpic,
						type: 2,
						tablename:  'yisheng' ,
					})
					await _this.$api.add('friend',{
						fid: _this.user.id,
						uid: _this.fid,
						name: uni.getStorageSync("nickname"),
						picture: _this.mpic,
						type: 2,
						tablename: uni.getStorageSync("nowTable")
					})
				}
				await _this.$api.add('chatmessage',{
					uid: _this.user.id,
					fid: _this.fid,
					content: _this.swiperList[0],
					format: 2
				})
				_this.chatForm = {
					content: ''
				}
				uni.sendSocketMessage({
					data: _this.swiperList[0]
				})
				_this.getChatList()
			},
			formatMessages(messages) {
				let lastTime = null;
				messages.forEach((message, index) => {
					const currentTime = new Date(message.addtime).getTime();
					if (lastTime !== null) {
						const timeDiff = (currentTime - lastTime) / 1000 / 60; // 转换为分钟
						if (timeDiff < 3) {
							message.addtime = ''; // 如果小于3分钟，不显示时间
						}
					}
					lastTime = currentTime;
				});
				return messages;
			},
			timeFormat(time) {
				const Time = timeMethod.getTime(time).split("T");
				//当前消息日期属于周
				const week = timeMethod.getDateToWeek(time);
				//当前日期0时
				const nti = timeMethod.setTimeZero(timeMethod.getNowTime());
				//消息日期当天0时
				const mnti = timeMethod.setTimeZero(timeMethod.getTime(time));
				//计算日期差值
				const diffDate = timeMethod.calculateTime(nti, mnti);
				//本周一日期0时 （后面+1是去除当天时间）
				const fwnti = timeMethod.setTimeZero(timeMethod.countDateStr(-timeMethod.getDateToWeek(timeMethod
					.getNowTime()).weekID + 1));
				//计算周日期差值
				const diffWeek = timeMethod.calculateTime(mnti, fwnti);
			
				if (diffDate === 0) { //消息发送日期减去当天日期如果等于0则是当天时间
					return Time[1].slice(0, 5);
				} else if (diffDate < 172800000) { //当前日期减去消息发送日期小于2天（172800000ms）则是昨天-  一天最大差值前天凌晨00:00:00到今天晚上23:59:59
					return "昨天 " + Time[1].slice(0, 5);
				} else if (diffWeek >= 0) { //消息日期减去本周一日期大于0则是本周
					return week.weekName;
				} else { //其他时间则是日期
					return Time[0].slice(5, 10);
				}
			},
			async getChatList() {
				this.scrollTop2 = 0
				let res = await this.$api.mlist('chatmessage',{
					page: 1,
					limit: 1000,
					uid: this.user.id,
					fid: this.fid
				})
				this.chatList = this.formatMessages(res.data.list)
				setTimeout(() => {
					this.scrollTop2 = 1000000
				}, 100)
				
			},
			clearChat(e) {
				if(!e.show){
					uni.closeSocket()
				}
			},
			preViewImg(img){
				uni.previewImage({
					urls: [img],
					current:img
				})
			},
			async uploadSuccess() {
				let _this = this;
				await this.$api.upload(async function(obj) {
					let res = await _this.$api.page('friend', {
						uid: _this.user.id,
						fid: _this.fid,
					})
					if(!res.data.list.length){
						await _this.$api.add('friend',{
							uid: _this.user.id,
							fid: _this.fid,
							name: _this.fname,
							picture: _this.fpic,
							type: 2,
							tablename:  'yisheng' ,
						})
						await _this.$api.add('friend',{
							fid: _this.user.id,
							uid: _this.fid,
							name: uni.getStorageSync("nickname"),
							picture: _this.mpic,
							type: 2,
							tablename: uni.getStorageSync("nowTable")
						})
					}
					await _this.$api.add('chatmessage',{
						uid: _this.user.id,
						fid: _this.fid,
						content: 'upload/' + obj.file,
						format: 2
					})
					_this.chatForm = {
						content: ''
					}
					uni.sendSocketMessage({
						data: 'upload/' + obj.file
					})
					_this.getChatList()
				})
			},
			async uploadSuccess2() {
				let _this = this;
				await this.$api.uploadMedia(async function(obj) {
					let res = await _this.$api.page('friend', {
						uid: _this.user.id,
						fid: _this.fid,
					})
					if(!res.data.list.length){
						await _this.$api.add('friend',{
							uid: _this.user.id,
							fid: _this.fid,
							name: _this.fname,
							picture: _this.fpic,
							type: 2,
							tablename:  'yisheng' ,
						})
						await _this.$api.add('friend',{
							fid: _this.user.id,
							uid: _this.fid,
							name: uni.getStorageSync("nickname"),
							picture: _this.mpic,
							type: 2,
							tablename: uni.getStorageSync("nowTable")
						})
					}
					await _this.$api.add('chatmessage',{
						uid: _this.user.id,
						fid: _this.fid,
						content: 'upload/' + obj.file,
						format: 3
					})
					_this.chatForm = {
						content: ''
					}
					uni.sendSocketMessage({
						data: 'upload/' + obj.file
					})
					_this.getChatList()
				})
			},
			async addChat() {
				let res = await this.$api.page('friend', {
					uid: this.user.id,
					fid: this.fid,
				})
				if(!res.data.list.length){
					await this.$api.add('friend',{
						uid: this.user.id,
						fid: this.fid,
						name: this.fname,
						picture: this.fpic,
						type: 2,
						tablename:  'yisheng' ,
					})
					await this.$api.add('friend',{
						fid: this.user.id,
						uid: this.fid,
						name: uni.getStorageSync("nickname"),
						picture: this.mpic,
						type: 2,
						tablename: uni.getStorageSync("nowTable")
					})
				}
				await this.$api.add('chatmessage',{
					uid: this.user.id,
					fid: this.fid,
					content: this.chatForm.content,
					format: 1
				})
				uni.sendSocketMessage({
					data: this.chatForm.content
				})
				this.chatForm = {
					content: ''
				}
				this.getChatList()
			},

		}
	}
</script>

<style lang="scss">
	page {
	  --animate-duration: 1s;
	  --animate-delay: 1s;
	  --animate-repeat: 1;
	}
	
	.content {
		min-height: calc(100vh - 44px);
		box-sizing: border-box;
	}
	
	.seat-list {
		display: flex;
		align-items: center;
		flex-wrap: wrap;
		background: #FFFFFF;
		margin: 20upx;
		border-radius: 20upx;
		padding: 20upx;
		font-size: 30upx;
		.seat-item {
			width: 33.33%;
			display: flex;
			align-items: center;
			flex-direction: column;
			margin-bottom: 20upx;
	
			.seat-icon {
				width: 50upx;
				height: 50upx;
				margin-bottom: 10upx;
			}
		}
	}
	
	audio {
		display: flex;
		flex-direction: column;
	}
	
	.audio .uni-audio-default {
		width: inherit !important;
	}
	

	.popup-chat{
		 background: #fff;
		 padding-bottom: 40px;
		 .chat-content {
			padding-bottom: 20px;
			width: 100%;
			margin-bottom: 10px;
			max-height: 400px;
			height: 400px;
			border: 1px solid #eeeeee;
			display: flex;
			flex-direction: column;
			
		 
			.left-content {
				float: left;
				margin-bottom: 10px;
				padding: 10px;
				max-width: 80%;
				display: flex;
				align-items: center;
				.text-content{
					background: #e5ffff;
					padding: 8px 12px;
					border-radius: 5px;
				}
			}
					 
			.right-content {
				float: right;
				margin-bottom: 10px;
				padding: 10px;
				max-width: 80%;
				display: flex;
				align-items: center;
				.text-content{
					background: #fff;
					padding: 8px 12px;
					border-radius: 5px;
				}
			}
		 }
	}
</style>
