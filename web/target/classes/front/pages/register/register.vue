<template>
<view class="content">
	<view class="register-box" :style="{'backgroundImage': indexBgUrl?`url(${$base.url + indexBgUrl})`:''}">
		<view :style='{"padding":"0","flexWrap":"wrap","background":"none","display":"flex","width":"100%","position":"relative","height":"auto"}'>
			<image :style='{"width":"160rpx","margin":"0 auto 24rpx auto","borderRadius":"8rpx","display":"none","height":"160rpx"}' :src="indexLogoUrl?($base.url + indexLogoUrl):'http://codegen.caihongy.cn/20241223/d9d27c65673a41a0a80f6e74709c1c30.png'" mode="aspectFill"></image>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='huanzhe'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">账号：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.zhanghao" v-model="ruleForm.zhanghao"  type="text"  class="uni-input" name="" placeholder="账号" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='huanzhe'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">密码：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.mima" v-model="ruleForm.mima" type="password"  class="uni-input" name="" placeholder="密码" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='huanzhe'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">确认密码：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-model="ruleForm.mima2" type="password" class="uni-input" name="" placeholder="确认密码" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='huanzhe'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">姓名：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.xingming" v-model="ruleForm.xingming"  type="text"  class="uni-input" name="" placeholder="姓名" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='huanzhe'" class="">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">性别：</view>
				<picker :style='{"padding":"0 0 8rpx 0","margin":"0","background":"none","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='huanzhe'" :disabled="ro.xingbie" @change="huanzhexingbieChange" :value="huanzhexingbieIndex" :range="huanzhexingbieOptions">
					<view>
						<view :style='{"border":"none","padding":"0px 20rpx","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","background":"none","width":"100%","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' class="uni-input">{{ruleForm.xingbie?ruleForm.xingbie:"请选择性别"}}</view>
					</view>
				</picker>
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='huanzhe'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">年龄：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.nianling" v-model="ruleForm.nianling"  type="text"  class="uni-input" name="" placeholder="年龄" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='huanzhe'" @tap="huanzhetouxiangTap" class="">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">头像：</view>
				<image :style='{"width":"72rpx","margin":"8rpx 0","borderRadius":"100%","display":"block","height":"72rpx"}' v-if="ruleForm.touxiang" class="avator" :src="baseUrl+ruleForm.touxiang" mode=""></image>
				<image :style='{"width":"72rpx","margin":"8rpx 0","borderRadius":"100%","display":"block","height":"72rpx"}' v-else class="avator" src="../../static/gen/upload.png" mode=""></image>
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='huanzhe'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">手机：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-model="ruleForm.mobile" type="text" class="uni-input" name="" placeholder="手机号码" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","padding":"0","margin":"0 0 60rpx 0","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='huanzhe' && true" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">验证码：</view>
				<input :style='{"border":"none","padding":"0px 12rpx 0 20rpx","boxShadow":"none","margin":"0","color":"#666","borderRadius":"8rpx","background":"none","width":"calc(100% - 200rpx)","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-model="smscode" type="text" class="uni-input" name="" placeholder="请输入短信验证码" />
				<button :style='{"border":"none","padding":"0px","margin":"0","alignItems":"center","color":"#FFFFFF","display":"flex","justifyContent":"center","borderRadius":"60rpx","background":"#007FCA","flex":"none","width":"200rpx","height":"80rpx","zIndex":"99"}' type="primary" v-if="isEndFlag" @tap="sendsmscode" class="bg-red">发送验证码</button>
				<button :style='{"border":"none","padding":"0px","margin":"0","alignItems":"center","color":"#FFFFFF","display":"flex","justifyContent":"center","borderRadius":"60rpx","background":"#007FCA","flex":"none","width":"200rpx","height":"80rpx","zIndex":"99"}' type="primary" v-if="!isEndFlag" disabled="disabled" class="bg-red">{{SecondToDate}}</button>
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='yisheng'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">医生账号：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.yishengzhanghao" v-model="ruleForm.yishengzhanghao"  type="text"  class="uni-input" name="" placeholder="医生账号" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='yisheng'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">密码：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.mima" v-model="ruleForm.mima" type="password"  class="uni-input" name="" placeholder="密码" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='yisheng'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">确认密码：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-model="ruleForm.mima2" type="password" class="uni-input" name="" placeholder="确认密码" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='yisheng'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">医生姓名：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.yishengxingming" v-model="ruleForm.yishengxingming"  type="text"  class="uni-input" name="" placeholder="医生姓名" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='yisheng'" class="">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">科室：</view>
				<picker :style='{"padding":"0 0 8rpx 0","margin":"0","background":"none","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='yisheng'" :disabled="ro.keshi" @change="yishengkeshiChange" :value="yishengkeshiIndex" :range="yishengkeshiOptions">
					<view>
						<view :style='{"border":"none","padding":"0px 20rpx","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","background":"none","width":"100%","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' class="uni-input">{{ruleForm.keshi?ruleForm.keshi:"请选择科室"}}</view>
					</view>
				</picker>
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='yisheng'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">职称：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.zhicheng" v-model="ruleForm.zhicheng"  type="text"  class="uni-input" name="" placeholder="职称" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='yisheng'" class="uni-form-item uni-column">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">联系方式：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.lianxifangshi" v-model="ruleForm.lianxifangshi"  type="text"  class="uni-input" name="" placeholder="联系方式" />
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='yisheng'" @tap="yishengtouxiangTap" class="">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">头像：</view>
				<image :style='{"width":"72rpx","margin":"8rpx 0","borderRadius":"100%","display":"block","height":"72rpx"}' v-if="ruleForm.touxiang" class="avator" :src="baseUrl+ruleForm.touxiang" mode=""></image>
				<image :style='{"width":"72rpx","margin":"8rpx 0","borderRadius":"100%","display":"block","height":"72rpx"}' v-else class="avator" src="../../static/gen/upload.png" mode=""></image>
			</view>
			<view :style='{"border":"2rpx solid #007FCA50","margin":"0 0 40rpx 0","borderColor":"#6971A3","borderRadius":"60rpx","background":"#fff","display":"flex","width":"100%","position":"relative","height":"auto"}' v-if="tableName=='yisheng'" @tap="yishengyishizizhiTap" class="">
				<view :style='{"padding":"0 20rpx","whiteSpace":"nowrap","color":"#000000","textAlign":"left","background":"none","flex":"none","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"400","height":"80rpx"}' class="label">医师资质：</view>
				<input :style='{"border":"none","padding":"0","boxShadow":"none","margin":"0px","color":"#666","borderRadius":"0","flex":"1","background":"none","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-if="ruleForm.yishizizhi"  v-model="baseUrl+ruleForm.yishizizhi" placeholder="医师资质"></input>
				<image :style='{"width":"72rpx","margin":"8rpx 0","borderRadius":"100%","display":"block","height":"72rpx"}' v-else class="avator" src="../../static/gen/upload.png" mode=""></image>
			</view>
			<button :style='{"border":"0","padding":"0px","margin":"0 0 24rpx 0","color":"#fff","borderRadius":"60rpx","background":"#007FCA","width":"100%","lineHeight":"88rpx","fontSize":"32rpx","height":"88rpx","order":"2"}' class="btn-submit" @tap="register" type="primary">注册</button>
			
			<view class="idea1" :style='{"width":"100%","background":"red","display":"none","height":"80rpx"}'>idea1</view>
			<view class="idea2" :style='{"width":"100%","background":"red","display":"none","height":"80rpx"}'>idea2</view>
			<view class="idea3" :style='{"width":"100%","background":"red","display":"none","height":"80rpx"}'>idea3</view>
		</view>
	</view>
