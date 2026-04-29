  <template>
	<mescroll-uni @init="mescrollInit" :up="upOption" :down="downOption" @down="downCallback" @up="upCallback" @scroll="scrollChange">
		<view class="content">
			<view :style='{"minHeight":"100vh","width":"100%","padding":"0 0 180rpx","position":"relative","background":"#FEF9F3","height":"auto"}'>
				<view class="cu-bar bg-white search" :style='{"width":"calc(100% - 0px)","padding":"20rpx ","position":"relative","background":"none","display":"flex","height":"auto"}'>
					<view v-if="queryChange(['管理员'])" :style='{"margin":"0","flex":"1","position":"relative"}' class="search-form round">
						<text class="icon iconfont icon-fangdajing07" :style='{"color":"rgb(153, 153, 153)","left":"0px","textAlign":"center","width":"80rpx","fontSize":"40rpx","lineHeight":"80rpx","position":"absolute","right":"0px"}'></text>
						<input placeholder-style="color: #333" :style='{"border":"0px solid #27357C","padding":"12rpx 20rpx 12rpx 80rpx","boxShadow":"inset 0px 2rpx 8rpx 0px #00000040","color":"#333","borderRadius":"0","background":"#FFFFFF","width":"100%","lineHeight":"56rpx","fontSize":"28rpx","height":"80rpx"}' v-model="searchForm.yishengzhanghao" type="text" placeholder="医生账号" ></input>
					</view>
					<button :style='{"border":"0px solid #27357C","padding":"0px","margin":"4rpx","color":"#FFFFFF","right":"24rpx","borderRadius":"0","background":"#219BE8","width":"136rpx","lineHeight":"72rpx","fontSize":"28rpx","position":"absolute","height":"72rpx","zIndex":"999"}' @tap="search" class="cu-btn shadow-blur round">搜索</button>
				</view>
			

				<view :style='{"padding":"8rpx","margin":"0 10% 0 10%","flexWrap":"wrap","background":"#FEF9F3","borderWidth":"0","display":"flex","width":"80%"}'>
					<view @click="sortClick('addtime')" :style='{"border":"2rpx solid #C3C2C2","padding":"12rpx","margin":"0 8rpx 10rpx 0","outline":"0","borderRadius":"0","background":"#F1F1F1","display":"flex"}'>
						<text :style='{"color":"#666","lineHeight":"48rpx","fontSize":"28rpx"}'>按日期</text>
						<text v-if="listSort!='addtime'" class="icon iconfont icon-shijian18" :style='{"margin":"0 4rpx 0 0","lineHeight":"48rpx","fontSize":"24rpx","color":"#999"}'></text>
						<text v-else-if="listSort=='addtime'&&listOrder=='asc'" class="icon iconfont icon-shijian18" :style='{"margin":"0 4rpx 0 0","lineHeight":"48rpx","fontSize":"24rpx","color":"#999"}'></text>
						<text v-else-if="listSort=='addtime'&&listOrder=='desc'" class="icon iconfont icon-shijian18" :style='{"margin":"0 4rpx 0 0","lineHeight":"48rpx","fontSize":"24rpx","color":"#999"}'></text>
					</view>
					<view @click="sortClick('totalscore')" :style='{"border":"2rpx solid #C3C2C2","padding":"12rpx","margin":"0 8rpx 10rpx 0","outline":"0","borderRadius":"0","background":"#F1F1F1","display":"flex"}'>
						<text :style='{"color":"#666","lineHeight":"48rpx","fontSize":"24rpx"}'>评分</text>
						<text v-if="listSort!='totalscore'" class="icon iconfont icon-shijian18" :style='{"margin":"0 0 0 4rpx","lineHeight":"48rpx","fontSize":"24rpx","color":"#666"}'></text>
						<text v-else-if="listSort=='totalscore'&&listOrder=='asc'" class="icon iconfont icon-shijian18" :style='{"margin":"0 0 0 4rpx","lineHeight":"48rpx","fontSize":"24rpx","color":"#666"}'></text>
						<text v-else-if="listSort=='totalscore'&&listOrder=='desc'" class="icon iconfont icon-shijian18" :style='{"margin":"0 0 0 4rpx","lineHeight":"48rpx","fontSize":"24rpx","color":"#666"}'></text>
					</view>
				</view>
				<view :style='{"width":"100%","padding":"0 20rpx","flexWrap":"wrap","background":"none","display":"flex","height":"auto"}'>
					<!-- 样式2 -->
					<view class="list" :style='{"width":"100%","padding":"40rpx 0 0 0","margin":"0","height":"auto"}'>
						<view @tap="onDetailTap(product)" class="listm flex flex-between" :style='{"padding":"20rpx","margin":"0 0 20rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"#FFFFFF","display":"flex","width":"100%","height":"auto"}' v-for="(product,index) in list" :key="index">
							<image :style='{"width":"200rpx","objectFit":"cover","borderRadius":"20rpx","display":"block","height":"200rpx"}' mode="aspectFill" class="listmpic" v-if="preHttp(product.touxiang)" :src="product.touxiang.split(',')[0]"></image>
							<image :style='{"width":"200rpx","objectFit":"cover","borderRadius":"20rpx","display":"block","height":"200rpx"}' mode="aspectFill" class="listmpic" v-else :src="product.touxiang?baseUrl+product.touxiang.split(',')[0]:''"></image>

							<view class="listmr" :style='{"width":"calc(100% - 200rpx)","padding":"0","margin":"0","flexWrap":"wrap","display":"flex","height":"auto"}'>
								<view class="col3 f30 elip mb15" :style='{"width":"100%","padding":"0px 20rpx","lineHeight":"48rpx","fontSize":"28rpx","color":"#4A4A4A"}'>医生姓名:{{product.yishengxingming}}</view>
								<view :style='{"padding":"0 20rpx","order":"11"}'>
									<text class="icon iconfont icon-shijian21" :style='{"margin":"0 4rpx 0 0","lineHeight":"1.5","fontSize":"24rpx","color":"#666"}'></text>
									<text :style='{"color":"#788ec3","lineHeight":"1.5","fontSize":"24rpx"}'>{{product.addtime.split(' ')[0].replace(/\-/g,'-')}}</text>
								</view>
								<view :style='{"padding":"0 20rpx"}'>
									<text class="icon iconfont icon-geren16" :style='{"margin":"0 4rpx 0 0","lineHeight":"1.5","fontSize":"24rpx","color":"#8FBBD7"}'></text>
									<text :style='{"color":"#8FBBD7","lineHeight":"1.5","fontSize":"24rpx"}'>{{product.yishengzhanghao}}</text>
								</view>
								<view :style='{"padding":"0 20rpx","display":"inline-block"}'>
									<text class="icon iconfont icon-shoucang10" :style='{"margin":"0 4rpx 0 0","lineHeight":"1.5","fontSize":"24rpx","color":"#FFB81C"}'></text>
									<text :style='{"color":"#FFB81C","lineHeight":"1.5","fontSize":"24rpx"}'>{{product.storeupnum}}</text>
								</view>
							</view>
							<!-- #ifdef MP-WEIXIN -->
							<view :style='{"width":"100%","padding":"8rpx 20rpx","justifyContent":"space-between","display":"flex","height":"auto"}'>
								<view :style='{"display":"flex"}' v-if="(userid && isAuth('paibanxinxi','修改')) || (!userid && isAuthFront('paibanxinxi','修改'))" @tap.stop.proevent="onUpdate" :data-row="product">
									<text :style='{"margin":"0 8rpx 0 0","fontSize":"28rpx","lineHeight":"1","color":"#666","display":"inline-block"}' class="cuIcon-edit"></text>
									<text :style='{"fontSize":"28rpx","lineHeight":"1","color":"#666","display":"inline-block"}'>修改</text>
								</view>
								<view :style='{"display":"flex"}' v-if="(userid && isAuth('paibanxinxi','删除')) || (!userid && isAuthFront('paibanxinxi','删除'))" @tap.stop.proevent="onDelete" :data-row="product">
									<text :style='{"margin":"0 8rpx 0 0","fontSize":"28rpx","lineHeight":"1","color":"#666","display":"inline-block"}' class="cuIcon-delete"></text>
									<text :style='{"fontSize":"28rpx","lineHeight":"1","color":"#666","display":"inline-block"}'>删除</text>
								</view>
							</view>
							<!-- #endif -->
							<!-- #ifndef MP-WEIXIN -->
							<view :style='{"width":"100%","padding":"8rpx 20rpx","justifyContent":"space-between","display":"flex","height":"auto"}'>
								<view :style='{"display":"flex"}' v-if="(userid && isAuth('paibanxinxi','修改')) || (!userid && isAuthFront('paibanxinxi','修改'))" @tap.stop.proevent="onUpdateTap(product)">
									<text :style='{"margin":"0 8rpx 0 0","fontSize":"28rpx","lineHeight":"1","color":"#666","display":"inline-block"}' class="cuIcon-edit"></text>
									<text :style='{"fontSize":"28rpx","lineHeight":"1","color":"#666","display":"inline-block"}'>修改</text>
								</view>
								<view :style='{"display":"flex"}' v-if="(userid && isAuth('paibanxinxi','删除')) || (!userid && isAuthFront('paibanxinxi','删除'))" @tap.stop.proevent="onDeleteTap(product.id)">
									<text :style='{"margin":"0 8rpx 0 0","fontSize":"28rpx","lineHeight":"1","color":"#666","display":"inline-block"}' class="cuIcon-delete"></text>
									<text :style='{"fontSize":"28rpx","lineHeight":"1","color":"#666","display":"inline-block"}'>删除</text>
								</view>
							</view>
							<!-- #endif -->
						</view>
					</view>
			
			
			


			
			
			
			
				</view>
				<button :style='{"border":"0","boxShadow":"0 2rpx 12rpx #00000030","color":"#fff","outline":"none","borderRadius":"100%","top":"120rpx","left":"10rpx","background":"#007FCA","width":"80rpx","lineHeight":"80rpx","fontSize":"28rpx","position":"absolute","height":"80rpx","zIndex":"99"}' class="add-btn" @click="screenBoxShow=true">筛</button>
				<button :style='{"border":"0","boxShadow":"0 2rpx 12rpx rgba(0,0,0,.3)","color":"#fff","right":"20rpx","outline":"none","borderRadius":"100%","top":"120rpx","background":"#219BE8","width":"80rpx","lineHeight":"80rpx","fontSize":"28rpx","position":"absolute","height":"80rpx","zIndex":"99"}' v-if="userid && isAuth('paibanxinxi','新增')" class="add-btn" @click="onAddTap()">新增</button>
				<button :style='{"border":"0","boxShadow":"0 2rpx 12rpx rgba(0,0,0,.3)","color":"#fff","right":"20rpx","outline":"none","borderRadius":"100%","top":"120rpx","background":"#219BE8","width":"80rpx","lineHeight":"80rpx","fontSize":"28rpx","position":"absolute","height":"80rpx","zIndex":"99"}' v-if="!userid && isAuthFront('paibanxinxi','新增')" class="add-btn" @click="onAddTap()">新增</button>
				<button :style='{"border":"0","boxShadow":"0 2rpx 12rpx #00000030","color":"#ffffff","bottom":"160rpx","outline":"none","borderRadius":"100%","left":"10rpx","background":"#ffaa33","width":"80rpx","lineHeight":"80rpx","fontSize":"28rpx","position":"absolute","height":"80rpx","zIndex":"99"}' v-if="staticType" class="statics-btn" @click="staticClick()">
					统
				</button>
				<view :style='{"top":"0","left":"0","background":"rgba(0, 0, 0, .3)","width":"100%","position":"absolute","height":"100%","zIndex":"665"}' v-if="screenBoxShow" @click="screenBoxShow=false"></view>
				<view class="screenBox" :class="screenBoxShow?'screenBoxActive':''">
					<view v-if="queryChange(['患者'])" :style='{"width":"100%","padding":"20rpx 0 20rpx 0","alignItems":"center","flexWrap":"wrap","justifyContent":"flex-start","display":"flex"}'>
						<view :style='{"width":"18%","padding":"20rpx 0","fontSize":"28rpx","color":"#858585"}'>医生姓名</view>
						<input :style='{"border":"2rpx solid #CCCCCC","width":"100%","padding":"0 20rpx 0 20rpx","borderRadius":"0","background":"#fff","height":"80rpx"}' placeholder="请输入医生姓名" v-model="searchForm.yishengxingming">
					</view>
					<view v-if="queryChange(['患者', '管理员'])" :style='{"width":"100%","padding":"20rpx 0 20rpx 0","alignItems":"center","flexWrap":"wrap","justifyContent":"flex-start","display":"flex"}'>
						<view :style='{"width":"18%","padding":"20rpx 0","fontSize":"28rpx","color":"#858585"}'>科室</view>
						<input :style='{"border":"2rpx solid #CCCCCC","width":"100%","padding":"0 20rpx 0 20rpx","borderRadius":"0","background":"#fff","height":"80rpx"}' placeholder="请输入科室" v-model="searchForm.keshi">
					</view>
					<view v-if="queryChange(['患者', '管理员'])" :style='{"width":"100%","padding":"20rpx 0 20rpx 0","alignItems":"center","flexWrap":"wrap","justifyContent":"flex-start","display":"flex"}'>
						<view :style='{"width":"18%","padding":"20rpx 0","fontSize":"28rpx","color":"#858585"}'>职称</view>
						<input :style='{"border":"2rpx solid #CCCCCC","width":"100%","padding":"0 20rpx 0 20rpx","borderRadius":"0","background":"#fff","height":"80rpx"}' placeholder="请输入职称" v-model="searchForm.zhicheng">
					</view>
					<view v-if="queryChange(['患者'])" :style='{"width":"100%","padding":"20rpx 0 20rpx 0","alignItems":"center","flexWrap":"wrap","justifyContent":"flex-start","display":"flex"}'>
						<view :style='{"width":"18%","padding":"20rpx 0","fontSize":"28rpx","color":"#858585"}'>专长</view>
						<input :style='{"border":"2rpx solid #CCCCCC","width":"100%","padding":"0 20rpx 0 20rpx","borderRadius":"0","background":"#fff","height":"80rpx"}' placeholder="请输入专长" v-model="searchForm.zhuanzhang">
					</view>
					<view  :style='{"width":"100%","padding":"20rpx 0 20rpx 0"}'>
						<view :style='{"width":"100%","padding":"0 0 20rpx 20rpx","fontSize":"24rpx"}'>坐诊日期</view>
						<view :style='{"width":"100%","alignItems":"center","flexWrap":"wrap","justifyContent":"center","display":"flex"}'>
							<input :style='{"border":"2rpx solid #CCCCCC","borderRadius":"0","color":"#858585","textAlign":"center","background":"#fff","width":"46%","lineHeight":"80rpx","height":"80rpx"}' v-model="searchForm.zuozhenriqistart" placeholder="坐诊日期开始时间" @tap="toggleTab('zuozhenriqistart')"></input>
							<view :style='{"color":"#CCCCCC","padding":"0 10rpx","fontSize":"20rpx"}'>-</view>
							<input :style='{"border":"2rpx solid #CCCCCC","borderRadius":"0","color":"#858585","textAlign":"center","background":"#fff","width":"46%","lineHeight":"80rpx","height":"80rpx"}' v-model="searchForm.zuozhenriqiend" placeholder="坐诊日期结束时间" @tap="toggleTab('zuozhenriqiend')"></input>
						</view>
					</view>
					<view :style='{"width":"100%","padding":"40rpx 0 0","alignItems":"center","display":"flex"}'>
						<div :style='{"border":"0px solid rgb(0, 0, 0)","color":"#858585","textAlign":"center","background":"#EDEDED","width":"50%","lineHeight":"80rpx","height":"80rpx"}' @click="screenReset">重置</div>
						<div :style='{"width":"50%","lineHeight":"80rpx","color":"#fff","textAlign":"center","background":"#219BE8","height":"80rpx"}' @click="search">搜索</div>
					</view>
				</view>
			</view>
			<w-picker mode="date" step="1" :current="false" :hasSecond="false" @confirm="zuozhenriqistartConfirm" ref="zuozhenriqistart" themeColor="#333333"></w-picker>
			<w-picker mode="date" step="1" :current="false" :hasSecond="false" @confirm="zuozhenriqiendConfirm" ref="zuozhenriqiend" themeColor="#333333"></w-picker>
		</view>
		<view v-if="scrollTop>200" @tap="scrollTopClick" :style='{"boxShadow":"0 8rpx 16rpx rgba(0,0,0,.3)","borderRadius":"50%","textAlign":"center","bottom":"20%","background":"#ff000030","width":"60rpx","lineHeight":"60rpx","position":"fixed","right":"20rpx","height":"60rpx","zIndex":"999"}'>
			<span class="icon iconfont icon-jiantou07" :style='{"color":"#fff"}'></span>
		</view>
	</mescroll-uni>
