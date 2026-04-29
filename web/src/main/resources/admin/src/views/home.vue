<template>
	<div class="home-content" :style="{'backgroundImage': indexBgUrl?`url(${$base.url + indexBgUrl})`:''}">
		<!-- title -->
		<div id="home-title" class="home-title animate__animated">
			<div class="titles" >
				<span>欢迎使用</span>
				{{this.$project.projectName}}
			</div>
		</div>
		<!-- statis -->
		<div class="statis-box">
			<div id="statis1" class="statis1 animate__animated" v-if="isAuth('huanzhe','首页总数')">
				<div class="left">
					<span class="icon iconfont icon-xiaoliang1"></span>
				</div>
				<div class="right">
					<div class="num">{{huanzheCount}}</div>
					<div class="name">患者总数</div>
				</div>
			</div>
			<div id="statis2" class="statis2 animate__animated" v-if="isAuth('yisheng','首页总数')">
				<div class="left">
					<span class="icon iconfont icon-xiaoliang1"></span>
				</div>
				<div class="right">
					<div class="num">{{yishengCount}}</div>
					<div class="name">医生总数</div>
				</div>
			</div>
			<div id="statis3" class="statis3 animate__animated" v-if="isAuth('jiankangdangan','首页总数')">
				<div class="left">
					<span class="icon iconfont icon-xiaoliang1"></span>
				</div>
				<div class="right">
					<div class="num">{{jiankangdanganCount}}</div>
					<div class="name">健康档案总数</div>
				</div>
			</div>
			<div id="statis4" class="statis4 animate__animated" v-if="isAuth('paibanxinxi','首页总数')">
				<div class="left">
					<span class="icon iconfont icon-xiaoliang1"></span>
				</div>
				<div class="right">
					<div class="num">{{paibanxinxiCount}}</div>
					<div class="name">排班信息总数</div>
				</div>
			</div>
			<div id="statis5" class="statis5 animate__animated" v-if="isAuth('zaixianyuyue','首页总数')">
				<div class="left">
					<span class="icon iconfont icon-xiaoliang1"></span>
				</div>
				<div class="right">
					<div class="num">{{zaixianyuyueCount}}</div>
					<div class="name">在线预约总数</div>
				</div>
			</div>
		</div>
		<!-- statis -->
	
		<!-- echarts -->
		<!-- 6 -->
		<div class="type6">
			<div class="echarts1 animate__animated" v-if="isAuth('huanzhe','首页统计',2)">
				<div id="huanzheChart1" style="width: 100%;height: 100%"></div>
			</div>
			<div class="echarts2 animate__animated" v-if="isAuth('yisheng','首页统计',2)">
				<div id="yishengChart1" style="width: 100%;height: 100%"></div>
			</div>
			<div class="echarts3 animate__animated" v-if="isAuth('jiankangdangan','首页统计',2)">
				<el-select
					v-if="changeStatQuery(['users'])"
					v-model="jiankangdanganchartQuery1.xingming" placeholder="姓名" @change="jiankangdanganChat1" clearable>
					<el-option v-for="item in jiankangdanganChartOptions1" :label="item" :value="item"></el-option>
				</el-select>
				<div id="jiankangdanganChart1" style="width: 100%;height: 100%"></div>
			</div>
			<div class="echarts4 animate__animated" v-if="isAuth('paibanxinxi','首页统计',2)">
				<div id="paibanxinxiChart1" style="width: 100%;height: 100%"></div>
			</div>
			<div class="echarts5 animate__animated" v-if="isAuth('zaixianyuyue','首页统计',2)">
				<el-select
					v-if="changeStatQuery(['users'])"
					v-model="zaixianyuyuechartQuery1.yishengxingming" placeholder="医生姓名" @change="zaixianyuyueChat1" clearable>
					<el-option v-for="item in zaixianyuyueChartOptions1" :label="item" :value="item"></el-option>
				</el-select>
				<div id="zaixianyuyueChart1" style="width: 100%;height: 100%"></div>
			</div>
			<div class="echarts6 animate__animated" v-if="isAuth('zaixianyuyue','首页统计',2)">
				<el-select
					v-if="changeStatQuery(['users'])"
					v-model="zaixianyuyuechartQuery2.yishengxingming" placeholder="医生姓名" @change="zaixianyuyueChat2" clearable>
					<el-option v-for="item in zaixianyuyueChartOptions2" :label="item" :value="item"></el-option>
				</el-select>
				<div id="zaixianyuyueChart2" style="width: 100%;height: 100%"></div>
			</div>
		</div>
		<!-- echarts -->
	</div>
