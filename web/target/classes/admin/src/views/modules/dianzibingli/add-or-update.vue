























<template>
	<div class="addEdit-block">
		<el-form
			class="add-update-preview"
			ref="ruleForm"
			:model="ruleForm"
			:rules="rules"
			label-width="180px"
		>
			<template >
				<el-form-item class="input" v-if="type!='info'" label="病历编号" prop="binglibianhao" >
					<el-input v-model="ruleForm.binglibianhao" placeholder="病历编号" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-else-if="ruleForm.binglibianhao" label="病历编号" prop="binglibianhao" >
					<el-input v-model="ruleForm.binglibianhao" placeholder="病历编号" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="账号" prop="zhanghao" >
					<el-input v-model="ruleForm.zhanghao" placeholder="账号" clearable  :readonly="ro.zhanghao"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="账号" prop="zhanghao" >
					<el-input v-model="ruleForm.zhanghao" placeholder="账号" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="姓名" prop="xingming" >
					<el-input v-model="ruleForm.xingming" placeholder="姓名" clearable  :readonly="ro.xingming"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="姓名" prop="xingming" >
					<el-input v-model="ruleForm.xingming" placeholder="姓名" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="年龄" prop="nianling" >
					<el-input v-model="ruleForm.nianling" placeholder="年龄" clearable  :readonly="ro.nianling"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="年龄" prop="nianling" >
					<el-input v-model="ruleForm.nianling" placeholder="年龄" readonly></el-input>
				</el-form-item>
				<el-form-item class="upload" v-if="type!='info' && !ro.binglifengmian" label="病历封面" prop="binglifengmian" >
					<file-upload
						tip="点击上传病历封面"
						action="file/upload"
						:limit="3"
						:disabled="ro.binglifengmian"
						:multiple="true"
						:fileUrls="ruleForm.binglifengmian?ruleForm.binglifengmian:''"
						@change="binglifengmianUploadChange"
					></file-upload>
				</el-form-item>
				<el-form-item class="upload" v-else-if="ruleForm.binglifengmian" label="病历封面" prop="binglifengmian" >
					<img v-if="ruleForm.binglifengmian.substring(0,4)=='http'&&ruleForm.binglifengmian.split(',w').length>1" class="upload-img" style="margin-right:20px;" v-bind:key="index" :src="ruleForm.binglifengmian" width="100" height="100">
					<img v-else-if="ruleForm.binglifengmian.substring(0,4)=='http'" class="upload-img" style="margin-right:20px;" v-bind:key="index" :src="ruleForm.binglifengmian.split(',')[0]" width="100" height="100">
					<img v-else class="upload-img" style="margin-right:20px;" v-bind:key="index" v-for="(item,index) in ruleForm.binglifengmian.split(',')" :src="$base.url+item" width="100" height="100">
				</el-form-item>
				<el-form-item class="date" v-if="type!='info'" label="就诊日期" prop="jiuzhenriqi" >
					<el-date-picker
						value-format="yyyy-MM-dd HH:mm:ss"
						v-model="ruleForm.jiuzhenriqi" 
						type="datetime"
						:readonly="ro.jiuzhenriqi"
						placeholder="就诊日期"
					></el-date-picker>
				</el-form-item>
				<el-form-item class="input" v-else-if="ruleForm.jiuzhenriqi" label="就诊日期" prop="jiuzhenriqi" >
					<el-input v-model="ruleForm.jiuzhenriqi" placeholder="就诊日期" readonly></el-input>
				</el-form-item>
				<el-form-item class="fileupload" v-if="type!='info'&& !ro.jianchabaogao" label="检查报告" prop="jianchabaogao" >
					<file-upload
						tip="点击上传检查报告"
						action="file/upload"
						:limit="1"
						:type="3"
						:multiple="true"
						:disabled="ro.jianchabaogao"
						:fileUrls="ruleForm.jianchabaogao?ruleForm.jianchabaogao:''"
						@change="jianchabaogaoUploadChange"
					></file-upload>
				</el-form-item>  
				<el-form-item v-else-if="ruleForm.jianchabaogao" label="检查报告" prop="jianchabaogao" >
					<el-button class="downBtn" type="text" size="small" @click="download($base.url+ruleForm.jianchabaogao)">
						<span class="icon iconfont icon-xiazai7"></span>
						下载
					</el-button>
				</el-form-item>
				<el-form-item v-else-if="!ruleForm.jianchabaogao" label="检查报告" prop="jianchabaogao" >
					<el-button class="unBtn" type="text" size="small">
						<span class="icon iconfont icon-jubao"></span>
						暂无
					</el-button>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="医生账号" prop="yishengzhanghao" >
					<el-input v-model="ruleForm.yishengzhanghao" placeholder="医生账号" clearable  :readonly="ro.yishengzhanghao"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="医生账号" prop="yishengzhanghao" >
					<el-input v-model="ruleForm.yishengzhanghao" placeholder="医生账号" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="医生姓名" prop="yishengxingming" >
					<el-input v-model="ruleForm.yishengxingming" placeholder="医生姓名" clearable  :readonly="ro.yishengxingming"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="医生姓名" prop="yishengxingming" >
					<el-input v-model="ruleForm.yishengxingming" placeholder="医生姓名" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="联系方式" prop="lianxifangshi" >
					<el-input v-model="ruleForm.lianxifangshi" placeholder="联系方式" clearable  :readonly="ro.lianxifangshi"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="联系方式" prop="lianxifangshi" >
					<el-input v-model="ruleForm.lianxifangshi" placeholder="联系方式" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="科室" prop="keshi" >
					<el-input v-model="ruleForm.keshi" placeholder="科室" clearable  :readonly="ro.keshi"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="科室" prop="keshi" >
					<el-input v-model="ruleForm.keshi" placeholder="科室" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="职称" prop="zhicheng" >
					<el-input v-model="ruleForm.zhicheng" placeholder="职称" clearable  :readonly="ro.zhicheng"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="职称" prop="zhicheng" >
					<el-input v-model="ruleForm.zhicheng" placeholder="职称" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="专长" prop="zhuanzhang" >
					<el-input v-model="ruleForm.zhuanzhang" placeholder="专长" clearable  :readonly="ro.zhuanzhang"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="专长" prop="zhuanzhang" >
					<el-input v-model="ruleForm.zhuanzhang" placeholder="专长" readonly></el-input>
				</el-form-item>
			</template>
			<el-form-item class="textarea" v-if="type!='info'" label="主诉" prop="zhusu" >
				<el-input
					style="min-width: 200px; max-width: 600px;"
					type="textarea"
					:rows="8"
					placeholder="主诉"
					v-model="ruleForm.zhusu" >
				</el-input>
			</el-form-item>
			<el-form-item v-else-if="ruleForm.zhusu" label="主诉" prop="zhusu"  class="textBox">
				<span class="text">{{ruleForm.zhusu}}</span>
			</el-form-item>
			<el-form-item class="textarea" v-if="type!='info'" label="现病史" prop="xianbingshi" >
				<el-input
					style="min-width: 200px; max-width: 600px;"
					type="textarea"
					:rows="8"
					placeholder="现病史"
					v-model="ruleForm.xianbingshi" >
				</el-input>
			</el-form-item>
			<el-form-item v-else-if="ruleForm.xianbingshi" label="现病史" prop="xianbingshi"  class="textBox">
				<span class="text">{{ruleForm.xianbingshi}}</span>
			</el-form-item>
			<el-form-item class="textarea" v-if="type!='info'" label="既往史" prop="jiwangshi" >
				<el-input
					style="min-width: 200px; max-width: 600px;"
					type="textarea"
					:rows="8"
					placeholder="既往史"
					v-model="ruleForm.jiwangshi" >
				</el-input>
			</el-form-item>
			<el-form-item v-else-if="ruleForm.jiwangshi" label="既往史" prop="jiwangshi"  class="textBox">
				<span class="text">{{ruleForm.jiwangshi}}</span>
			</el-form-item>
			<el-form-item class="textarea" v-if="type!='info'" label="过敏史" prop="guominshi" >
				<el-input
					style="min-width: 200px; max-width: 600px;"
					type="textarea"
					:rows="8"
					placeholder="过敏史"
					v-model="ruleForm.guominshi" >
				</el-input>
			</el-form-item>
			<el-form-item v-else-if="ruleForm.guominshi" label="过敏史" prop="guominshi"  class="textBox">
				<span class="text">{{ruleForm.guominshi}}</span>
			</el-form-item>
			<el-form-item class="textarea" v-if="type!='info'" label="个人史" prop="gerenshi" >
				<el-input
					style="min-width: 200px; max-width: 600px;"
					type="textarea"
					:rows="8"
					placeholder="个人史"
					v-model="ruleForm.gerenshi" >
				</el-input>
			</el-form-item>
			<el-form-item v-else-if="ruleForm.gerenshi" label="个人史" prop="gerenshi"  class="textBox">
				<span class="text">{{ruleForm.gerenshi}}</span>
			</el-form-item>
			<el-form-item class="textarea" v-if="type!='info'" label="家族史" prop="jiazushi" >
				<el-input
					style="min-width: 200px; max-width: 600px;"
					type="textarea"
					:rows="8"
					placeholder="家族史"
					v-model="ruleForm.jiazushi" >
				</el-input>
			</el-form-item>
			<el-form-item v-else-if="ruleForm.jiazushi" label="家族史" prop="jiazushi"  class="textBox">
				<span class="text">{{ruleForm.jiazushi}}</span>
			</el-form-item>
			<el-form-item class="textarea" v-if="type!='info'" label="检查结果" prop="jianchajieguo" >
				<el-input
					style="min-width: 200px; max-width: 600px;"
					type="textarea"
					:rows="8"
					placeholder="检查结果"
					v-model="ruleForm.jianchajieguo" >
				</el-input>
			</el-form-item>
			<el-form-item v-else-if="ruleForm.jianchajieguo" label="检查结果" prop="jianchajieguo"  class="textBox">
				<span class="text">{{ruleForm.jianchajieguo}}</span>
			</el-form-item>
			<el-form-item class="textarea" v-if="type!='info'" label="诊断结论" prop="zhenduanjielun" >
				<el-input
					style="min-width: 200px; max-width: 600px;"
					type="textarea"
					:rows="8"
					placeholder="诊断结论"
					v-model="ruleForm.zhenduanjielun" >
				</el-input>
			</el-form-item>
			<el-form-item v-else-if="ruleForm.zhenduanjielun" label="诊断结论" prop="zhenduanjielun"  class="textBox">
				<span class="text">{{ruleForm.zhenduanjielun}}</span>
			</el-form-item>
			<el-form-item class="textarea" v-if="type!='info'" label="护理建议" prop="hulijianyi" >
				<el-input
					style="min-width: 200px; max-width: 600px;"
					type="textarea"
					:rows="8"
					placeholder="护理建议"
					v-model="ruleForm.hulijianyi" >
				</el-input>
			</el-form-item>
			<el-form-item v-else-if="ruleForm.hulijianyi" label="护理建议" prop="hulijianyi"  class="textBox">
				<span class="text">{{ruleForm.hulijianyi}}</span>
			</el-form-item>
			<el-form-item class="btn">
				<el-button class="btn3"  v-if="type!='info'" type="success" @click="onSubmit">
					<span class="icon iconfont icon-queren15"></span>
					提交
				</el-button>
				<el-button class="btn4" v-if="type!='info'" type="success" @click="back()">
					<span class="icon iconfont icon-guanbi2"></span>
					取消
				</el-button>
				<el-button class="btn5" v-if="type=='info'" type="success" @click="back()">
					<span class="icon iconfont icon-fanhui13"></span>
					返回
				</el-button>
			</el-form-item>
		</el-form>
    

	</div>