</template>

<script>
	export default {
		data() {
			return {
				btnColor: ['#409eff','#67c23a','#909399','#e6a23c','#f56c6c','#356c6c','#351c6c','#f093a9','#a7c23a','#104eff','#10441f','#a21233','#503319'],
				list: [],
				lists: [],
                userid: '',
				mescroll: null, //mescroll实例对象
				downOption: {
					auto: false //是否在初始化后,自动执行下拉回调callback; 默认true
				},
				upOption: {
					noMoreSize: 5, //如果列表已无数据,可设置列表的总数量要大于半页才显示无更多数据;避免列表数据过少(比如只有一条数据),显示无更多数据会不好看; 默认5
					textNoMore: '~ 没有更多了 ~',
					onScroll: true,
					toTop: false
				},
				hasNext: true,
				searchForm:{
					yishengzhanghao: '',
					yishengxingming: '',
					keshi: '',
					zhicheng: '',
					zhuanzhang: '',
					zuozhenriqistart: '',
					zuozhenriqiend: '',
				},
				CustomBar: '0',
				listSort: 'id',
				listOrder: 'desc',
				screenBoxShow: false,
				scrollTop: 0,
				staticType: false,
				chartData1: {},
				opts1: {},
			};
		},
		watch: {
		},
		mounted() {
		},
		computed: {
			baseUrl() {
				return this.$base.url;
			},
			username() {
				return uni.getStorageSync("nickname")
			},
			role() {
				return uni.getStorageSync("appRole")
			},
		},
		onUnload() {
			uni.removeStorageSync("useridTag");
		},
		async onShow() {
			if(uni.getStorageSync("useridTag")==1){
				this.userid=uni.getStorageSync("useridTag");
				if(
					this.isAuth('paibanxinxi','患者满意度')
				) {
					this.staticType = true
				}else {
					this.staticType = false
				}
				let remindRes = null
			} else {
				this.userid = "";
				if(
					this.isAuthFront('paibanxinxi','患者满意度')
				) {
					this.staticType = true
				}else {
					this.staticType = false
				}
			}
			this.btnColor = this.btnColor.sort(()=> {
				return (0.5-Math.random());
			});
			this.hasNext = true
			// 重新加载数据
			if (this.mescroll) this.mescroll.resetUpScroll()
			this.$forceUpdate()
		},
		async onLoad(options) {
			this.hasNext = true
			// 重新加载数据
			// if (this.mescroll) this.mescroll.resetUpScroll()
		},
		components: {
		},
		methods: {
			queryChange(arr){
				for(let x in arr) {
					if(arr[x] == this.role) {
						return true
					}
				}
				return false
			},
			scrollChange(e){
				this.scrollTop = e.scrollTop
			},
			scrollTopClick(){
				uni.pageScrollTo({
					scrollTop: 0
				})
			},
			zuozhenriqistartConfirm(e){
				this.searchForm.zuozhenriqistart = e.result
				this.$forceUpdate()
			},
			zuozhenriqiendConfirm(e){
				this.searchForm.zuozhenriqiend = e.result
				this.$forceUpdate()
			},
			screenReset(){
				this.searchForm = {}
				this.search()
				this.$forceUpdate()
			},
			uGetRect(selector, all) {
				return new Promise(resolve => {
					uni.createSelectorQuery()
					.in(this)
					[all ? 'selectAll' : 'select'](selector)
					.boundingClientRect(rect => {
						if (all && Array.isArray(rect) && rect.length) {
							resolve(rect);
						}
						if (!all && rect) {
							resolve(rect);
						}
					})
					.exec();
				});
			},
			cloneData(data) {
				return JSON.parse(JSON.stringify(data));
			},
			sortClick(type){
				if(this.listSort==type){
					if(this.listOrder == 'desc'){
						this.listOrder = 'asc'
					}else{
						this.listOrder = 'desc'
					}
				}else{
					this.listSort = type
					this.listOrder = 'desc'
				}
				this.search()
			},
            priceChange(price) {
                return Number(price).toFixed(2);
            },
            preHttp(str) {
                return str && str.substr(0,4)=='http';
            },
			//类别搜索
			// mescroll组件初始化的回调,可获取到mescroll对象
			mescrollInit(mescroll) {
				this.mescroll = mescroll;
			},
			/*下拉刷新的回调 */
			downCallback(mescroll) {
				this.hasNext = true
				// 重置分页参数页数为1
				mescroll.resetUpScroll()
			},
			/*上拉加载的回调: mescroll携带page的参数, 其中num:当前页 从1开始, size:每页数据条数,默认10 */
			async upCallback(mescroll) {
				let params = {
					page: mescroll.num,
					limit: mescroll.size,
				}
				params['sort'] = this.listSort;
				params['order'] = this.listOrder;

				if(this.searchForm.yishengzhanghao){
					params['yishengzhanghao'] = '%' + this.searchForm.yishengzhanghao + '%'
				}
				if(this.searchForm.yishengxingming){
					params['yishengxingming'] = '%' + this.searchForm.yishengxingming + '%'
				}
				if(this.searchForm.keshi){
					params['keshi'] = '%' + this.searchForm.keshi + '%'
				}
				if(this.searchForm.zhicheng){
					params['zhicheng'] = '%' + this.searchForm.zhicheng + '%'
				}
				if(this.searchForm.zhuanzhang){
					params['zhuanzhang'] = '%' + this.searchForm.zhuanzhang + '%'
				}
				if(this.searchForm.zuozhenriqi){
					params['zuozhenriqi'] = '%' + this.searchForm.zuozhenriqi + '%'
				}
				let user = uni.getStorageSync("appUserid")?JSON.parse(uni.getStorageSync('userSession')):{}
                let res = {}
                if(this.userid) {
                    res = await this.$api.page(`paibanxinxi`, params);
                } else {
                    params['sfsh'] = '是';
                    res = await this.$api.list(`paibanxinxi`, params);
                }

				// 如果是第一页数据置空
				if (mescroll.num == 1) this.list = [];
				this.list = this.list.concat(res.data.list);
				this.$forceUpdate()
				
				let length = Math.ceil(this.list.length/6)
				let arr = [];
				for (let i = 0; i<length; i++){
					arr[i] = this.list.slice(i*6, (i+1)*6)
				}
				this.lists = arr
				if (res.data.list.length == 0) this.hasNext = false;
				mescroll.endSuccess(mescroll.size, this.hasNext);
			},
			// 详情
			onDetailTap(item) {
                uni.setStorageSync("useridTag",this.userid);
				this.$utils.jump(`./detail?id=${item.id}&userid=`+this.userid)
			},
			onUpdate(e){
				this.onUpdateTap(e.currentTarget.dataset.row)
			},
			// 修改
			onUpdateTap(row){
				if(row.sfsh=='是'||row.sfsh=='否'){
					this.$utils.msg('已审核完成,不能修改');
					return false
				}
				uni.setStorageSync("useridTag",this.userid);
				this.$utils.jump(`./add-or-update?id=${row.id}`)
			},
			// 添加
			onAddTap(){
                uni.setStorageSync("useridTag",this.userid);
				this.$utils.jump(`./add-or-update`)
			},
			onDelete(e){
				this.onDeleteTap(e.currentTarget.dataset.row.id)
			},
			onDeleteTap(id){
				var _this = this;
				uni.showModal({
					title: '提示',
					content: '是否确认删除',
					success: async function(res) {
						if (res.confirm) {
							await _this.$api.del('paibanxinxi', JSON.stringify([id]));
							let obj = await _this.$api.list('storeup',{
								page: 1,
								limit: 100,
								tablename: 'paibanxinxi',
								refid: id,
							})
							if(obj.data.list.length){
								let arr = []
								for(let x in obj.data.list){
									arr.push(obj.data.list[x].id)
								}
								await _this.$api.del('storeup',JSON.stringify(arr))
							}
							_this.$utils.msg('删除成功');
							_this.hasNext = true
							// 重置分页参数页数为1
							_this.search()
						}
					}
				});
			},
			// 搜索
			async search(){
				this.mescroll.num = 1
				let searchForm = {
					page: this.mescroll.num,
					limit: this.mescroll.size,
				}
				searchForm['sort'] = this.listSort;
				searchForm['order'] = this.listOrder;

				if(this.searchForm.yishengzhanghao){
					searchForm['yishengzhanghao'] = '%' + this.searchForm.yishengzhanghao + '%'
				}
				if(this.searchForm.yishengxingming){
					searchForm['yishengxingming'] = '%' + this.searchForm.yishengxingming + '%'
				}
				if(this.searchForm.keshi){
					searchForm['keshi'] = '%' + this.searchForm.keshi + '%'
				}
				if(this.searchForm.zhicheng){
					searchForm['zhicheng'] = '%' + this.searchForm.zhicheng + '%'
				}
				if(this.searchForm.zhuanzhang){
					searchForm['zhuanzhang'] = '%' + this.searchForm.zhuanzhang + '%'
				}
				if(this.searchForm.zuozhenriqistart){
					searchForm['zuozhenriqistart'] = this.searchForm.zuozhenriqistart
				}
				if(this.searchForm.zuozhenriqiend){
					searchForm['zuozhenriqiend'] = this.searchForm.zuozhenriqiend
				}
				let res = {};
				if(this.userid) {
					res = await this.$api.page(`paibanxinxi`, searchForm);
				} else {
					searchForm['sfsh'] = '是';
					res = await this.$api.list(`paibanxinxi`, searchForm);
				}
				// 如果是第一页数据置空
				if (this.mescroll.num == 1) this.list = [];
				this.list = this.list.concat(res.data.list);
				
				let length = Math.ceil(this.list.length/6)
				let arr = [];
				for (let i = 0; i<length; i++){
					arr[i] = this.list.slice(i*6, (i+1)*6)
				}
				this.lists = arr
				if (res.data.list.length == 0) this.hasNext = false;
				this.mescroll.endSuccess(this.mescroll.size, this.hasNext);
				this.screenBoxShow = false
			},
			staticClick() {
				this.$utils.jump(`./add-or-update?showType=2&userid=` + this.userid)
			},
		}
	};
