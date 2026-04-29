<template>
	<div>
		<div class="register-container" :style="{'backgroundImage': indexBgUrl?`url(${$base.url + indexBgUrl})`:''}">
			<el-form v-if="pageFlag=='register'" ref="ruleForm" class="rgs-form animate__animated animate__" :model="ruleForm" :rules="rules">
				<div class="rgs-form2">
					<div class="title">医患通app</div>
					<el-form-item class="list-item" v-if="tableName=='huanzhe'">
						<el-input  v-model="ruleForm.zhanghao" :readonly="ro.zhanghao" autocomplete="off" placeholder="账号"  type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='huanzhe'">
						<el-input  v-model="ruleForm.mima" :readonly="ro.mima" autocomplete="off" placeholder="密码"  type="password"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='huanzhe'">
						<el-input  v-model="ruleForm.mima2" autocomplete="off" placeholder="确认密码" type="password" :readonly="ro.mima" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='huanzhe'">
						<el-input  v-model="ruleForm.xingming" :readonly="ro.xingming" autocomplete="off" placeholder="姓名"  type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='huanzhe'">
						<el-select filterable v-model="ruleForm.xingbie" placeholder="请选择性别" :disabled="ro.xingbie">
							<el-option
								v-for="(item,index) in huanzhexingbieOptions"
								v-bind:key="index"
								:label="item"
								:value="item">
							</el-option>
						</el-select>
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='huanzhe'">
						<el-input  v-model.number="ruleForm.nianling" :readonly="ro.nianling" autocomplete="off" placeholder="年龄"  type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='huanzhe'">
						<file-upload
							tip="点击上传头像"
							action="file/upload"
							:limit="3"
							:multiple="true"
							:fileUrls="ruleForm.touxiang?ruleForm.touxiang:''"
							@change="huanzhetouxiangUploadChange"
						></file-upload>
					</el-form-item>
					<el-form-item class="list-item email" v-if="tableName=='huanzhe'">
						<div style="display: flex;flex: 1;">
							<input v-model="ruleForm.mobile" autocomplete="off" placeholder="手机号"/>
							<button v-if="isEndFlag" type="success" class="register-code" @click="sendsmscode()">发送验证码</button>
							<button v-if="!isEndFlag" type="success" class="register-code" disabled="disabled">{{SecondToDate}}</button>
						</div>
					</el-form-item>
					<el-form-item class="list-item email-code" v-if="tableName=='huanzhe'">
						<el-input  v-model="smscode" autocomplete="off" placeholder="验证码" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yisheng'">
						<el-input  v-model="ruleForm.yishengzhanghao" :readonly="ro.yishengzhanghao" autocomplete="off" placeholder="医生账号"  type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yisheng'">
						<el-input  v-model="ruleForm.mima" :readonly="ro.mima" autocomplete="off" placeholder="密码"  type="password"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yisheng'">
						<el-input  v-model="ruleForm.mima2" autocomplete="off" placeholder="确认密码" type="password" :readonly="ro.mima" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yisheng'">
						<el-input  v-model="ruleForm.yishengxingming" :readonly="ro.yishengxingming" autocomplete="off" placeholder="医生姓名"  type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yisheng'">
						<el-select filterable v-model="ruleForm.keshi" placeholder="请选择科室" :disabled="ro.keshi">
							<el-option
								v-for="(item,index) in yishengkeshiOptions"
								v-bind:key="index"
								:label="item"
								:value="item">
							</el-option>
						</el-select>
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yisheng'">
						<el-input  v-model="ruleForm.zhicheng" :readonly="ro.zhicheng" autocomplete="off" placeholder="职称"  type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yisheng'">
						<el-input  v-model="ruleForm.lianxifangshi" :readonly="ro.lianxifangshi" autocomplete="off" placeholder="联系方式"  type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yisheng'">
						<file-upload
							tip="点击上传头像"
							action="file/upload"
							:limit="3"
							:multiple="true"
							:fileUrls="ruleForm.touxiang?ruleForm.touxiang:''"
							@change="yishengtouxiangUploadChange"
						></file-upload>
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yisheng'">
						<file-upload
							tip="点击上传医师资质"
							action="file/upload"
							:limit="3"
							:multiple="true"
							:fileUrls="ruleForm.yishizizhi?ruleForm.yishizizhi:''"
							@change="yishengyishizizhiUploadChange"
						></file-upload>
					</el-form-item>
					<div class="register-btn">
						<div class="register-btn1">
							<button type="button" class="r-btn" @click="login()">注册</button>
						</div>
						<div class="register-btn2">
							<div class="r-login" @click="close()">已有账号，立即登录</div>
						</div>
					</div>
				</div>
			</el-form>
		</div>
	</div>