</view>
</template>

<script>
	import multipleSelect from "@/components/momo-multipleSelect/momo-multipleSelect";
	export default {
		data() {
			return {
				huanzhexingbieOptions: [],
				huanzhexingbieIndex: 0,
				yishengkeshiOptions: [],
				yishengkeshiIndex: 0,
				ruleForm: {
				zhanghao: '',
				mima: '',
				xingming: '',
				xingbie: '',
				nianling: '',
				touxiang: '',
				mobile: '',
				yishengzhanghao: '',
				mima: '',
				yishengxingming: '',
				keshi: '',
				zhicheng: '',
				lianxifangshi: '',
				zhuanzhang: '',
				touxiang: '',
				yishizizhi: '',
				shhf: '',
				},
				ro: {},
				smscode: "",
				// 倒计时定时器
				inter: null,
				// 倒计时
				count: 10,
				//倒计时结束标识
				isEndFlag: true,
				tableName:"",
				indexBgUrl: '',
				indexLogoUrl: '',
			}
		},
		components: {
			multipleSelect
		},
		computed: {
			baseUrl() {
				return this.$base.url;
			},
			SecondToDate: function() {
				var time = this.count;
				time = parseInt(time) + "秒后重发";
				return time;
			}
		},
		async onLoad() {
			let res = [];
			let table = uni.getStorageSync("loginTable");
			this.tableName = table;

			if(this.tableName=='huanzhe'){
				// 自定义下拉框值
				this.huanzhexingbieOptions = "男,女".split(',');
				this.ruleForm.xingbie=this.huanzhexingbieOptions[0]
				this.ro = {
					zhanghao: false,
					mima: false,
					xingming: false,
					xingbie: false,
					nianling: false,
					touxiang: false,
					mobile: false,
				}
			}
			if(this.tableName=='yisheng'){
				var keshiRefParams = {}
				res = await this.$api.option(`keshixinxi`,`keshi`,keshiRefParams);
				this.yishengkeshiOptions = res.data;
				this.yishengkeshiOptions.unshift("请选择科室");
				this.ro = {
					yishengzhanghao: false,
					mima: false,
					yishengxingming: false,
					keshi: false,
					zhicheng: false,
					lianxifangshi: false,
					zhuanzhang: false,
					touxiang: false,
					yishizizhi: false,
					sfsh: false,
					shhf: false,
				}
			}
			
			this.styleChange()
		},
		methods: {
			// 发送邮箱验证码
			async sendsmscode(){
				if(!this.ruleForm.mobile){
					this.$utils.msg(`手机号码不能为空`);
					return
				}
				if(this.ruleForm.mobile&&(!this.$validate.isMobile(this.ruleForm.mobile))){
					this.$utils.msg(`请输入正常的手机格式`);
					return
				}
				if (this.count > 0) {
					this.isEndFlag = false;
					var _this = this;
					this.inter = setInterval(function() {
						_this.count = _this.count - 1;
						if (_this.count <= 0) {
							clearInterval(_this.inter);
							_this.count=60;
							_this.isEndFlag = true;
						}
					}, 1000);
				}
				let res = await this.$api.sendsms(`${this.tableName}`, this.ruleForm.mobile);
				if (res.code == 0) {
					this.$utils.msg(`发送成功`);
				} else {
					this.$utils.errMsg(`服务器异常，请稍后重试`);
					return;
				}
			},

			// 下拉变化
			huanzhexingbieChange(e) {
					this.huanzhexingbieIndex = e.target.value
					this.ruleForm.xingbie = this.huanzhexingbieOptions[this.huanzhexingbieIndex]
			},
			huanzhetouxiangTap() {
				if(this.ro.touxiang) {
					return false
				}
				let _this = this;
				this.$api.upload(function(res) {
					_this.ruleForm.touxiang = 'upload/' + res.file;
					_this.$forceUpdate();
				});
			},
			// 下拉变化
			yishengkeshiChange(e) {
					this.yishengkeshiIndex = e.target.value
					this.ruleForm.keshi = this.yishengkeshiOptions[this.yishengkeshiIndex]
			},
			yishengtouxiangTap() {
				if(this.ro.touxiang) {
					return false
				}
				let _this = this;
				this.$api.upload(function(res) {
					_this.ruleForm.touxiang = 'upload/' + res.file;
					_this.$forceUpdate();
				});
			},
			yishengyishizizhiTap() {
				if(this.ro.yishizizhi) {
					return false
				}
				let _this = this;
				this.$api.upload(function(res) {
					_this.ruleForm.yishizizhi = 'upload/' + res.file;
					_this.$forceUpdate();
				});
			},
			toggleTab(str,str1) {
				if(this.ro[str1]){
					return false
				}
				this.$refs[str + str1].show();
			},

			async styleChange() {
				let rs = await this.$api.getPublic('config/info?name=appRegisterBackgroudImg')
				this.indexBgUrl = rs.data?rs.data.value:''
				rs = await this.$api.getPublic('config/info?name=appRegLogo')
				this.indexLogoUrl = rs.data?rs.data.value:''
			},
			// 获取uuid
			getUUID () {
				return new Date().getTime();
			},
			// 注册
			async register() {
				
				if((!this.ruleForm.zhanghao) && `huanzhe` == this.tableName){
					this.$utils.msg(`账号不能为空`);
					return
				}
				if((!this.ruleForm.mima) && `huanzhe` == this.tableName){
					this.$utils.msg(`密码不能为空`);
					return
				}
				if(`huanzhe` == this.tableName && (this.ruleForm.mima!=this.ruleForm.mima2)){
					this.$utils.msg(`两次密码输入不一致`);
					return
				}
				if((!this.ruleForm.xingming) && `huanzhe` == this.tableName){
					this.$utils.msg(`姓名不能为空`);
					return
				}
				if(`huanzhe` == this.tableName && this.ruleForm.nianling&&(!this.$validate.isIntNumer(this.ruleForm.nianling))){
					this.$utils.msg(`年龄应输入整数`);
					return
				}
				if(`huanzhe` == this.tableName && this.ruleForm.mobile&&(!this.$validate.isMobile(this.ruleForm.mobile))){
					this.$utils.msg(`手机号应输入手机格式`);
					return
				}
				if((!this.ruleForm.yishengzhanghao) && `yisheng` == this.tableName){
					this.$utils.msg(`医生账号不能为空`);
					return
				}
				if((!this.ruleForm.mima) && `yisheng` == this.tableName){
					this.$utils.msg(`密码不能为空`);
					return
				}
				if(`yisheng` == this.tableName && (this.ruleForm.mima!=this.ruleForm.mima2)){
					this.$utils.msg(`两次密码输入不一致`);
					return
				}
				if((!this.ruleForm.yishengxingming) && `yisheng` == this.tableName){
					this.$utils.msg(`医生姓名不能为空`);
					return
				}
				if((!this.ruleForm.keshi) && `yisheng` == this.tableName){
					this.$utils.msg(`科室不能为空`);
					return
				}
				if((!this.ruleForm.zhicheng) && `yisheng` == this.tableName){
					this.$utils.msg(`职称不能为空`);
					return
				}
				if((!this.ruleForm.lianxifangshi) && `yisheng` == this.tableName){
					this.$utils.msg(`联系方式不能为空`);
					return
				}
				if(`yisheng` == this.tableName && this.ruleForm.lianxifangshi&&(!this.$validate.isMobile(this.ruleForm.lianxifangshi))){
					this.$utils.msg(`联系方式应输入手机格式`);
					return
				}
				if((!this.ruleForm.zhuanzhang) && `yisheng` == this.tableName){
					this.$utils.msg(`专长不能为空`);
					return
				}
				await this.$api.registerSms(`${this.tableName}`, this.ruleForm, this.smscode);
				this.$utils.msgBack('注册成功');;
			}
		}
	}
</script>

<style lang="scss" scoped>
	.content {
		min-height: calc(100vh - 44px);
		box-sizing: border-box;
	}
	.register-box{
		padding: 100rpx 40rpx 0;
		background: url(http://codegen.caihongy.cn/20250812/c1942cb12df649489ce0214c60e018b1.jpg) no-repeat center top / 100% 100%;
		width: 100%;
		min-height: 100%;
		height: auto;
	}
</style>
