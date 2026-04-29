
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

				<view :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}' class="detail-list-item title">
					<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}' class="lable">姓名：</view>
					<view :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' class="text" >{{detail.xingming}}</view>
				</view>

				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>处方编号：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.chufangbianhao}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>账号：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.zhanghao}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>年龄：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.nianling}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>开具时间：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.kaijushijian}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>处方类型：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.chufangleixing}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>开具机构：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.kaijujigou}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>药品名称：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.yaopinmingcheng}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>药品规格：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.yaopinguige}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>剂型：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.jixing}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>用法用量：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.yongfayongliang}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>药品总量：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.yaopinzongliang}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>药品费用/元：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.yaopinfeiyong}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>医生账号：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.yishengzhanghao}}</view>
				</view>
				<view class="detail-list-item" :style='{"width":"100%","padding":"10rpx 20rpx","margin":"0 0 20rpx 0","background":"#fff","display":"flex","height":"auto"}'>
					<view class="lable" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#4A4A4A","textAlign":"right","width":"auto","lineHeight":"48rpx","fontSize":"32rpx","fontWeight":"400"}'>医生姓名：</view>
					<view class="text" :style='{"padding":"0px","wordBreak":"break-all","margin":"0px","lineHeight":"48rpx","fontSize":"32rpx","color":"rgb(0, 0, 0)"}' >{{detail.yishengxingming}}</view>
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








				<view class="bottom-content bg-white tabbar border shop" :style='{"padding":"0","margin":"40rpx 0 0","borderRadius":"20rpx 20rpx 0px 0px","flexWrap":"wrap","background":"none","display":"flex","width":"100%","justifyContent":"center","height":"auto"}'>

					<button :style='{"border":"2rpx solid #007FCA50","padding":"20rpx 40rpx","outline":"none","margin":"0 20rpx 20rpx 0","alignItems":"center","borderRadius":"8rpx","color":"#007FCA","background":"#007FCA20","display":"flex","width":"auto","justifyContent":"center","height":"auto"}' @tap="onPayTap" v-if="userid&&isAuth('dianzichufang','支付') && detail.ispay!='已支付'"  class="cu-btn bg-brown round shadow-blur">支付</button>
					<button :style='{"border":"2rpx solid #007FCA50","padding":"20rpx 40rpx","outline":"none","margin":"0 20rpx 20rpx 0","alignItems":"center","borderRadius":"8rpx","color":"#007FCA","background":"#007FCA20","display":"flex","width":"auto","justifyContent":"center","height":"auto"}' @tap="onPayTap" v-if="!userid&&isAuthFront('dianzichufang','支付') && detail.ispay!='已支付'"  class="cu-btn bg-brown round shadow-blur">支付</button>
					<button :style='{"border":"2rpx solid #007FCA50","padding":"20rpx 40rpx","outline":"none","margin":"0 20rpx 20rpx 0","alignItems":"center","borderRadius":"8rpx","color":"#007FCA","background":"#007FCA20","display":"flex","width":"auto","justifyContent":"center","height":"auto"}' v-if="!isAuth('dianzichufang','支付') && detail.ispay!='已支付'" class="cu-btn bg-brown round shadow-blur">未支付</button>
					<button :style='{"border":"2rpx solid #007FCA50","padding":"20rpx 40rpx","outline":"none","margin":"0 20rpx 20rpx 0","alignItems":"center","borderRadius":"8rpx","color":"#007FCA","background":"#007FCA20","display":"flex","width":"auto","justifyContent":"center","height":"auto"}' v-if="detail.ispay=='已支付'"  class="cu-btn bg-brown round shadow-blur">已支付</button>
				</view>
			</view>
		</view>
		<view v-if="scrollTop>200" @tap="scrollTopClick" :style='{"boxShadow":"0 8rpx 16rpx rgba(0,0,0,.3)","borderRadius":"50%","textAlign":"center","bottom":"20%","background":"#ff000030","width":"60rpx","lineHeight":"60rpx","position":"fixed","right":"20rpx","height":"60rpx","zIndex":"999"}'>
			<span class="icon iconfont icon-jiantou07" :style='{"color":"#fff"}'></span>
		</view>
	</view>
</mescroll-uni>
</view>
</template>

<script>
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
				count: 0,
				timer: null,
				title:'',
				scrollTop: 0,
			}
		},
		components: {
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
			let crossCleanType = uni.getStorageSync('crossCleanType')
			if(crossCleanType) {
				uni.removeStorageSync('crossCleanType')
				res = await this.$api.info('dianzichufang', this.id);
				let reg=new RegExp('http://localhost:8080/yihuan0uk3zbq2/upload','g')//g代表全部
				this.detail = res.data;
				this.title = this.detail.xingming
			}
			let payType = uni.getStorageSync('payType')
			if(payType){
				uni.removeStorageSync('payType')
				this.mescroll.num = 1
				this.upCallback(this.mescroll)
				this.init();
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
				uni.setStorageSync('paytable','dianzichufang');
				uni.setStorageSync('payObject',this.detail);
				this.$utils.jump('../pay-confirm/pay-confirm?type=1')
			},
			onDetailTap(item) {
				uni.setStorageSync("useridTag",this.userid);
				this.$utils.jump(`./detail?id=${item.id}&userid=`+this.userid)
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
				if(crossOptPay=='是'&&this.detail.ispay!='已支付') {
					this.$utils.msg('请支付完成再操作')
					return
				}
				uni.setStorageSync('crossTable','dianzichufang');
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
				let res = await this.$api.info('dianzichufang', this.id);
				let reg=new RegExp('http://localhost:8080/yihuan0uk3zbq2/upload','g')//g代表全部
				this.detail = res.data;

				this.title = this.detail.xingming




				// 轮播图片
				this.swiperList = this.detail.chufangfengmian ? this.detail.chufangfengmian.split(",") : [];
				



















				if(type==2){
					this.detail.discussnum++
					await this.$api.update('dianzichufang',this.detail)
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
				mescroll.endSuccess(mescroll.size, this.hasNext);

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
	

</style>