</template>

<script>
	import 'animate.css'
export default {
	data() {
		return {
			ruleForm: {
			},
			forgetForm: {},
            pageFlag : '',
			tableName:"",
			rules: {},
			ro: {},
            smscode:'',
			// 倒计时时间
			count: 60,
			// 倒计时定时器
			inter: null,
			// 倒计时是否结束
			isEndFlag: true,
            huanzhexingbieOptions: [],
            yishengkeshiOptions: [],
			indexBgUrl: '',
		};
	},
	computed: {
		SecondToDate: function() {
			var time = this.count;
			if (null != time && "" != time) {
				time = parseInt(time) + "秒后重发";
			}
			return time;
		}
	},
	mounted(){
		this.pageFlag = this.$route.query.pageFlag
		if(this.$route.query.pageFlag=='register'){
			
			let table = this.$storage.get("loginTable");
			this.tableName = table;
			if(this.tableName=='huanzhe'){
				this.ruleForm = {
					zhanghao: '',
					mima: '',
					xingming: '',
					xingbie: '',
					nianling: '',
					touxiang: '',
					mobile: '',
				}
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
				this.ruleForm = {
					yishengzhanghao: '',
					mima: '',
					yishengxingming: '',
					keshi: '',
					zhicheng: '',
					lianxifangshi: '',
					zhuanzhang: '',
					touxiang: '',
					yishizizhi: '',
					sfsh: '',
					shhf: '',
				}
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
			if ('huanzhe' == this.tableName) {
				this.rules.zhanghao = [{ required: true, message: '请输入账号', trigger: 'blur' }]
			}
			if ('huanzhe' == this.tableName) {
				this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }]
			}
			if ('huanzhe' == this.tableName) {
				this.rules.xingming = [{ required: true, message: '请输入姓名', trigger: 'blur' }]
			}
			if ('yisheng' == this.tableName) {
				this.rules.yishengzhanghao = [{ required: true, message: '请输入医生账号', trigger: 'blur' }]
			}
			if ('yisheng' == this.tableName) {
				this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }]
			}
			if ('yisheng' == this.tableName) {
				this.rules.yishengxingming = [{ required: true, message: '请输入医生姓名', trigger: 'blur' }]
			}
			if ('yisheng' == this.tableName) {
				this.rules.keshi = [{ required: true, message: '请输入科室', trigger: 'blur' }]
			}
			if ('yisheng' == this.tableName) {
				this.rules.zhicheng = [{ required: true, message: '请输入职称', trigger: 'blur' }]
			}
			if ('yisheng' == this.tableName) {
				this.rules.lianxifangshi = [{ required: true, message: '请输入联系方式', trigger: 'blur' }]
			}
			if ('yisheng' == this.tableName) {
				this.rules.zhuanzhang = [{ required: true, message: '请输入专长', trigger: 'blur' }]
			}
			this.huanzhexingbieOptions = "男,女".split(',')
			this.$http({
				url: `option/keshixinxi/keshi`,
				method: "get",
			}).then(({ data }) => {
				if (data && data.code === 0) {
					this.yishengkeshiOptions = data.data;
				} else {
					this.$message.error(data.msg);
				}
			});
		}
	},
	created() {
		this.$http.get('config/info?name=bRegisterBackgroundImg',).then(rs=>{this.indexBgUrl = rs.data.data?rs.data.data.value:''})
	},
	destroyed() {
		  	},
	methods: {
		changeRules(name){
			if(this.rules[name]){
				return true
			}
			return false
		},
		// 获取uuid
		getUUID () {
			return new Date().getTime();
		},
		close(){
			this.$router.push({ path: "/login" });
		},
        huanzhetouxiangUploadChange(fileUrls) {
            this.ruleForm.touxiang = fileUrls;
        },
        yishengtouxiangUploadChange(fileUrls) {
            this.ruleForm.touxiang = fileUrls;
        },
        yishengyishizizhiUploadChange(fileUrls) {
            this.ruleForm.yishizizhi = fileUrls;
        },

        // 多级联动参数

		sendsmscode() {
			if(!this.ruleForm.mobile){
				this.$message.error(`手机号码不能为空`);
				return
			}
			if(this.ruleForm.mobile&&(!this.$validate.isMobile(this.ruleForm.mobile))){
				this.$message.error(`请输入正确的手机格式`);
				return
			}
			this.isEndFlag = false;
			var _this = this;
			this.inter = window.setInterval(function() {
				_this.count = _this.count - 1;
				if (_this.count <= 0) {
					window.clearInterval(_this.inter);
					_this.isEndFlag = true;
					_this.count=60;
				}
			}, 1000);
			this.$http({
				url: `${this.tableName}/sendsms?mobile=`+this.ruleForm.mobile,
				method: "get",
				params: {}
			}).then(({ data }) => {
				if (data && data.code === 0) {
					this.$message.success(`发送成功`);
				} else {
					this.$message.error(data.msg)
				}
			});
		},

		// 注册
		login() {
			var url=this.tableName+"/register";
			if((!this.ruleForm.zhanghao) && `huanzhe` == this.tableName){
				this.$message.error(`账号不能为空`);
				return
			}
			if((!this.ruleForm.mima) && `huanzhe` == this.tableName){
				this.$message.error(`密码不能为空`);
				return
			}
			if((this.ruleForm.mima!=this.ruleForm.mima2) && `huanzhe` == this.tableName){
				this.$message.error(`两次密码输入不一致`);
				return
			}
			if((!this.ruleForm.xingming) && `huanzhe` == this.tableName){
				this.$message.error(`姓名不能为空`);
				return
			}
			if(`huanzhe` == this.tableName && this.ruleForm.nianling &&(!this.$validate.isIntNumer(this.ruleForm.nianling))){
				this.$message.error(`年龄应输入整数`);
				return
			}
            if(this.ruleForm.touxiang!=null) {
                this.ruleForm.touxiang = this.ruleForm.touxiang.replace(new RegExp(this.$base.url,"g"),"");
            }
			if(`huanzhe` == this.tableName && this.ruleForm.mobile &&(!this.$validate.isMobile(this.ruleForm.mobile))){
				this.$message.error(`手机号应输入手机格式`);
				return
			}
			if(`huanzhe` == this.tableName ){
				url=this.tableName+"/register?smscode="+this.smscode;
				if(this.ruleForm.mobile&&(!this.$validate.isMobile(this.ruleForm.mobile))){
					this.$message.error(`请输入正确的手机格式`);
					return
				}
			}
			if((!this.smscode) && `huanzhe` == this.tableName){
				this.$message.error(`验证码不能为空`);
				return
			}
			  if(this.tableName=='yisheng'){
				  this.ruleForm.sfsh = '待审核'
			  }
			if((!this.ruleForm.yishengzhanghao) && `yisheng` == this.tableName){
				this.$message.error(`医生账号不能为空`);
				return
			}
			if((!this.ruleForm.mima) && `yisheng` == this.tableName){
				this.$message.error(`密码不能为空`);
				return
			}
			if((this.ruleForm.mima!=this.ruleForm.mima2) && `yisheng` == this.tableName){
				this.$message.error(`两次密码输入不一致`);
				return
			}
			if((!this.ruleForm.yishengxingming) && `yisheng` == this.tableName){
				this.$message.error(`医生姓名不能为空`);
				return
			}
			if((!this.ruleForm.keshi) && `yisheng` == this.tableName){
				this.$message.error(`科室不能为空`);
				return
			}
			if((!this.ruleForm.zhicheng) && `yisheng` == this.tableName){
				this.$message.error(`职称不能为空`);
				return
			}
			if((!this.ruleForm.lianxifangshi) && `yisheng` == this.tableName){
				this.$message.error(`联系方式不能为空`);
				return
			}
			if(`yisheng` == this.tableName && this.ruleForm.lianxifangshi &&(!this.$validate.isMobile(this.ruleForm.lianxifangshi))){
				this.$message.error(`联系方式应输入手机格式`);
				return
			}
            if(this.ruleForm.touxiang!=null) {
                this.ruleForm.touxiang = this.ruleForm.touxiang.replace(new RegExp(this.$base.url,"g"),"");
            }
            if(this.ruleForm.yishizizhi!=null) {
                this.ruleForm.yishizizhi = this.ruleForm.yishizizhi.replace(new RegExp(this.$base.url,"g"),"");
            }
			this.$http({
				url: url,
				method: "post",
				data:this.ruleForm
			}).then(({ data }) => {
				if (data && data.code === 0) {
					this.$message({
						message: "注册成功",
						type: "success",
						duration: 1500,
						onClose: () => {
							this.$router.replace({ path: "/login" });
						}
					});
				} else {
					this.$message.error(data.msg);
				}
			});
		},
	}
};
</script>