</template>
<script>
import 'animate.css'
//6
import router from '@/router/router-static'
import * as echarts from 'echarts'
export default {
	data() {
		return {
			huanzheCount: 0,
			yishengCount: 0,
			jiankangdanganCount: 0,
			jiankangdanganchartQuery1: {},
			jiankangdanganChartOptions1: [],
			paibanxinxiCount: 0,
			zaixianyuyueCount: 0,
			zaixianyuyuechartQuery1: {},
			zaixianyuyueChartOptions1: [],
			zaixianyuyuechartQuery2: {},
			zaixianyuyueChartOptions2: [],
			line: {"backgroundColor":"transparent","yAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":15,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#666","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"minInterval":1,"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"xAxis":{"axisLabel":{"borderType":"solid","rotate":30,"padding":0,"shadowOffsetX":0,"margin":10,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"truncate","borderRadius":0,"borderWidth":0,"width":120,"interval":0,"fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":false},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"color":["#0956FF","#ae9e35","#333333","#e18d46","#f05a08","#D2462E","#4495ac","#9a60b4","#ea7ccc"],"legend":{"padding":0,"itemGap":10,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"orient":"horizontal","shadowBlur":0,"bottom":"auto","itemHeight":14,"show":true,"icon":"roundRect","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"inherit","shadowOffsetY":0,"color":"inherit","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"transparent"},"right":"auto","top":"auto","borderRadius":0,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"inherit","shadowBlur":0,"width":"auto","type":"inherit","opacity":1,"shadowColor":"transparent"},"left":"right","borderWidth":0,"width":"80%","itemWidth":20,"textStyle":{"textBorderWidth":0,"color":"inherit","textShadowColor":"transparent","ellipsis":"...","overflow":"none","fontSize":12,"lineHeight":24,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"transparent","textShadowBlur":0},"shadowColor":"rgba(0,0,0,.3)","height":"auto"},"series":{"animationDuration":6000,"symbol":"emptyCircle","label":{"color":"#000000","show":true,"position":"center"},"symbolSize":[5,5],"symbolOffset":[0,1],"animation":true},"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#fff"}},"title":{"borderType":"solid","padding":0,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"shadowBlur":0,"bottom":"auto","show":true,"right":"auto","top":"auto","borderRadius":0,"left":"left","borderWidth":0,"textStyle":{"textBorderWidth":0,"color":"#333","textShadowColor":"transparent","fontSize":14,"lineHeight":24,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":600,"textBorderColor":"#666","textShadowBlur":0},"shadowColor":"transparent"}},
			bar: {"backgroundColor":"transparent","yAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":12,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#666","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"minInterval":1,"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"xAxis":{"axisLabel":{"borderType":"solid","rotate":30,"padding":0,"shadowOffsetX":0,"margin":10,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"truncate","borderRadius":0,"borderWidth":0,"width":120,"interval":0,"fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":false},"minInterval":1,"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"color":["#883434","#ae9e35","#333333","#e18d46","#f05a08","#D2462E","#4495ac","#9a60b4","#ea7ccc"],"legend":{"padding":0,"itemGap":10,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"orient":"horizontal","shadowBlur":0,"bottom":"auto","itemHeight":14,"show":true,"icon":"roundRect","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"inherit","shadowOffsetY":0,"color":"inherit","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"transparent"},"right":"auto","top":"auto","borderRadius":0,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"inherit","shadowBlur":0,"width":"auto","type":"inherit","opacity":1,"shadowColor":"transparent"},"left":"right","borderWidth":0,"width":"80%","itemWidth":20,"textStyle":{"textBorderWidth":0,"color":"inherit","textShadowColor":"transparent","ellipsis":"...","overflow":"none","fontSize":12,"lineHeight":12,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"transparent","textShadowBlur":0},"shadowColor":"rgba(0,0,0,.3)","height":"auto"},"grid":{"right":"20","top":"60","left":"20","bottom":"20","containLabel":true},"series":{"barWidth":"50%","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"#f2f8d4","shadowOffsetY":0,"color":{"x":0,"y":0,"y2":1,"x2":0,"global":false,"colorStops":[{"offset":0,"color":"#B1CFFE"},{"offset":1,"color":"#6579FE"}],"type":"linear"},"shadowBlur":0,"borderWidth":0,"barBorderRadius":[0,20,20,0],"opacity":1,"shadowColor":"#000"},"colorBy":"data","label":{"formatter":"","show":true,"position":"top"},"barCategoryGap":"2%"},"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#fff"}},"title":{"borderType":"solid","padding":0,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"subtext":"","shadowBlur":0,"bottom":"auto","show":true,"right":"auto","subtextStyle":{"padding":[5,0,0,0],"borderColor":"red","color":"red","borderWidth":10},"top":"auto","borderRadius":0,"left":"left","borderWidth":0,"textStyle":{"textBorderWidth":0,"color":"#333","textShadowColor":"transparent","fontSize":14,"lineHeight":24,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":600,"textBorderColor":"#666","textShadowBlur":0},"shadowColor":"transparent"},"base":{"animate":false,"interval":2000}},
			pie: {"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#fff"}},"backgroundColor":"transparent","color":["#7b4ffb","#dc3dfa","#76bd9e","#3b43f7","#73c0de","#89e6d8","#4495ac","#9a60b4","#ea7ccc"],"title":{"borderType":"solid","padding":[5,0,0,0],"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"shadowBlur":0,"bottom":"auto","show":true,"right":"auto","top":"auto","borderRadius":0,"left":"left","borderWidth":0,"textStyle":{"textBorderWidth":0,"color":"#333","textShadowColor":"transparent","fontSize":14,"lineHeight":14,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":600,"textBorderColor":"#666","textShadowBlur":0},"shadowColor":"transparent"},"legend":{"padding":[5,0,0,0],"itemGap":10,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"orient":"horizontal","shadowBlur":0,"bottom":"auto","itemHeight":4,"show":true,"icon":"roundRect","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"inherit","shadowOffsetY":0,"color":"inherit","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"transparent"},"right":0,"top":"auto","borderRadius":0,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"inherit","shadowBlur":0,"width":"auto","type":"inherit","opacity":1,"shadowColor":"transparent"},"left":"right","borderWidth":0,"width":"80%","itemWidth":4,"textStyle":{"textBorderWidth":0,"color":"inherit","textShadowColor":"transparent","ellipsis":"...","overflow":"none","fontSize":12,"lineHeight":12,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"transparent","textShadowBlur":0},"shadowColor":"rgba(0,0,0,.3)","height":"auto"},"series":{"itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"#666","shadowOffsetY":0,"color":"","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"#000"},"label":{"borderType":"solid","rotate":0,"padding":0,"textBorderWidth":0,"backgroundColor":"transparent","borderColor":"#666","color":"inherit","show":true,"textShadowColor":"transparent","distanceToLabelLine":5,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"fontSize":12,"lineHeight":18,"textShadowOffsetX":0,"position":"outside","textShadowOffsetY":0,"textBorderType":"solid","textBorderColor":"#666","textShadowBlur":0},"labelLine":{"show":true,"length":10,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"#964afb","shadowBlur":0,"width":2,"type":"solid","opacity":1,"shadowColor":"#000"},"length2":14,"smooth":false}}},
			funnel: {"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#fff"}},"backgroundColor":"transparent","color":["#0956FF","#FF5200","#289261","##9699F6","#365E77","#2890E9","#4495ac","#9a60b4","#ea7ccc"],"title":{"borderType":"solid","padding":2,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#ccc","shadowOffsetY":0,"shadowBlur":0,"bottom":"auto","show":true,"right":"auto","top":"auto","borderRadius":0,"left":"center","borderWidth":0,"textStyle":{"textBorderWidth":0,"color":"#666","textShadowColor":"transparent","fontSize":14,"lineHeight":12,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"#ccc","textShadowBlur":0},"shadowColor":"transparent"},"legend":{"padding":5,"itemGap":10,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#ccc","shadowOffsetY":0,"orient":"vertical","shadowBlur":0,"bottom":"auto","itemHeight":4,"show":true,"icon":"roundRect","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"inherit","shadowOffsetY":0,"color":"inherit","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"transparent"},"top":"auto","borderRadius":0,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"inherit","shadowBlur":0,"width":"auto","type":"inherit","opacity":1,"shadowColor":"transparent"},"left":"left","borderWidth":0,"width":"auto","itemWidth":4,"textStyle":{"textBorderWidth":0,"color":"inherit","textShadowColor":"transparent","ellipsis":"...","overflow":"none","fontSize":12,"lineHeight":20,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"transparent","textShadowBlur":0},"shadowColor":"rgba(0,0,0,.3)","height":"auto"},"series":{"itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"#000","shadowOffsetY":0,"color":"","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"#000"},"label":{"borderType":"solid","rotate":0,"padding":0,"textBorderWidth":0,"backgroundColor":"transparent","borderColor":"#fff","color":"","show":true,"textShadowColor":"transparent","distanceToLabelLine":5,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"fontSize":12,"lineHeight":18,"textShadowOffsetX":0,"position":"outside","textShadowOffsetY":0,"textBorderType":"solid","textBorderColor":"#fff","textShadowBlur":0},"labelLine":{"show":true,"length":10,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"#000"},"length2":14,"smooth":false}}},
			boardBase: {"funnelNum":8,"lineNum":8,"radarNum":8,"gaugeNum":8,"barNum":8,"pieNum":8},
			gauge: {"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#fff"}},"backgroundColor":"transparent","color":["#0956FF","#FF5200","#289261","##9699F6","#365E77","#2890E9","#4495ac","#9a60b4","#ea7ccc"],"title":{"top":"top","left":"left","textStyle":{"fontSize":14,"lineHeight":24,"color":"#333","fontWeight":600}},"series":{"pointer":{"offsetCenter":[0,"10%"],"icon":"path://M2.9,0.7L2.9,0.7c1.4,0,2.6,1.2,2.6,2.6v115c0,1.4-1.2,2.6-2.6,2.6l0,0c-1.4,0-2.6-1.2-2.6-2.6V3.3C0.3,1.9,1.4,0.7,2.9,0.7z","width":8,"length":"80%"},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"opacity":0.5,"shadowBlur":1,"shadowColor":"#000"},"roundCap":true},"anchor":{"show":true,"itemStyle":{"color":"inherit"},"size":18,"showAbove":true},"emphasis":{"disabled":false},"progress":{"show":true,"roundCap":true,"overlap":true},"splitNumber":25,"detail":{"formatter":"{value}","backgroundColor":"inherit","color":"#fff","borderRadius":3,"width":20,"fontSize":12,"height":10},"title":{"fontSize":14},"animation":true}},
			radar: {"backgroundColor":"transparent","radar":{"shape":"circle"},"color":["#365E77","#DF308C","#0CB906","#7690cb","#49ada0","#5BBAEC","#a68a28","#EE142F","#FFE9E9"],"legend":{"padding":5,"itemGap":5,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#ccc","shadowOffsetY":0,"orient":"vertical","shadowBlur":0,"bottom":"auto","itemHeight":4,"show":true,"icon":"roundRect","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"inherit","shadowOffsetY":0,"color":"inherit","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"transparent"},"right":"auto","top":"auto","borderRadius":0,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"inherit","shadowBlur":0,"width":"auto","type":"inherit","opacity":1,"shadowColor":"transparent"},"left":"right","borderWidth":0,"width":"auto","itemWidth":4,"textStyle":{"textBorderWidth":0,"color":"inherit","textShadowColor":"transparent","ellipsis":"...","overflow":"none","fontSize":12,"lineHeight":24,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"transparent","textShadowBlur":0},"shadowColor":"rgba(0,0,0,.3)","height":"auto"},"series":{},"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#7987FD"}},"title":{"top":"top","left":"left","textStyle":{"textBorderWidth":0,"color":"#365E77","textShadowColor":"transparent","fontSize":14,"lineHeight":14,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":600,"textBorderColor":"#666","textShadowBlur":0}}},
			indexBgUrl: '',
			indexLogoUrl: '',
		};
	},
	mounted(){
		this.init();
		this.gethuanzheCount();
		if(this.isAuth('huanzhe','首页统计',2)){
			this.huanzheChat1();
		}
		this.getyishengCount();
		if(this.isAuth('yisheng','首页统计',2)){
			this.yishengChat1();
		}
		this.getjiankangdanganCount();
		if(this.isAuth('jiankangdangan','首页统计',2)){
			this.getjiankangdanganxingmingOptions1()
			this.jiankangdanganChat1();
		}
		this.getpaibanxinxiCount();
		if(this.isAuth('paibanxinxi','首页统计',2)){
			this.paibanxinxiChat1();
		}
		this.getzaixianyuyueCount();
		if(this.isAuth('zaixianyuyue','首页统计',2)){
			this.getzaixianyuyueyishengxingmingOptions1()
			this.zaixianyuyueChat1();
		}
		if(this.isAuth('zaixianyuyue','首页统计',2)){
			this.getzaixianyuyueyishengxingmingOptions2()
			this.zaixianyuyueChat2();
		}
		window.addEventListener('scroll', this.handleScroll)
		setTimeout(()=>{
			this.handleScroll()
		},100)
	},
	created() {
		this.$http.get('config/info?name=bIndexBackgroundImg',).then(rs=>{this.indexBgUrl = rs.data.data?rs.data.data.value:''})
		this.$http.get('config/info?name=bHomeLogo',).then(rs=>{this.indexLogoUrl = rs.data.data?rs.data.data.value:''})
	},
	computed: {
		sessionForm() {
			return JSON.parse(this.$storage.getObj('userForm'))
		},
		avatar(){
			return this.$storage.get('headportrait')?this.$storage.get('headportrait'):''
		},
	},
	methods:{
		handleScroll() {
			let arr = [
				{id:'home-title',css:'animate__'},
				{id:'statis1',css:'animate__'},
				{id:'statis2',css:'animate__'},
				{id:'statis3',css:'animate__'},
				{id:'statis4',css:'animate__'},
				{id:'statis5',css:'animate__'},
				{id:'huanzheChart1',css:'animate__'},
				{id:'yishengChart1',css:'animate__'},
				{id:'jiankangdanganChart1',css:'animate__'},
				{id:'paibanxinxiChart1',css:'animate__'},
				{id:'zaixianyuyueChart1',css:'animate__'},
				{id:'zaixianyuyueChart2',css:'animate__'},
			]
			
			for (let i in arr) {
				let doc = document.getElementById(arr[i].id)
				if (doc) {
					let top = doc.offsetTop
					let win_top = window.innerHeight + window.pageYOffset
					// console.log(top,win_top)
					if (win_top > top && doc.classList.value.indexOf(arr[i].css) < 0) {
						// console.log(doc)
						doc.classList.add(arr[i].css)
					}
				}
			}
		},
		// 统计图动画
		myChartInterval(type, xAxisData, seriesData, myChart) {
			this.$nextTick(() => {
				setInterval(() => {
					let xAxis = xAxisData.shift()
					xAxisData.push(xAxis)
					let series = seriesData.shift()
					seriesData.push(series)
				
					if (type == 1) {
						myChart.setOption({
							xAxis: [{
								data: xAxisData
							}],
							series: [{
								data: seriesData
							}]
						});
					}
					if (type == 2) {
						myChart.setOption({
							yAxis: [{
								data: xAxisData
							}],
							series: [{
								data: seriesData
							}]
						});
					}
				}, $template2.back.board.bar.base.interval);
			})
		},
		changeStatQuery(arr) {
			if(arr.length==1) {
				if(arr[0] == 'users'&&this.$storage.get("sessionTable")=='users') {
					return true
				}
			}
			let role = this.$storage.get('role')
			for(let x in arr) {
				if(arr[x] == role) {
					return true
				}
			}
			return false
		},
		init(){
			if(this.$storage.get('Token')){
				this.$http({
					url: `${this.$storage.get('sessionTable')}/session`,
					method: "get"
				}).then(({ data }) => {
					if (data && data.code != 0) {
						router.push({ name: 'login' })
					}
				});
			}else{
				router.push({ name: 'login' })
			}
		},
		gethuanzheCount() {
			this.$http({
				url: `huanzhe/count`,
				method: "get"
			}).then(({
				data
			}) => {
				if (data && data.code == 0) {
					this.huanzheCount = data.data
				}
			})
		},
		huanzheChat1(e=null) {
			this.$nextTick(()=>{
				var huanzheChart1 = echarts.init(document.getElementById("huanzheChart1"),'macarons');
				let params = {}
				this.$http({
					url: "huanzhe/group/xingbie",
					method: "get",
					params
				}).then(({ data }) => {
					if (data && data.code === 0) {
						let res = data.data;
						let xAxis = [];
						let yAxis = [];
						let pArray = []
						for(let i=0;i<res.length;i++){
							if(this.boardBase&&i==this.boardBase.pieNum){
								break;
							}
							xAxis.push(res[i].xingbie);
							yAxis.push(parseFloat((res[i].total)));
							pArray.push({
								value: parseFloat((res[i].total)),
								name: res[i].xingbie
							})
						}
						var option = {};
						let titleObj = this.pie.title
						titleObj.text = '男女占比'
						
						const legendObj = this.pie.legend
						let tooltipObj = {trigger: 'item',formatter: '{b} : {c} ({d}%)'}
						tooltipObj = Object.assign(tooltipObj , this.pie.tooltip?this.pie.tooltip:{})
						
						let seriesObj = {
							type: 'pie',
							radius: '55%',
							center: ['50%', '60%'],
							data: pArray,
							emphasis: {
								itemStyle: {
									shadowBlur: 10,
									shadowOffsetX: 0,
									shadowColor: 'rgba(0, 0, 0, 0.5)'
								}
							}
						}
						seriesObj = Object.assign(seriesObj , this.pie.series)
						const gridObj = this.pie.grid
						option = {
							backgroundColor: this.pie.backgroundColor,
							color: this.pie.color,
							title: titleObj,
							legend: legendObj,
							grid: gridObj,
							tooltip: tooltipObj,
							series: [seriesObj]
						};
						// 使用刚指定的配置项和数据显示图表。
						huanzheChart1.setOption(option);
				
						//根据窗口的大小变动图表
						window.onresize = function() {
							huanzheChart1.resize();
						};
					}else{
						this.$message({
							message: data.msg,
							type: "warning",
							duration: 1500,
						})
					}
				});
			})
		},


		getyishengCount() {
			this.$http({
				url: `yisheng/count`,
				method: "get"
			}).then(({
				data
			}) => {
				if (data && data.code == 0) {
					this.yishengCount = data.data
				}
			})
		},
		yishengChat1(e=null) {
			this.$nextTick(()=>{
				var yishengChart1 = echarts.init(document.getElementById("yishengChart1"),'macarons');
				let params = {}
				if(params.conditionColumn) {
					params.conditionColumn += ';' + 'sfsh'
					params.conditionValue += ';' + '是'
				}else {
					params.conditionColumn = 'sfsh'
					params.conditionValue = '是'
				}
				this.$http({
					url: "yisheng/group/keshi",
					method: "get",
					params
				}).then(({ data }) => {
					if (data && data.code === 0) {
						let res = data.data;
						let xAxis = [];
						let yAxis = [];
						let pArray = []
						for(let i=0;i<res.length;i++){
							if(this.boardBase&&i==this.boardBase.pieNum){
								break;
							}
							xAxis.push(res[i].keshi);
							yAxis.push(parseFloat((res[i].total)));
							pArray.push({
								value: parseFloat((res[i].total)),
								name: res[i].keshi
							})
						}
						var option = {};
						let titleObj = this.pie.title
						titleObj.text = '科室分布'
						
						const legendObj = this.pie.legend
						let tooltipObj = {trigger: 'item',formatter: '{b} : {c} ({d}%)'}
						tooltipObj = Object.assign(tooltipObj , this.pie.tooltip?this.pie.tooltip:{})
						
						let seriesObj = {
							type: 'pie',
							radius: ['25%', '55%'],
							center: ['50%', '60%'],
							data: pArray,
							emphasis: {
								itemStyle: {
									shadowBlur: 10,
									shadowOffsetX: 0,
									shadowColor: 'rgba(0, 0, 0, 0.5)'
								}
							}
						}
						seriesObj = Object.assign(seriesObj , this.pie.series)
						const gridObj = this.pie.grid
						option = {
							backgroundColor: this.pie.backgroundColor,
							color: this.pie.color,
							title: titleObj,
							legend: legendObj,
							grid: gridObj,
							tooltip: tooltipObj,
							series: [seriesObj]
						};
						// 使用刚指定的配置项和数据显示图表。
						yishengChart1.setOption(option);
				
						//根据窗口的大小变动图表
						window.onresize = function() {
							yishengChart1.resize();
						};
					}else{
						this.$message({
							message: data.msg,
							type: "warning",
							duration: 1500,
						})
					}
				});
			})
		},


		getjiankangdanganCount() {
			this.$http({
				url: `jiankangdangan/count`,
				method: "get"
			}).then(({
				data
			}) => {
				if (data && data.code == 0) {
					this.jiankangdanganCount = data.data
				}
			})
		},
		getjiankangdanganxingmingOptions1() {
			this.$http.get('option/jiankangdangan/xingming',
			).then(rs=>{
				this.jiankangdanganChartOptions1 = rs.data.data
			})
		},
		jiankangdanganChat1(e=null) {
			if(this.changeStatQuery(['users'])) {
				document.getElementById('jiankangdanganChart1').setAttribute('style','width: 100%;height: calc(100% - 50px)')
			}
			this.$nextTick(()=>{
				var jiankangdanganChart1 = echarts.init(document.getElementById("jiankangdanganChart1"),'macarons');
				let params = {}
				if(this.jiankangdanganchartQuery1.xingming) {
					params.conditionColumn = 'xingming'
					params.conditionValue = this.jiankangdanganchartQuery1.xingming
				}
				this.$http({
					url: `jiankangdangan/valueMul/jilushijian/日?yColumnNameMul=shengao,tizhong,xueya,xinlv,xuetang,xueyangbaohedu`,
					method: "get",
					params
				}).then(({ data }) => {
					if (data && data.code === 0) {
						let res = data.data;
						let xAxis1 = [];
						let yAxis1 = [];
						let pArray1 = []
						for(let i=0;i<res[0].length;i++){
							if(this.boardBase&&i==this.boardBase.lineNum){
								break;
							}
							xAxis1.push(res[0][i].jilushijian);
							yAxis1.push(parseFloat((res[0][i].total)));
							pArray1.push({
								value: parseFloat((res[0][i].total)),
								name: res[0][i].jilushijian
							})
						}
						let xAxis2 = [];
						let yAxis2 = [];
						let pArray2 = []
						for(let i=0;i<res[1].length;i++){
							if(this.boardBase&&i==this.boardBase.lineNum){
								break;
							}
							xAxis2.push(res[1][i].jilushijian);
							yAxis2.push(parseFloat((res[1][i].total)));
							pArray2.push({
								value: parseFloat((res[1][i].total)),
								name: res[1][i].jilushijian
							})
						}
						let xAxis3 = [];
						let yAxis3 = [];
						let pArray3 = []
						for(let i=0;i<res[2].length;i++){
							if(this.boardBase&&i==this.boardBase.lineNum){
								break;
							}
							xAxis3.push(res[2][i].jilushijian);
							yAxis3.push(parseFloat((res[2][i].total)));
							pArray3.push({
								value: parseFloat((res[2][i].total)),
								name: res[2][i].jilushijian
							})
						}
						let xAxis4 = [];
						let yAxis4 = [];
						let pArray4 = []
						for(let i=0;i<res[3].length;i++){
							if(this.boardBase&&i==this.boardBase.lineNum){
								break;
							}
							xAxis4.push(res[3][i].jilushijian);
							yAxis4.push(parseFloat((res[3][i].total)));
							pArray4.push({
								value: parseFloat((res[3][i].total)),
								name: res[3][i].jilushijian
							})
						}
						let xAxis5 = [];
						let yAxis5 = [];
						let pArray5 = []
						for(let i=0;i<res[4].length;i++){
							if(this.boardBase&&i==this.boardBase.lineNum){
								break;
							}
							xAxis5.push(res[4][i].jilushijian);
							yAxis5.push(parseFloat((res[4][i].total)));
							pArray5.push({
								value: parseFloat((res[4][i].total)),
								name: res[4][i].jilushijian
							})
						}
						let xAxis6 = [];
						let yAxis6 = [];
						let pArray6 = []
						for(let i=0;i<res[5].length;i++){
							if(this.boardBase&&i==this.boardBase.lineNum){
								break;
							}
							xAxis6.push(res[5][i].jilushijian);
							yAxis6.push(parseFloat((res[5][i].total)));
							pArray6.push({
								value: parseFloat((res[5][i].total)),
								name: res[5][i].jilushijian
							})
						}
						var option = {};
						let titleObj = this.line.title
						titleObj.text = '健康趋势'
						
						const legendObj = this.line.legend
						legendObj.data = [
							'身高'.split('/').length>1?'身高'.split('/')[0]:'身高',
							'体重'.split('/').length>1?'体重'.split('/')[0]:'体重',
							'血压'.split('/').length>1?'血压'.split('/')[0]:'血压',
							'心率'.split('/').length>1?'心率'.split('/')[0]:'心率',
							'血糖'.split('/').length>1?'血糖'.split('/')[0]:'血糖',
							'血氧饱和度'.split('/').length>1?'血氧饱和度'.split('/')[0]:'血氧饱和度',
						]
				
						let xAxisObj = this.line.xAxis
						xAxisObj.type = 'category'
						xAxisObj.data = xAxis1
						
						let yAxisObj = this.line.yAxis
						yAxisObj.type = 'value'
						
						let seriesObj = [
							{
								data: yAxis1,
								type: '身高'.split('/').length>1?'身高'.split('/')[1]:'line',
								name: '身高'.split('/').length>1?'身高'.split('/')[0]:'身高',
							},
							{
								data: yAxis2,
								type: '体重'.split('/').length>1?'体重'.split('/')[1]:'line',
								name: '体重'.split('/').length>1?'体重'.split('/')[0]:'体重',
							},
							{
								data: yAxis3,
								type: '血压'.split('/').length>1?'血压'.split('/')[1]:'line',
								name: '血压'.split('/').length>1?'血压'.split('/')[0]:'血压',
							},
							{
								data: yAxis4,
								type: '心率'.split('/').length>1?'心率'.split('/')[1]:'line',
								name: '心率'.split('/').length>1?'心率'.split('/')[0]:'心率',
							},
							{
								data: yAxis5,
								type: '血糖'.split('/').length>1?'血糖'.split('/')[1]:'line',
								name: '血糖'.split('/').length>1?'血糖'.split('/')[0]:'血糖',
							},
							{
								data: yAxis6,
								type: '血氧饱和度'.split('/').length>1?'血氧饱和度'.split('/')[1]:'line',
								name: '血氧饱和度'.split('/').length>1?'血氧饱和度'.split('/')[0]:'血氧饱和度',
							},
						]
						for(let i=0;i<seriesObj.length;i++){
							seriesObj[i] = Object.assign(seriesObj[i] , this.line.series)
						}
						const gridObj = this.line.grid
						let tooltipObj = {trigger: 'axis'}
						tooltipObj = Object.assign(tooltipObj , this.line.tooltip?this.line.tooltip:{})
						option = {
							backgroundColor: this.line.backgroundColor,
							color: this.line.color,
							title: titleObj,
							legend: legendObj,
							grid: gridObj,
							tooltip: tooltipObj,
							xAxis: xAxisObj,
							yAxis: yAxisObj,
							series: seriesObj
						};
						// 使用刚指定的配置项和数据显示图表。
						jiankangdanganChart1.setOption(option);
				
						//根据窗口的大小变动图表
						window.onresize = function() {
							jiankangdanganChart1.resize();
						};
					}else{
						this.$message({
							message: data.msg,
							type: "warning",
							duration: 1500,
						})
					}
				});
			})
		},


		getpaibanxinxiCount() {
			this.$http({
				url: `paibanxinxi/count`,
				method: "get"
			}).then(({
				data
			}) => {
				if (data && data.code == 0) {
					this.paibanxinxiCount = data.data
				}
			})
		},
		paibanxinxiChat1(e=null) {
			this.$nextTick(()=>{
				var paibanxinxiChart1 = echarts.init(document.getElementById("paibanxinxiChart1"),'macarons');
				let params = {}
				if(params.conditionColumn) {
					params.conditionColumn += ';' + 'sfsh'
					params.conditionValue += ';' + '是'
				}else {
					params.conditionColumn = 'sfsh'
					params.conditionValue = '是'
				}
				this.$http({
					url: `paibanxinxi/value/zuozhenriqi/totalscore/日`,
					method: "get",
					params
				}).then(({ data }) => {
					if (data && data.code === 0) {
						let res = data.data;
						let xAxis = [];
						let yAxis = [];
						let pArray = []
						for(let i=0;i<res.length;i++){
							if(this.boardBase&&i==this.boardBase.barNum){
								break;
							}
							xAxis.push(res[i].zuozhenriqi);
							yAxis.push(parseFloat((res[i].total)));
							pArray.push({
								value: parseFloat((res[i].total)),
								name: res[i].zuozhenriqi
							})
						}
						var option = {};
						let titleObj = this.bar.title
						titleObj.text = '患者满意度'
						
						const legendObj = this.bar.legend
						let tooltipObj = {trigger: 'item',formatter: '{b} : {c}'}
						tooltipObj = Object.assign(tooltipObj , this.bar.tooltip?this.bar.tooltip:{})
				
						let xAxisObj = this.bar.xAxis
						xAxisObj.type = 'category'
						xAxisObj.data = xAxis
						
						let yAxisObj = this.bar.yAxis
						yAxisObj.type = 'value'
						let seriesObj = {
							data: yAxis,
							type: 'bar',
						}
						seriesObj = Object.assign(seriesObj , this.bar.series)
						const gridObj = this.bar.grid
						
						option = {
							backgroundColor: this.bar.backgroundColor,
							color: this.bar.color,
							title: titleObj,
							legend: legendObj,
							grid: gridObj,
							tooltip: tooltipObj,
							xAxis: xAxisObj,
							yAxis: yAxisObj,
							series: [seriesObj]
						};
						// 使用刚指定的配置项和数据显示图表。
						paibanxinxiChart1.setOption(option);
				
						//根据窗口的大小变动图表
						window.onresize = function() {
							paibanxinxiChart1.resize();
						};
					}else{
						this.$message({
							message: data.msg,
							type: "warning",
							duration: 1500,
						})
					}
				});
			})
		},


		getzaixianyuyueCount() {
			this.$http({
				url: `zaixianyuyue/count`,
				method: "get"
			}).then(({
				data
			}) => {
				if (data && data.code == 0) {
					this.zaixianyuyueCount = data.data
				}
			})
		},
		getzaixianyuyueyishengxingmingOptions1() {
			this.$http.get('option/zaixianyuyue/yishengxingming',
			).then(rs=>{
				this.zaixianyuyueChartOptions1 = rs.data.data
			})
		},
		zaixianyuyueChat1(e=null) {
			if(this.changeStatQuery(['users'])) {
				document.getElementById('zaixianyuyueChart1').setAttribute('style','width: 100%;height: calc(100% - 50px)')
			}
			this.$nextTick(()=>{
				var zaixianyuyueChart1 = echarts.init(document.getElementById("zaixianyuyueChart1"),'macarons');
				let params = {}
				if(this.zaixianyuyuechartQuery1.yishengxingming) {
					params.conditionColumn = 'yishengxingming'
					params.conditionValue = this.zaixianyuyuechartQuery1.yishengxingming
				}
				if(params.conditionColumn) {
					params.conditionColumn += ';' + 'ispay'
					params.conditionValue += ';' + '已支付'
				}else {
					params.conditionColumn = 'ispay'
					params.conditionValue = '已支付'
				}
				this.$http({
					url: "zaixianyuyue/group/zuozhenriqi",
					method: "get",
					params
				}).then(({ data }) => {
					if (data && data.code === 0) {
						let res = data.data;
						let xAxis = [];
						let yAxis = [];
						let pArray = []
						for(let i=0;i<res.length;i++){
							if(this.boardBase&&i==this.boardBase.pieNum){
								break;
							}
							xAxis.push(res[i].zuozhenriqi);
							yAxis.push(parseFloat((res[i].total)));
							pArray.push({
								value: parseFloat((res[i].total)),
								name: res[i].zuozhenriqi
							})
						}
						var option = {};
						let titleObj = this.pie.title
						titleObj.text = '问诊量'
						
						const legendObj = this.pie.legend
						let tooltipObj = {trigger: 'item',formatter: '{b} : {c} ({d}%)'}
						tooltipObj = Object.assign(tooltipObj , this.pie.tooltip?this.pie.tooltip:{})
						
						let seriesObj = {
							type: 'pie',
							radius: ['25%', '55%'],
							roseType: 'area',
							center: ['50%', '60%'],
							data: pArray,
							emphasis: {
								itemStyle: {
									shadowBlur: 10,
									shadowOffsetX: 0,
									shadowColor: 'rgba(0, 0, 0, 0.5)'
								}
							}
						}
						seriesObj = Object.assign(seriesObj , this.pie.series)
						const gridObj = this.pie.grid
						option = {
							backgroundColor: this.pie.backgroundColor,
							color: this.pie.color,
							title: titleObj,
							legend: legendObj,
							grid: gridObj,
							tooltip: tooltipObj,
							series: [seriesObj]
						};
						// 使用刚指定的配置项和数据显示图表。
						zaixianyuyueChart1.setOption(option);
				
						//根据窗口的大小变动图表
						window.onresize = function() {
							zaixianyuyueChart1.resize();
						};
					}else{
						this.$message({
							message: data.msg,
							type: "warning",
							duration: 1500,
						})
					}
				});
			})
		},

		getzaixianyuyueyishengxingmingOptions2() {
			this.$http.get('option/zaixianyuyue/yishengxingming',
			).then(rs=>{
				this.zaixianyuyueChartOptions2 = rs.data.data
			})
		},
		zaixianyuyueChat2(e=null) {
			if(this.changeStatQuery(['users'])) {
				document.getElementById('zaixianyuyueChart2').setAttribute('style','width: 100%;height: calc(100% - 50px)')
			}
			this.$nextTick(()=>{

				var zaixianyuyueChart2 = echarts.init(document.getElementById("zaixianyuyueChart2"),'macarons');
				let params = {}
				if(this.zaixianyuyuechartQuery2.yishengxingming) {
					params.conditionColumn = 'yishengxingming'
					params.conditionValue = this.zaixianyuyuechartQuery2.yishengxingming
				}
				if(params.conditionColumn) {
					params.conditionColumn += ';' + 'ispay'
					params.conditionValue += ';' + '已支付'
				}else {
					params.conditionColumn = 'ispay'
					params.conditionValue = '已支付'
				}
				this.$http({
					url: `zaixianyuyue/value/zuozhenriqi/guahaofei/日`,
					method: "get",
					params
				}).then(({ data }) => {
					if (data && data.code === 0) {
						let res = data.data;
						let xAxis = [];
						let yAxis = [];
						let pArray = []
						for(let i=0;i<res.length;i++){
							if(this.boardBase&&i==this.boardBase.barNum){
								break;
							}
							xAxis.push(res[i].zuozhenriqi);
							yAxis.push(parseFloat((res[i].total)));
							pArray.push({
								value: parseFloat((res[i].total)),
								name: res[i].zuozhenriqi
							})
						}
						var option = {};
						let titleObj = this.bar.title
						titleObj.text = '收入统计'
						
						const legendObj = this.bar.legend
						let tooltipObj = {trigger: 'item',formatter: '{b} : {c}'}
						tooltipObj = Object.assign(tooltipObj , this.bar.tooltip?this.bar.tooltip:{})
				
						let xAxisObj = this.bar.xAxis
						xAxisObj.type = 'category'
						xAxisObj.data = xAxis
						
						let yAxisObj = this.bar.yAxis
						yAxisObj.type = 'value'
						let seriesObj = {
							data: yAxis,
							type: 'bar',
						}
						seriesObj = Object.assign(seriesObj , this.bar.series)
						const gridObj = this.bar.grid

						option = {
							backgroundColor: this.bar.backgroundColor,
							color: this.bar.color,
							title: titleObj,
							legend: legendObj,
							tooltip: tooltipObj,
							xAxis: xAxisObj,
							yAxis: yAxisObj,
							series: [seriesObj],
							grid: gridObj
						};
						// 使用刚指定的配置项和数据显示图表。
						zaixianyuyueChart2.setOption(option);
				
						//根据窗口的大小变动图表
						window.onresize = function() {
							zaixianyuyueChart2.resize();
						};
					}else{
						this.$message({
							message: data.msg,
							type: "warning",
							duration: 1500,
						})
					}
				});
			})
		},

	}
};
</script>
<style lang="scss" scoped>
	.home-content {
		padding: 0px 20px 30px;
		background: url(http://codegen.caihongy.cn/20250920/02c1a6846d354eaeacf14242828d10f4.png) no-repeat center top / cover;
		display: flex;
		width: 100%;
		min-height: 100vh;
		flex-wrap: wrap;
		.home-title {
			padding: 10px 0 0;
			box-shadow: none;
			margin: 10px 0 0;
			display: flex;
			width: 100%;
			justify-content: center;
			align-items: center;
			transition: 0.3s;
			.titles {
				padding: 0;
				color: #333;
				font-size: 30px;
				line-height: 60px;
				span {
				}
			}
		}
		.home-title:hover {
			transform: translate3d(0, 0px, 0);
		}
		.statis-box {
			margin: 20px auto;
			background: none;
			display: flex;
			width: 100%;
			flex-wrap: wrap;
			.statis1 {
				border: 0px solid #00000050;
				border-radius: 9px;
				padding: 0;
				margin: 10px;
				background: #F0F5FB;
				display: flex;
				width: calc(15% - 20px);
				flex-wrap: wrap;
				transition: 0.3s;
				height: 100px;
				.left {
					background: none;
					display: none;
					width: 100%;
					align-items: center;
					height: 40px;
					.iconfont {
						border-radius: 8px;
						padding: 0;
						box-shadow: 0px 3px 6px 1px #FFF0E8, inset 0px 3px 6px 1px #FFF39F;
						color: #fff;
						background:  linear-gradient( 180deg, #FFD500 0%, #FDAF01 50%, #FA6B04 100%);
						font-weight: 500;
						width: 66px;
						font-size: 48px;
						line-height: 66px;
						text-align: center;
						height: 66px;
					}
				}
				.right {
					display: flex;
					width: 100%;
					justify-content: center;
					align-items: center;
					flex-wrap: wrap;
					.num {
						margin: 5px 0;
						color: #0956FF;
						font-weight: 600;
						width: 100%;
						font-size: 32px;
						text-align: center;
						height: auto;
					}
					.name {
						margin: 0px 0 10px 0;
						color: #6579FE;
						width: 100%;
						font-size: 16px;
						line-height: 24px;
						text-align: center;
						height: 24px;
					}
				}
			}
			.statis1:hover {
				transform: translate3d(0, 3px, 0);
				z-index: 1;
			}
			.statis2 {
				border: 0px solid #00000050;
				border-radius: 9px;
				padding: 0;
				margin: 10px;
				background: #F0F5FB;
				display: flex;
				width: calc(15% - 20px);
				flex-wrap: wrap;
				transition: 0.3s;
				height: 100px;
				.left {
					background: none;
					display: none;
					width: 100%;
					align-items: center;
					height: 40px;
					.iconfont {
						border-radius: 8px;
						padding: 0;
						box-shadow: 0px 3px 6px 1px #FFF0E8, inset 0px 3px 6px 1px #FFF39F;
						color: #fff;
						background:  linear-gradient( 180deg, #FFD500 0%, #FDAF01 50%, #FA6B04 100%);
						font-weight: 500;
						width: 66px;
						font-size: 48px;
						line-height: 66px;
						text-align: center;
						height: 66px;
					}
				}
				.right {
					display: flex;
					width: 100%;
					justify-content: center;
					align-items: center;
					flex-wrap: wrap;
					.num {
						margin: 5px 0;
						color: #0956FF;
						font-weight: 600;
						width: 100%;
						font-size: 32px;
						text-align: center;
						height: auto;
					}
					.name {
						margin: 0px 0 10px 0;
						color: #6579FE;
						width: 100%;
						font-size: 16px;
						line-height: 24px;
						text-align: center;
						height: 24px;
					}
				}
			}
			.statis2:hover {
				transform: translate3d(0, 3px, 0);
				z-index: 1;
			}
			.statis3 {
				border: 0px solid #00000050;
				border-radius: 9px;
				padding: 0;
				margin: 10px;
				background: #F0F5FB;
				display: flex;
				width: calc(15% - 20px);
				flex-wrap: wrap;
				transition: 0.3s;
				height: 100px;
				.left {
					background: none;
					display: none;
					width: 100%;
					align-items: center;
					height: 40px;
					.iconfont {
						border-radius: 8px;
						padding: 0;
						box-shadow: 0px 3px 6px 1px #FFF0E8, inset 0px 3px 6px 1px #FFF39F;
						color: #fff;
						background:  linear-gradient( 180deg, #FFD500 0%, #FDAF01 50%, #FA6B04 100%);
						font-weight: 500;
						width: 66px;
						font-size: 48px;
						line-height: 66px;
						text-align: center;
						height: 66px;
					}
				}
				.right {
					display: flex;
					width: 100%;
					justify-content: center;
					align-items: center;
					flex-wrap: wrap;
					.num {
						margin: 5px 0;
						color: #0956FF;
						font-weight: 600;
						width: 100%;
						font-size: 32px;
						text-align: center;
						height: auto;
					}
					.name {
						margin: 0px 0 10px 0;
						color: #6579FE;
						width: 100%;
						font-size: 16px;
						line-height: 24px;
						text-align: center;
						height: 24px;
					}
				}
			}
			.statis3:hover {
				transform: translate3d(0, 3px, 0);
				z-index: 1;
			}
			.statis4 {
				border: 0px solid #00000050;
				border-radius: 9px;
				padding: 0;
				margin: 10px;
				background: #F0F5FB;
				display: flex;
				width: calc(15% - 20px);
				flex-wrap: wrap;
				transition: 0.3s;
				height: 100px;
				.left {
					background: none;
					display: none;
					width: 100%;
					align-items: center;
					height: 40px;
					.iconfont {
						border-radius: 8px;
						padding: 0;
						box-shadow: 0px 3px 6px 1px #FFF0E8, inset 0px 3px 6px 1px #FFF39F;
						color: #fff;
						background:  linear-gradient( 180deg, #FFD500 0%, #FDAF01 50%, #FA6B04 100%);
						font-weight: 500;
						width: 66px;
						font-size: 48px;
						line-height: 66px;
						text-align: center;
						height: 66px;
					}
				}
				.right {
					display: flex;
					width: 100%;
					justify-content: center;
					align-items: center;
					flex-wrap: wrap;
					.num {
						margin: 5px 0;
						color: #0956FF;
						font-weight: 600;
						width: 100%;
						font-size: 32px;
						text-align: center;
						height: auto;
					}
					.name {
						margin: 0px 0 10px 0;
						color: #6579FE;
						width: 100%;
						font-size: 16px;
						line-height: 24px;
						text-align: center;
						height: 24px;
					}
				}
			}
			.statis4:hover {
				transform: translate3d(0, 3px, 0);
				z-index: 1;
			}
			.statis5 {
				border: 0px solid #00000050;
				border-radius: 9px;
				padding: 0;
				margin: 10px;
				background: #F0F5FB;
				display: flex;
				width: calc(15% - 20px);
				flex-wrap: wrap;
				transition: 0.3s;
				height: 100px;
				.left {
					background: none;
					display: none;
					width: 100%;
					align-items: center;
					height: 40px;
					.iconfont {
						border-radius: 8px;
						padding: 0;
						box-shadow: 0px 3px 6px 1px #FFF0E8, inset 0px 3px 6px 1px #FFF39F;
						color: #fff;
						background:  linear-gradient( 180deg, #FFD500 0%, #FDAF01 50%, #FA6B04 100%);
						font-weight: 500;
						width: 66px;
						font-size: 48px;
						line-height: 66px;
						text-align: center;
						height: 66px;
					}
				}
				.right {
					display: flex;
					width: 100%;
					justify-content: center;
					align-items: center;
					flex-wrap: wrap;
					.num {
						margin: 5px 0;
						color: #0956FF;
						font-weight: 600;
						width: 100%;
						font-size: 32px;
						text-align: center;
						height: auto;
					}
					.name {
						margin: 0px 0 10px 0;
						color: #6579FE;
						width: 100%;
						font-size: 16px;
						line-height: 24px;
						text-align: center;
						height: 24px;
					}
				}
			}
			.statis5:hover {
				transform: translate3d(0, 3px, 0);
				z-index: 1;
			}
			.statis6 {
				border: 0px solid #00000050;
				border-radius: 9px;
				padding: 0;
				margin: 10px;
				background: #F0F5FB;
				display: flex;
				width: calc(15% - 20px);
				flex-wrap: wrap;
				transition: 0.3s;
				height: 100px;
				.left {
					background: none;
					display: none;
					width: 100%;
					align-items: center;
					height: 40px;
					.iconfont {
						border-radius: 8px;
						padding: 0;
						box-shadow: 0px 3px 6px 1px #FFF0E8, inset 0px 3px 6px 1px #FFF39F;
						color: #fff;
						background:  linear-gradient( 180deg, #FFD500 0%, #FDAF01 50%, #FA6B04 100%);
						font-weight: 500;
						width: 66px;
						font-size: 48px;
						line-height: 66px;
						text-align: center;
						height: 66px;
					}
				}
				.right {
					display: flex;
					width: 100%;
					justify-content: center;
					align-items: center;
					flex-wrap: wrap;
					.num {
						margin: 5px 0;
						color: #0956FF;
						font-weight: 600;
						width: 100%;
						font-size: 32px;
						text-align: center;
						height: auto;
					}
					.name {
						margin: 0px 0 10px 0;
						color: #6579FE;
						width: 100%;
						font-size: 16px;
						line-height: 24px;
						text-align: center;
						height: 24px;
					}
				}
			}
			.statis6:hover {
				transform: translate3d(0, 3px, 0);
				z-index: 1;
			}
			.statis7 {
				border: 0px solid #00000050;
				border-radius: 9px;
				padding: 0;
				margin: 10px;
				background: #F0F5FB;
				display: flex;
				width: calc(15% - 20px);
				flex-wrap: wrap;
				transition: 0.3s;
				height: 100px;
				.left {
					background: none;
					display: none;
					width: 100%;
					align-items: center;
					height: 40px;
					.iconfont {
						border-radius: 8px;
						padding: 0;
						box-shadow: 0px 3px 6px 1px #FFF0E8, inset 0px 3px 6px 1px #FFF39F;
						color: #fff;
						background:  linear-gradient( 180deg, #FFD500 0%, #FDAF01 50%, #FA6B04 100%);
						font-weight: 500;
						width: 66px;
						font-size: 48px;
						line-height: 66px;
						text-align: center;
						height: 66px;
					}
				}
				.right {
					display: flex;
					width: 100%;
					justify-content: center;
					align-items: center;
					flex-wrap: wrap;
					.num {
						margin: 5px 0;
						color: #0956FF;
						font-weight: 600;
						width: 100%;
						font-size: 32px;
						text-align: center;
						height: auto;
					}
					.name {
						margin: 0px 0 10px 0;
						color: #6579FE;
						width: 100%;
						font-size: 16px;
						line-height: 24px;
						text-align: center;
						height: 24px;
					}
				}
			}
			.statis7:hover {
				transform: translate3d(0, 3px, 0);
				z-index: 1;
			}
			.statis8 {
				border: 0px solid #00000050;
				border-radius: 9px;
				padding: 0;
				margin: 10px;
				background: #F0F5FB;
				display: flex;
				width: calc(15% - 20px);
				flex-wrap: wrap;
				transition: 0.3s;
				height: 100px;
				.left {
					background: none;
					display: none;
					width: 100%;
					align-items: center;
					height: 40px;
					.iconfont {
						border-radius: 8px;
						padding: 0;
						box-shadow: 0px 3px 6px 1px #FFF0E8, inset 0px 3px 6px 1px #FFF39F;
						color: #fff;
						background:  linear-gradient( 180deg, #FFD500 0%, #FDAF01 50%, #FA6B04 100%);
						font-weight: 500;
						width: 66px;
						font-size: 48px;
						line-height: 66px;
						text-align: center;
						height: 66px;
					}
				}
				.right {
					display: flex;
					width: 100%;
					justify-content: center;
					align-items: center;
					flex-wrap: wrap;
					.num {
						margin: 5px 0;
						color: #0956FF;
						font-weight: 600;
						width: 100%;
						font-size: 32px;
						text-align: center;
						height: auto;
					}
					.name {
						margin: 0px 0 10px 0;
						color: #6579FE;
						width: 100%;
						font-size: 16px;
						line-height: 24px;
						text-align: center;
						height: 24px;
					}
				}
			}
			.statis8:hover {
				transform: translate3d(0, 3px, 0);
				z-index: 1;
			}
			.statis9 {
				border: 0px solid #00000050;
				border-radius: 9px;
				padding: 0;
				margin: 10px;
				background: #F0F5FB;
				display: flex;
				width: calc(15% - 20px);
				flex-wrap: wrap;
				transition: 0.3s;
				height: 100px;
				.left {
					background: none;
					display: none;
					width: 100%;
					align-items: center;
					height: 40px;
					.iconfont {
						border-radius: 8px;
						padding: 0;
						box-shadow: 0px 3px 6px 1px #FFF0E8, inset 0px 3px 6px 1px #FFF39F;
						color: #fff;
						background:  linear-gradient( 180deg, #FFD500 0%, #FDAF01 50%, #FA6B04 100%);
						font-weight: 500;
						width: 66px;
						font-size: 48px;
						line-height: 66px;
						text-align: center;
						height: 66px;
					}
				}
				.right {
					display: flex;
					width: 100%;
					justify-content: center;
					align-items: center;
					flex-wrap: wrap;
					.num {
						margin: 5px 0;
						color: #0956FF;
						font-weight: 600;
						width: 100%;
						font-size: 32px;
						text-align: center;
						height: auto;
					}
					.name {
						margin: 0px 0 10px 0;
						color: #6579FE;
						width: 100%;
						font-size: 16px;
						line-height: 24px;
						text-align: center;
						height: 24px;
					}
				}
			}
			.statis9:hover {
				transform: translate3d(0, 3px, 0);
				z-index: 1;
			}
			.statis10 {
				border: 0px solid #00000050;
				border-radius: 9px;
				padding: 0;
				margin: 10px;
				background: #F0F5FB;
				display: flex;
				width: calc(15% - 20px);
				flex-wrap: wrap;
				transition: 0.3s;
				height: 100px;
				.left {
					background: none;
					display: none;
					width: 100%;
					align-items: center;
					height: 40px;
					.iconfont {
						border-radius: 8px;
						padding: 0;
						box-shadow: 0px 3px 6px 1px #FFF0E8, inset 0px 3px 6px 1px #FFF39F;
						color: #fff;
						background:  linear-gradient( 180deg, #FFD500 0%, #FDAF01 50%, #FA6B04 100%);
						font-weight: 500;
						width: 66px;
						font-size: 48px;
						line-height: 66px;
						text-align: center;
						height: 66px;
					}
				}
				.right {
					display: flex;
					width: 100%;
					justify-content: center;
					align-items: center;
					flex-wrap: wrap;
					.num {
						margin: 5px 0;
						color: #0956FF;
						font-weight: 600;
						width: 100%;
						font-size: 32px;
						text-align: center;
						height: auto;
					}
					.name {
						margin: 0px 0 10px 0;
						color: #6579FE;
						width: 100%;
						font-size: 16px;
						line-height: 24px;
						text-align: center;
						height: 24px;
					}
				}
			}
			.statis10:hover {
				transform: translate3d(0, 3px, 0);
				z-index: 1;
			}
		}
		// echarts6
		.type6 {
			padding: 0;
			align-content: flex-start;
			background: none;
			display: flex;
			width: 100%;
			justify-content: space-between;
			flex-wrap: wrap;
			height: auto;
			.echarts1 {
				border-radius: 9px;
				padding: 20px;
				margin: 10px;
				background: #F0F5FB;
				width: calc(50% - 20px);
				transition: 0.3s;
				height: 486px;
			}
			.echarts1:hover {
				box-shadow: 0px 3px 6px 1px #FFEAD8;
				transform: translate3d(0, 3px, 0);
				z-index: 1;
				background: rgba(255,255,255,1);
			}
			.echarts2 {
				border-radius: 9px;
				padding: 20px;
				margin: 10px;
				background: #F0F5FB;
				width: calc(50% - 20px);
				transition: 0.3s;
				height: 486px;
			}
			.echarts2:hover {
				box-shadow: 0px 3px 6px 1px #FFEAD8;
				transform: translate3d(0, 3px, 0);
				z-index: 1;
				background: rgba(255,255,255,1);
			}
			.echarts3 {
				border-radius: 9px;
				padding: 20px;
				margin: 10px;
				background: #F0F5FB;
				width: calc(50% - 20px);
				transition: 0.3s;
				height: 486px;
			}
			.echarts3:hover {
				box-shadow: 0px 3px 6px 1px #FFEAD8;
				transform: translate3d(0, 3px, 0);
				z-index: 1;
				background: rgba(255,255,255,1);
			}
			.echarts4 {
				border-radius: 9px;
				padding: 20px;
				margin: 10px;
				background: #F0F5FB;
				width: calc(50% - 20px);
				transition: 0.3s;
				height: 486px;
			}
			.echarts4:hover {
				box-shadow: 0px 3px 6px 1px #FFEAD8;
				transform: translate3d(0, 3px, 0);
				z-index: 1;
				background: rgba(255,255,255,1);
			}
			.echarts5 {
				border-radius: 9px;
				padding: 20px;
				margin: 10px;
				background: #F0F5FB;
				width: calc(50% - 20px);
				transition: 0.3s;
				height: 486px;
			}
			.echarts5:hover {
				box-shadow: 0px 3px 6px 1px #FFEAD8;
				transform: translate3d(0, 3px, 0);
				z-index: 1;
				background: rgba(255,255,255,1);
			}
			.echarts6 {
				border-radius: 9px;
				padding: 20px;
				margin: 10px;
				background: #F0F5FB;
				width: calc(50% - 20px);
				transition: 0.3s;
				height: 486px;
			}
			.echarts6:hover {
				box-shadow: 0px 3px 6px 1px #FFEAD8;
				transform: translate3d(0, 3px, 0);
				z-index: 1;
				background: rgba(255,255,255,1);
			}
		}
	}
	
	.echarts-flag-2 {
		display: flex;
		flex-wrap: wrap;
		justify-content: space-between;
		padding: 10px 20px;
		background: rebeccapurple;
	
		&>div {
			width: 32%;
			height: 300px;
			margin: 10px 0;
			background: rgba(255,255,255,.1);
			border-radius: 8px;
			padding: 10px 20px;
		}
	}
	.animate__animated {
		animation-fill-mode: none;
	}
</style>