</template>
<script>
	export default {
		data() {
			return {
				id: '',
				type: '',
			
			
				ro:{
					binglibianhao : false,
					zhanghao : false,
					xingming : false,
					nianling : false,
					binglifengmian : false,
					jiuzhenriqi : false,
					zhusu : false,
					xianbingshi : false,
					jiwangshi : false,
					guominshi : false,
					gerenshi : false,
					jiazushi : false,
					jianchabaogao : false,
					jianchajieguo : false,
					zhenduanjielun : false,
					hulijianyi : false,
					yishengzhanghao : false,
					yishengxingming : false,
					lianxifangshi : false,
					keshi : false,
					zhicheng : false,
					zhuanzhang : false,
					crossuserid : false,
					crossrefid : false,
				},
			
				ruleForm: {
					binglibianhao: this.getUUID(),
					zhanghao: '',
					xingming: '',
					nianling: '',
					binglifengmian: '',
					jiuzhenriqi: '',
					zhusu: '',
					xianbingshi: '',
					jiwangshi: '',
					guominshi: '',
					gerenshi: '',
					jiazushi: '',
					jianchabaogao: '',
					jianchajieguo: '',
					zhenduanjielun: '',
					hulijianyi: '',
					yishengzhanghao: '',
					yishengxingming: '',
					lianxifangshi: '',
					keshi: '',
					zhicheng: '',
					zhuanzhang: '',
					crossuserid: '',
					crossrefid: '',
				},

				rules: {
					binglibianhao: [
					],
					zhanghao: [
					],
					xingming: [
					],
					nianling: [
					],
					binglifengmian: [
					],
					jiuzhenriqi: [
					],
					zhusu: [
					],
					xianbingshi: [
					],
					jiwangshi: [
					],
					guominshi: [
					],
					gerenshi: [
					],
					jiazushi: [
					],
					jianchabaogao: [
					],
					jianchajieguo: [
					],
					zhenduanjielun: [
					],
					hulijianyi: [
					],
					yishengzhanghao: [
					],
					yishengxingming: [
					],
					lianxifangshi: [
					],
					keshi: [
					],
					zhicheng: [
					],
					zhuanzhang: [
					],
					crossuserid: [
					],
					crossrefid: [
					],
				},
			};
		},
		props: ["parent"],
		computed: {
			sessionForm() {
				return JSON.parse(this.$storage.getObj('userForm'))
			},
			sessionTable() {
				return this.$storage.get('sessionTable')
			},



		},
		components: {
		},
		created() {
			this.ruleForm.jiuzhenriqi = this.getCurDateTime()
		},
		methods: {
			// 下载
			download(file){
				window.open(`${file}`)
			},
			// 初始化
			init(id,type ) {
				if (id) {
					this.id = id;
					this.type = type;
				}
				if(this.type=='info'||this.type=='else'||this.type=='msg'){
					this.info(id);
				}else if(this.type=='logistics'){
					for(let x in this.ro) {
						this.ro[x] = true
					}
					this.logistics=false;
					this.info(id);
				}else if(this.type=='cross'){
					var obj = this.$storage.getObj('crossObj');
					for (var o in obj){
						if(o=='binglibianhao'){
							this.ruleForm.binglibianhao = obj[o];
							this.ro.binglibianhao = true;
							continue;
						}
						if(o=='zhanghao'){
							this.ruleForm.zhanghao = obj[o];
							this.ro.zhanghao = true;
							continue;
						}
						if(o=='xingming'){
							this.ruleForm.xingming = obj[o];
							this.ro.xingming = true;
							continue;
						}
						if(o=='nianling'){
							this.ruleForm.nianling = obj[o];
							this.ro.nianling = true;
							continue;
						}
						if(o=='binglifengmian'){
							this.ruleForm.binglifengmian = obj[o];
							this.ro.binglifengmian = true;
							continue;
						}
						if(o=='jiuzhenriqi'){
							this.ruleForm.jiuzhenriqi = obj[o];
							this.ro.jiuzhenriqi = true;
							continue;
						}
						if(o=='zhusu'){
							this.ruleForm.zhusu = obj[o];
							this.ro.zhusu = true;
							continue;
						}
						if(o=='xianbingshi'){
							this.ruleForm.xianbingshi = obj[o];
							this.ro.xianbingshi = true;
							continue;
						}
						if(o=='jiwangshi'){
							this.ruleForm.jiwangshi = obj[o];
							this.ro.jiwangshi = true;
							continue;
						}
						if(o=='guominshi'){
							this.ruleForm.guominshi = obj[o];
							this.ro.guominshi = true;
							continue;
						}
						if(o=='gerenshi'){
							this.ruleForm.gerenshi = obj[o];
							this.ro.gerenshi = true;
							continue;
						}
						if(o=='jiazushi'){
							this.ruleForm.jiazushi = obj[o];
							this.ro.jiazushi = true;
							continue;
						}
						if(o=='jianchabaogao'){
							this.ruleForm.jianchabaogao = obj[o];
							this.ro.jianchabaogao = true;
							continue;
						}
						if(o=='jianchajieguo'){
							this.ruleForm.jianchajieguo = obj[o];
							this.ro.jianchajieguo = true;
							continue;
						}
						if(o=='zhenduanjielun'){
							this.ruleForm.zhenduanjielun = obj[o];
							this.ro.zhenduanjielun = true;
							continue;
						}
						if(o=='hulijianyi'){
							this.ruleForm.hulijianyi = obj[o];
							this.ro.hulijianyi = true;
							continue;
						}
						if(o=='yishengzhanghao'){
							this.ruleForm.yishengzhanghao = obj[o];
							this.ro.yishengzhanghao = true;
							continue;
						}
						if(o=='yishengxingming'){
							this.ruleForm.yishengxingming = obj[o];
							this.ro.yishengxingming = true;
							continue;
						}
						if(o=='lianxifangshi'){
							this.ruleForm.lianxifangshi = obj[o];
							this.ro.lianxifangshi = true;
							continue;
						}
						if(o=='keshi'){
							this.ruleForm.keshi = obj[o];
							this.ro.keshi = true;
							continue;
						}
						if(o=='zhicheng'){
							this.ruleForm.zhicheng = obj[o];
							this.ro.zhicheng = true;
							continue;
						}
						if(o=='zhuanzhang'){
							this.ruleForm.zhuanzhang = obj[o];
							this.ro.zhuanzhang = true;
							continue;
						}
						if(o=='crossuserid'){
							this.ruleForm.crossuserid = obj[o];
							this.ro.crossuserid = true;
							continue;
						}
						if(o=='crossrefid'){
							this.ruleForm.crossrefid = obj[o];
							this.ro.crossrefid = true;
							continue;
						}
					}
				}
				// 获取用户信息
				this.$http({
					url: `${this.sessionTable}/session`,
					method: "get"
				}).then(({ data }) => {
					if (data && data.code === 0) {
						var json = data.data;
						if(((json.yishengzhanghao!=''&&json.yishengzhanghao) || json.yishengzhanghao==0) && this.sessionTable!="users"){
							this.ruleForm.yishengzhanghao = json.yishengzhanghao
							this.ro.yishengzhanghao = true;
						}
						if(((json.yishengxingming!=''&&json.yishengxingming) || json.yishengxingming==0) && this.sessionTable!="users"){
							this.ruleForm.yishengxingming = json.yishengxingming
							this.ro.yishengxingming = true;
						}
						if(((json.lianxifangshi!=''&&json.lianxifangshi) || json.lianxifangshi==0) && this.sessionTable!="users"){
							this.ruleForm.lianxifangshi = json.lianxifangshi
							this.ro.lianxifangshi = true;
						}
						if(((json.keshi!=''&&json.keshi) || json.keshi==0) && this.sessionTable!="users"){
							this.ruleForm.keshi = json.keshi
							this.ro.keshi = true;
						}
						if(((json.zhicheng!=''&&json.zhicheng) || json.zhicheng==0) && this.sessionTable!="users"){
							this.ruleForm.zhicheng = json.zhicheng
							this.ro.zhicheng = true;
						}
						if(((json.zhuanzhang!=''&&json.zhuanzhang) || json.zhuanzhang==0) && this.sessionTable!="users"){
							this.ruleForm.zhuanzhang = json.zhuanzhang
							this.ro.zhuanzhang = true;
						}
					} else {
						this.$message.error(data.msg);
					}
				});
			
			},
			// 多级联动参数

			info(id) {
				this.$http({
					url: `dianzibingli/info/${id}`,
					method: "get"
				}).then(({ data }) => {
					if (data && data.code === 0) {
						this.ruleForm = data.data;
						//解决前台上传图片后台不显示的问题
						let reg=new RegExp('../../../upload','g')//g代表全部
					} else {
						this.$message.error(data.msg);
					}
				});
			},

			// 提交
			async onSubmit() {
					if(this.ruleForm.binglibianhao) {
						this.ruleForm.binglibianhao = String(this.ruleForm.binglibianhao)
					}
					if(this.ruleForm.binglifengmian!=null) {
						this.ruleForm.binglifengmian = this.ruleForm.binglifengmian.replace(new RegExp(this.$base.url,"g"),"");
					}
					if(this.ruleForm.jianchabaogao!=null) {
						this.ruleForm.jianchabaogao = this.ruleForm.jianchabaogao.replace(new RegExp(this.$base.url,"g"),"");
					}
					var objcross = this.$storage.getObj('crossObj');
					//更新跨表属性
					var crossuserid;
					var crossrefid;
					var crossoptnum;
					var finishNum = 0;
					if(!this.ruleForm.id) {
						delete this.ruleForm.userid
					}
					await this.$refs["ruleForm"].validate(async valid => {
						if (valid) {
							if(this.type=='cross'){
								var statusColumnName = this.$storage.get('statusColumnName');
								var statusColumnValue = this.$storage.get('statusColumnValue');
								if(statusColumnName!='') {
									var obj = this.$storage.getObj('crossObj');
									if(statusColumnName && !statusColumnName.startsWith("[")) {
										for (var o in obj){
											if(o==statusColumnName){
												obj[o] = statusColumnValue;
											}
										}
										var table = this.$storage.get('crossTable');
										await this.$http({
											url: `${table}/update`,
											method: "post",
											data: obj
										}).then(({ data }) => {});
									}
									else {
										crossuserid=this.$storage.get('userid');
										crossrefid=obj['id'];
										crossoptnum=this.$storage.get('statusColumnName');
										crossoptnum=crossoptnum.replace(/\[/,"").replace(/\]/,"");
									}
								}
								if(crossrefid && crossuserid) {
									this.ruleForm.crossuserid = crossuserid;
									this.ruleForm.crossrefid = crossrefid;
									let params = { 
										page: 1, 
										limit: 10, 
										crossuserid:this.ruleForm.crossuserid,
										crossrefid:this.ruleForm.crossrefid,
									} 
									await this.$http({ 
										url: "dianzibingli/page", 
										method: "get", 
										params: params 
									}).then(({ 
										data 
									}) => { 
										if (data && data.code === 0) {
											finishNum = data.data.total
										}
									})
								}
								if(finishNum>=crossoptnum) {
									this.$message.error(this.$storage.get('tips'));
									return false;
								}
							}
							await this.$http({
								url: `dianzibingli/${!this.ruleForm.id ? "save" : "update"}`,
								method: "post",
								data: this.ruleForm
							}).then(async ({ data }) => {
								if (data && data.code === 0) {
									this.$message({
										message: "操作成功",
										type: "success",
										duration: 1500,
										onClose: () => {
											this.parent.showFlag = true;
											this.parent.addOrUpdateFlag = false;
											this.parent.dianzibingliCrossAddOrUpdateFlag = false;
											this.parent.search();
										}
									});
								} else {
									this.$message.error(data.msg);
								}
							});
						}
					});
			},
			// 获取uuid
			getUUID () {
				return new Date().getTime();
			},
			// 返回
			back() {
				this.parent.showFlag = true;
				this.parent.addOrUpdateFlag = false;
				this.parent.dianzibingliCrossAddOrUpdateFlag = false;
			},
			binglifengmianUploadChange(fileUrls) {
				this.ruleForm.binglifengmian = fileUrls;
			},
			jianchabaogaoUploadChange(fileUrls) {
				this.ruleForm.jianchabaogao = fileUrls;
			},
		}
	};