<style lang="scss" scoped>
.register-container {
	position: relative;
	background: url(http://codegen.caihongy.cn/20250914/493598f66b0f49e7bb675f59c71a6ef8.png) no-repeat center center / 100% 100%;
	background: url(http://codegen.caihongy.cn/20250914/493598f66b0f49e7bb675f59c71a6ef8.png) no-repeat center center / 100% 100%;
	display: flex;
	width: 100%;
	min-height: 100vh;
	justify-content: flex-end;
	align-items: center;
	position: relative !important;
	.rgs-form {
		.rgs-form2 {
		padding: 0 40px;
		margin: auto;
		align-content: center;
		background: none;
		display: flex;
		width: 100%;
		align-items: center;
		flex-wrap: wrap;
		}
		border-radius: 10px;
		padding: 75px 35px;
		margin: 0 208px 0 0;
		z-index: 1;
		background: url(http://codegen.caihongy.cn/20250914/6f34c6f3174d4e8184c0f041a4bfafaa.png) no-repeat  center center / 100% 100%;
		width: 723px;
		.title {
			margin: 0px 0 20px 0;
			color: #216CF6;
			font-weight: 600;
			width: 100%;
			font-size: 22px;
			line-height: 40px;
			text-align: center;
		}
		.list-item {
			border-radius: 0px;
			padding: 0px;
			margin: 0px auto 20px;
			background: none;
			width: 100%;
			/deep/ .el-form-item__content {
				display: block;
			}
			.el-input {
				width: 100%;
			}
			.el-input /deep/ .el-input__inner {
				border: 1px solid #DADFE6;
				border-radius: 4px;
				padding: 0 10px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				color: #333;
				background: #fff;
				flex: 1;
				width: 100%;
				font-size: 16px;
				height: 64px;
			}
			.el-input /deep/ .el-input__inner:focus {
				border: 1px solid #DADFE6;
				border-radius: 4px;
				padding: 0 10px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				color: #333;
				background: #fff;
				flex: 1;
				width: 100%;
				font-size: 16px;
				height: 64px;
			}
			.el-input-number {
				width: 100%;
			}
			.el-input-number /deep/ .el-input__inner {
				text-align: center;
				border: 1px solid #DADFE6;
				border-radius: 4px;
				padding: 0 10px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				color: #333;
				background: #fff;
				flex: 1;
				width: 100%;
				font-size: 16px;
				height: 64px;
			}
			.el-input-number /deep/ .el-input__inner:focus {
				border: 1px solid #DADFE6;
				border-radius: 4px;
				padding: 0 10px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				color: #333;
				background: #fff;
				flex: 1;
				width: 100%;
				font-size: 16px;
				height: 64px;
			}
			.el-input-number /deep/ .el-input-number__decrease {
				display: none;
			}
			.el-input-number /deep/ .el-input-number__increase {
				display: none;
			}
			.el-select {
				width: 100%;
			}
			.el-select /deep/ .el-input__inner {
				border: 1px solid #DADFE6;
				border-radius: 4px;
				padding: 0 10px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				color: #333;
				background: #fff;
				flex: 1;
				width: 100%;
				font-size: 16px;
				height: 64px;
			}
			.el-select /deep/ .el-input__inner:focus {
				border: 1px solid #DADFE6;
				border-radius: 4px;
				padding: 0 10px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				color: #333;
				background: #fff;
				flex: 1;
				width: 100%;
				font-size: 16px;
				height: 64px;
			}
			.el-date-editor {
				width: 100%;
			}
			.el-date-editor /deep/ .el-input__inner {
				border: 1px solid #DADFE6;
				border-radius: 4px;
				padding: 0 30px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				color: #333;
				background: #fff;
				flex: 1;
				width: 100%;
				font-size: 16px;
				height: 64px;
			}
			.el-date-editor /deep/ .el-input__inner:focus {
				border: 1px solid #DADFE6;
				border-radius: 4px;
				padding: 0 30px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				color: #333;
				background: #fff;
				flex: 1;
				width: 100%;
				font-size: 16px;
				height: 64px;
			}
			.el-date-editor.el-input {
				width: 100%;
			}
			/deep/ .el-upload--picture-card {
				background: transparent;
				border: 0;
				border-radius: 0;
				width: auto;
				height: auto;
				line-height: initial;
				vertical-align: middle;
			}
			/deep/ .upload .upload-img {
				border: 1px solid #ddd;
				cursor: pointer;
				border-radius: 4px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				margin: 5px 0 0;
				color: #999;
				background: #fff;
				width: 90px;
				font-size: 26px;
				line-height: 64px;
				text-align: center;
				height: 64px;
			}
			/deep/ .el-upload-list .el-upload-list__item {
				border: 1px solid #ddd;
				cursor: pointer;
				border-radius: 4px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				margin: 5px 0 0;
				color: #999;
				background: #fff;
				width: 90px;
				font-size: 26px;
				line-height: 64px;
				text-align: center;
				height: 64px;
			}
			/deep/ .el-upload .el-icon-plus {
				border: 1px solid #ddd;
				cursor: pointer;
				border-radius: 4px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				margin: 5px 0 0;
				color: #999;
				background: #fff;
				width: 90px;
				font-size: 26px;
				line-height: 64px;
				text-align: center;
				height: 64px;
			}
			/deep/ .el-upload__tip {
				margin: 0;
				color: #666;
				font-size: 16px;
			}
			/deep/ .el-input__inner::placeholder {
				color: #123;
				font-size: 16px;
			}
			.required {
				position: relative;
			}
			.required::after{
				color: red;
				left: 120px;
				position: absolute;
				content: "*";
			}
			.editor {
				border: 1px solid #DADFE6;
				border-radius: 4px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				background: #fff;
				width: 100%;
				min-width: 100%;
				height: auto;
			}
			.editor>.avatar-uploader {
				line-height: 0;
				height: 0;
			}
		}
		.list-item.email {
			input {
				border-radius: 4px 0 0 4px;
				padding: 0 10px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				color: #333;
				background: #fff;
				width: 100%;
				font-size: 16px;
				border-color: #eee;
				border-width: 0 0 1px;
				border-style: solid;
				height: 64px;
			}
			input:focus {
				border-radius: 4px 0 0 4px;
				padding: 0 10px;
				box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
				color: #333;
				background: #fff;
				width: 100%;
				font-size: 16px;
				border-color: #eee;
				border-width: 0 0 1px;
				border-style: solid;
				height: 48px;
			}
			input::placeholder {
				color: #123;
				font-size: 16px;
			}
			button {
				cursor: pointer;
				border-radius: 0 4px 4px   0px ;
				color: #fff;
				background: linear-gradient( 135deg, #087FF3 0%, #32B2F3 100%);
				display: flex;
				width: 180px;
				border-color: #acacac;
				border-width: 0;
				justify-content: center;
				align-items: center;
				border-style: solid;
				height: 64px;
			}
			button:hover {
				opacity: 1;
			}
		}
		.register-btn {
			padding: 0;
			display: flex;
			width: 100%;
			justify-content: center;
			flex-wrap: wrap;
		}
		.register-btn1 {
			padding: 0;
			margin: 0 50px 0 0;
			width: 100%;
			text-align: center;
		}
		.register-btn2 {
			padding: 0;
			margin: 0;
			width: 100%;
		}
		.r-btn {
			border: 1px solid #B2F9F0;
			cursor: pointer;
			padding: 0 24px;
			margin: 0 0 15px;
			color: #FEFEF6;
			font-weight: bold;
			font-size: 18px;
			border-radius: 24px;
			box-shadow: inset 0px -6px 6px 1px #3EE3F9;
			outline: none;
			background: linear-gradient( 135deg, #087FF3 0%, #32B2F3 100%);
			width: 100%;
			height: 47px;
		}
		.r-btn:hover {
			opacity: 0.5;
		}
		.r-login {
			cursor: pointer;
			border-radius: 4px;
			margin: 10px auto;
			outline: none;
			color: #0D1818;
			font-weight: bold;
			width: 100%;
			font-size: 16px;
			line-height: 47px;
			text-align: center;
			height: 47px;
		}
		.r-login:hover {
			opacity: 0.8;
		}
	}
}
	
	::-webkit-scrollbar {
	  display: none;
	}
</style>