</script>

<style lang="scss" scoped>
	.content {
		min-height: calc(100vh - 44px);
		box-sizing: border-box;
	}
	.category-two .tab {
		cursor: pointer;
		border: none;
		border-radius: 0;
		padding: 0 20rpx;
		margin: 0 20rpx 0 0;
		color: #333;
		background: #FFFFFF;
		display: inline-block;
		width: auto;
		font-size: 28rpx;
		line-height: 80rpx;
		text-align: center;
	}
	
	.category-two .tab.active {
		cursor: pointer;
		border: none;
		padding: 0 20rpx;
		margin: 0 20rpx 0 0;
		color: #219BE8;
		display: inline-block;
		font-size: 28rpx;
		line-height: 80rpx;
		border-radius: 0;
		box-shadow: none;
		background: #D2F4FF;
		width: auto;
		text-align: center;
	}
	.screenBox {
		padding: 20rpx;
		transform: translate3d(100%, 0, 0);
		z-index: 666;
		top: 0;
		background: #FFFFFF;
		width: 80%;
		position: absolute;
		right: 0;
		transition: transform .3s;
		height: 100%;
		.screenTab {
			border: 2rpx solid #ccc;
			border-radius: 4rpx;
			margin: 10rpx 0 10rpx 0;
			color: #CCCCCC;
			background: #fff;
			width: calc(100% / 3 - 24rpx);
			line-height: 72rpx;
			text-align: center;
		}
		.screenTabActive {
			border: 0px solid #ccc;
			border-radius: 4rpx;
			margin: 10rpx 0 10rpx 0;
			color: #fff;
			background: #219BE8;
			width: calc(100% / 3 - 24rpx);
			line-height: 72rpx;
			text-align: center;
		}
	}
	.screenBoxActive {
		transform: translate3d(0, 0, 0);
	}
</style>