</script>
<style lang="scss" scoped>
	.addEdit-block {
		padding: 30px 30px 30px 30px;
		background: #DCEAF7;
		width: 100%;
	}
	.add-update-preview {
		border:  1px solid #FFFFFF;
		border-radius: 24px;
		padding: 30px;
		margin: 0;
		background: #F0F5FB;
		display: flex;
		width: 100%;
		flex-wrap: wrap;
	}
	.amap-wrapper {
		width: 100%;
		height: 500px;
	}
	
	.search-box {
		position: absolute;
	}
	
	.el-date-editor.el-input {
		width: auto;
	}
	.add-update-preview /deep/ .el-form-item {
		margin: 0 0 15px 0 ;
		display: flex;
		width: calc(50% - 0px);
	}
	.add-update-preview .el-form-item /deep/ .el-form-item__label {
		padding: 0 10px;
		color: #333333;
		white-space: nowrap;
		background: none;
		font-weight: 600;
		width: 180px;
		font-size: 16px;
		line-height: 64px;
		text-align: right;
		height: 64px;
	}
	
	.add-update-preview .el-form-item /deep/ .el-form-item__content {
		margin-left: auto !important;
		margin: auto !important;
		flex: 1;
		display: flex;
		width: 100%;
		justify-content: flex-start;
		align-items: flex-start;
		flex-wrap: wrap;
	}
	.add-update-preview /deep/ .el-form-item.editorBox {
		margin: 0 0 15px 0 ;
		display: flex;
		width: 100%;
	}
	.add-update-preview .el-form-item.editorBox /deep/ .el-form-item__label {
		padding: 0 10px;
		color: #333333;
		white-space: nowrap;
		font-weight: 600;
		width: 180px;
		font-size: 16px;
		line-height: 64px;
		text-align: right;
		height: 64px;
	}
	
	.add-update-preview .el-form-item.editorBox /deep/ .el-form-item__content {
		margin-left: auto !important;
		padding: 0;
		margin: auto !important;
		flex: 1;
		display: flex;
		width: 100%;
		justify-content: flex-start;
		align-items: flex-start;
		flex-wrap: wrap;
	}
	.add-update-preview /deep/.el-form-item.editorBox .editor {
		border-radius: 4px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		max-width: 100% !important;
		align-content: flex-start;
		flex: 1;
		background: #fff;
		display: flex;
		align-items: flex-start;
		flex-wrap: wrap;
		height: auto;
	}
	.add-update-preview /deep/.el-form-item.editorBox .editor .ql-toolbar {
		background: none;
		width: 100%;
	}
	.add-update-preview /deep/.el-form-item.editorBox .editor .ql-container {
		background: none;
		width: 100%;
		min-height: 200px;
	}
	.add-update-preview /deep/.el-form-item.editorBox .editor .ql-container .ql-blank::before {
		color: #999;
	}
	
	.add-update-preview /deep/ .el-form-item.textBox {
		margin: 0 0 15px 0 ;
		display: flex;
		width: calc(100% - 0px);
	}
	.add-update-preview .el-form-item.textBox /deep/ .el-form-item__label {
		padding: 0 10px;
		color: #333333;
		white-space: nowrap;
		font-weight: 500;
		width: 180px;
		font-size: 16px;
		line-height: 64px;
		text-align: right;
		height: 64px;
	}
	
	.add-update-preview .el-form-item.textBox /deep/ .el-form-item__content {
		margin-left: auto !important;
		padding: 0;
		margin: auto !important;
		flex: 1;
		display: flex;
		width: 100%;
		justify-content: flex-start;
		align-items: flex-start;
		flex-wrap: wrap;
	}
	.add-update-preview /deep/.el-form-item.textBox span.text {
		border: 1px solid #DADFE6;
		border-radius: 4px;
		padding: 12px 12px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		outline: none;
		color: #333;
		background: #fff;
		flex: 1;
		width: 100%;
		font-size: 16px;
		line-height: 30px;
		height: auto;
	}
	
	.add-update-preview .el-input {
		flex: 1;
	}
	.add-update-preview .el-input /deep/ .el-input__inner {
		border:  1px solid #DADFE6;
		border-radius: 4px;
		padding: 0 12px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		outline: none;
		color: #333;
		background: #FFFFFF;
		flex: 1;
		width: 100%;
		font-size: 16px;
		height: 64px;
	}
	.add-update-preview .el-input /deep/ .el-input__inner[readonly="readonly"] {
		border: 0px solid #DADFE6;
		border-radius: 4px;
		padding: 0 12px;
		box-shadow: none;
		outline: none;
		color: #666;
		background: none;
		flex: 1;
		width: 100%;
		font-size: 16px;
		height: 64px;
	}
	.add-update-preview .el-input-number {
		text-align: left;
		flex: 1;
	}
	.add-update-preview .el-input-number /deep/ .el-input__inner {
		text-align: left;
		border:  1px solid #DADFE6;
		border-radius: 4px;
		padding: 0 12px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		outline: none;
		color: #333;
		background: #FFFFFF;
		flex: 1;
		width: 100%;
		font-size: 16px;
		height: 64px;
	}
	.add-update-preview .el-input-number /deep/ .is-disabled .el-input__inner {
		text-align: left;
		border: 0px solid #DADFE6;
		border-radius: 4px;
		padding: 0 12px;
		box-shadow: none;
		outline: none;
		color: #666;
		background: none;
		flex: 1;
		width: 100%;
		font-size: 16px;
		height: 64px;
	}
	.add-update-preview .el-input-number /deep/ .el-input-number__decrease {
		display: none;
	}
	.add-update-preview .el-input-number /deep/ .el-input-number__increase {
		display: none;
	}
	.add-update-preview .el-select {
		width: auto;
		min-width: 100%;
	}
	.add-update-preview .el-select /deep/ .el-input__inner {
		border:  1px solid #DADFE6;
		border-radius: 4px;
		padding: 0 12px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		outline: none;
		color: #333;
		background: #FFFFFF;
		flex: 1;
		width: 100%;
		font-size: 16px;
		height: 64px;
	}
	.add-update-preview .el-select /deep/ .is-disabled .el-input__inner {
		border: 0px solid #DADFE6;
		border-radius: 4px;
		padding: 0 12px;
		box-shadow: none;
		outline: none;
		color: #666;
		background: none;
		flex: 1;
		width: 100%;
		font-size: 16px;
		height: 64px;
	}
	.add-update-preview .el-date-editor {
		width: auto;
		min-width: 100%;
	}
	.add-update-preview .el-date-editor /deep/ .el-input__inner {
		border:  1px solid #DADFE6;
		border-radius: 4px;
		padding: 0 30px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		outline: none;
		color: #333;
		background: #FFFFFF;
		flex: 1;
		width: 100%;
		font-size: 16px;
		height: 64px;
	}
	.add-update-preview .el-date-editor /deep/ .el-input__inner[readonly="readonly"] {
		border: 0px solid #DADFE6;
		border-radius: 4px;
		padding: 0 30px;
		box-shadow: none;
		outline: none;
		color: #333;
		background: none;
		flex: 1;
		width: 100%;
		font-size: 16px;
		height: 64px;
	}
	.add-update-preview .viewBtn {
		border: 1px solid #B2F9F0;
		border-radius: 4px;
		padding: 0 20px;
		box-shadow:  inset 0px -6px 6px 1px #3EE3F9;
		outline: none;
		color: #FFFFFF;
		background: linear-gradient( 135deg, #087FF3 0%, #32B2F3 100%);
		font-weight: bold;
		width: auto;
		font-size: 16px;
		min-width: 120px;
		height: 48px;
		.iconfont {
			margin: 0 2px;
			color: #fff;
			display: none;
			font-size: 14px;
			height: 40px;
		}
	}
	.add-update-preview .viewBtn:hover {
		opacity: 0.8;
	}
	.add-update-preview .downBtn {
		border: 1px solid #B2F9F0;
		border-radius: 4px;
		padding: 0 20px;
		box-shadow:  inset 0px -6px 6px 1px #3EE3F9;
		outline: none;
		color: #FFFFFF;
		background: linear-gradient( 135deg, #087FF3 0%, #32B2F3 100%);
		font-weight: bold;
		width: auto;
		font-size: 16px;
		min-width: 120px;
		height: 48px;
		.iconfont {
			margin: 0 2px;
			color: #fff;
			display: none;
			font-size: 14px;
			height: 40px;
		}
	}
	.add-update-preview .downBtn:hover {
		opacity: 0.8;
	}
	.add-update-preview .unBtn {
		border: 1px solid #B2F9F0;
		border-radius: 4px;
		padding: 0 20px;
		box-shadow:  inset 0px -6px 6px 1px #3EE3F9;
		outline: none;
		color: #FFFFFF;
		background: linear-gradient( 135deg, #087FF3 0%, #32B2F3 100%);
		font-weight: bold;
		width: auto;
		font-size: 16px;
		min-width: 120px;
		height: 48px;
		.iconfont {
			margin: 0 2px;
			color: #fff;
			display: none;
			font-size: 14px;
			height: 40px;
		}
	}
	.add-update-preview .unBtn:hover {
		opacity: 0.8;
	}
	.add-update-preview /deep/ .el-upload--picture-card {
		background: transparent;
		border: 0;
		border-radius: 0;
		width: auto;
		height: auto;
		line-height: initial;
		vertical-align: middle;
	}
	
	.add-update-preview /deep/ .upload .upload-img {
		border: 1px solid #DADFE6;
		cursor: pointer;
		border-radius: 4px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		color: #999;
		background: #fff;
		font-weight: 600;
		width: 80px;
		font-size: 30px;
		line-height: 80px;
		text-align: center;
		height: 80px;
	}
	
	.add-update-preview /deep/ .el-upload-list .el-upload-list__item {
		border: 1px solid #DADFE6;
		cursor: pointer;
		border-radius: 4px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		color: #999;
		background: #fff;
		font-weight: 600;
		width: 80px;
		font-size: 30px;
		line-height: 80px;
		text-align: center;
		height: 80px;
	}
	
	.add-update-preview /deep/ .el-upload .el-icon-plus {
		border: 1px solid #DADFE6;
		cursor: pointer;
		border-radius: 4px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		color: #999;
		background: #fff;
		font-weight: 600;
		width: 80px;
		font-size: 30px;
		line-height: 80px;
		text-align: center;
		height: 80px;
	}
	.add-update-preview /deep/ .el-upload__tip {
		padding: 0 10px;
		color: #666;
		font-size: 15px;
	}
	.add-update-preview /deep/ .el-form-item.fileupload {
		margin: 0 0 15px 0 ;
		display: flex;
		width: calc(50% - 0px);
	}
	.add-update-preview .el-form-item.fileupload /deep/ .el-form-item__label {
		padding: 0 10px;
		color: #333333;
		white-space: nowrap;
		background: none;
		font-weight: 600;
		width: 180px;
		font-size: 16px;
		line-height: 64px;
		text-align: right;
		height: 64px;
	}
	
	.add-update-preview .el-form-item.fileupload /deep/ .el-form-item__content {
		margin-left: auto !important;
		margin: auto !important;
		flex: 1;
		display: flex;
		width: 100%;
		justify-content: flex-start;
		align-items: flex-start;
		flex-wrap: wrap;
	}
	.add-update-preview .el-form-item.fileupload /deep/ .el-upload-dragger {
		border-radius: 4px;
		padding: 0px 22px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		outline: none;
		color: #333;
		background: #fff;
		width: 100%;
		font-size: 24px;
		border-color: #e8e9eb;
		border-width: 1px;
		border-style: solid;
		height: auto;
	}
	.add-update-preview .el-form-item.fileupload .el-upload-dragger /deep/ .el-icon-upload {
		padding: 0;
		margin: 10px 0 0;
		color: #f3a213;
		font-size: 62px;
		line-height: 1;
	}
	.add-update-preview .el-form-item.fileupload .el-upload-dragger /deep/ .el-upload__text {
		padding: 0;
		margin: 0 0 20px;
		color: #606266;
		line-height: 1;
	}
	.add-update-preview .el-form-item.fileupload .el-upload-dragger /deep/ .el-upload__text em {
		color: #409EFF;
	}
	
	.add-update-preview .el-textarea /deep/ .el-textarea__inner {
		border-radius: 4px;
		padding: 12px;
		box-shadow: inset 0px 3px 6px 1px rgba(0,0,0,0.16);
		outline: none;
		color: #666;
		background: #fff;
		width: 100%;
		font-size: 16px;
		border-color: #e8e9eb;
		border-width: 1px;
		border-style: solid;
		height: auto;
	}
	.add-update-preview .el-textarea /deep/ .el-textarea__inner[readonly="readonly"] {
		border-radius: 4px;
		padding: 20px 12px 12px;
		box-shadow: none;
		outline: none;
		color: #666;
		background: none;
		width: 100%;
		font-size: 16px;
		border-color: #e8e9eb;
		border-width: 0px;
		border-style: solid;
		height: auto;
	}
	.add-update-preview /deep/ .el-form-item.btn {
		padding: 0;
		margin: 10px 0 10px 180px;
		background: none;
		display: flex;
		width: auto;
		justify-content: center;
		flex-wrap: wrap;
		.btn1 {
			border: 1px solid #B2F9F0;
			cursor: pointer;
			padding: 0 24px;
			margin: 10px 10px 0 0;
			color: #fff;
			font-weight: bold;
			font-size: 16px;
			border-radius: 24px  ;
			box-shadow: inset 0px -6px 6px 1px #3EE3F9;
			outline: none;
			background:  linear-gradient( 135deg, #087FF3 0%, #32B2F3 100%);
			width: auto;
			min-width: 175px;
			height: 47px;
			.iconfont {
				margin: 0 2px;
				color: #fff;
				display: none;
				font-size: 16px;
				height: 40px;
			}
		}
		.btn1:hover {
			opacity: 0.8;
		}
		.btn2 {
			border: 1px solid #B2F9F0;
			cursor: pointer;
			padding: 0 24px;
			margin: 10px 10px 0 0;
			color: #fff;
			font-weight: bold;
			font-size: 16px;
			border-radius: 24px  ;
			box-shadow: inset 0px -6px 6px 1px #3EE3F9;
			outline: none;
			background:  linear-gradient( 135deg, #087FF3 0%, #32B2F3 100%);
			width: auto;
			min-width: 175px;
			height: 47px;
			.iconfont {
				margin: 0 2px;
				color: #fff;
				display: none;
				font-size: 16px;
				height: 40px;
			}
		}
		.btn2:hover {
			opacity: 0.8;
		}
		.btn3 {
			border: 1px solid #B2F9F0;
			cursor: pointer;
			padding: 0 24px;
			margin: 10px 10px 0 0;
			color: #fff;
			font-weight: bold;
			font-size: 16px;
			border-radius: 24px  ;
			box-shadow: inset 0px -6px 6px 1px #3EE3F9;
			outline: none;
			background:  linear-gradient( 135deg, #087FF3 0%, #32B2F3 100%);
			width: auto;
			min-width: 175px;
			height: 47px;
			.iconfont {
				margin: 0 2px;
				color: #fff;
				display: none;
				font-size: 16px;
				height: 40px;
			}
		}
		.btn3:hover {
			opacity: 0.8;
		}
		.btn4 {
			border: 1px solid #B2F9F0;
			cursor: pointer;
			padding: 0 24px;
			margin: 10px 10px 0 0;
			color: #fff;
			font-weight: bold;
			font-size: 16px;
			border-radius: 24px  ;
			outline: none;
			background: #216CF6;
			width: auto;
			min-width: 175px;
			height: 47px;
			.iconfont {
				margin: 0 2px;
				color: #fff;
				display: none;
				font-size: 16px;
				height: 40px;
			}
		}
		.btn4:hover {
			opacity: 0.8;
		}
		.btn5 {
			border: 1px solid #B2F9F0;
			cursor: pointer;
			padding: 0 24px;
			margin: 10px 10px 0 0;
			color: #fff;
			font-weight: bold;
			font-size: 16px;
			border-radius: 24px  ;
			outline: none;
			background: #216CF6;
			width: auto;
			min-width: 175px;
			height: 47px;
			.iconfont {
				margin: 0 2px;
				color: #fff;
				display: none;
				font-size: 16px;
				height: 40px;
			}
		}
		.btn5:hover {
			opacity: 0.8;
		}
	}
	.add-update-preview .el-form-item.btn /deep/ .el-form-item__label {
		padding: 0 10px;
		color: #333333;
		white-space: nowrap;
		background: none;
		font-weight: 600;
		width: 180px;
		font-size: 16px;
		line-height: 64px;
		text-align: right;
		height: 64px;
	}
	
	.add-update-preview .el-form-item.btn /deep/ .el-form-item__content {
		margin-left: auto !important;
		margin: auto !important;
		flex: 1;
		display: flex;
		width: 100%;
		justify-content: flex-start;
		align-items: flex-start;
		flex-wrap: wrap;
	}
</style>
