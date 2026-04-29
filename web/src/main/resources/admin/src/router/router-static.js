import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
Vue.use(VueRouter);
//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Login from '@/views/login'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'
	import huanzhe from '@/views/modules/huanzhe/list'
	import yisheng from '@/views/modules/yisheng/list'
	import bingshidangan from '@/views/modules/bingshidangan/list'
	import jiankangdangan from '@/views/modules/jiankangdangan/list'
	import keshixinxi from '@/views/modules/keshixinxi/list'
	import paibanxinxi from '@/views/modules/paibanxinxi/list'
	import zaixianyuyue from '@/views/modules/zaixianyuyue/list'
	import dianzichufang from '@/views/modules/dianzichufang/list'
	import dianzibingli from '@/views/modules/dianzibingli/list'
	import chatmessage from '@/views/modules/chatmessage/list'
	import friend from '@/views/modules/friend/list'
	import chat from '@/views/modules/chat/list'
	import syslog from '@/views/modules/syslog/list'
	import popupremind from '@/views/modules/popupremind/list'
	import smsregistercode from '@/views/modules/smsregistercode/list'
	import users from '@/views/modules/users/list'
	import discusspaibanxinxi from '@/views/modules/discusspaibanxinxi/list'
import config from '@/views/modules/config/list'

//2.配置路由   注意：名字
export const routes = [{
	path: '/',
	name: '系统首页',
	component: Index,
	children: [{
		// 这里不设置值，是把main作为默认页面
		path: '/',
		name: '系统首页',
		component: Home,
		meta: {icon:'', title:'center', affix: true}
	}, {
		path: '/updatePassword',
		name: '修改密码',
		component: UpdatePassword,
		meta: {icon:'', title:'updatePassword'}
	}, {
		path: '/pay',
		name: '支付',
		component: pay,
		meta: {icon:'', title:'pay'}
	}, {
		path: '/center',
		name: '个人信息',
		component: center,
		meta: {icon:'', title:'center'}
	}
	,{
		path: '/huanzhe',
		name: '患者',
		component: huanzhe
	}
	,{
		path: '/huanzhestat',
		name: '患者统计',
		component: huanzhe
	}
	,{
		path: '/yisheng',
		name: '医生',
		component: yisheng
	}
	,{
		path: '/yishengstat',
		name: '医生统计',
		component: yisheng
	}
	,{
		path: '/bingshidangan',
		name: '病史档案',
		component: bingshidangan
	}
	,{
		path: '/jiankangdangan',
		name: '健康档案',
		component: jiankangdangan
	}
	,{
		path: '/jiankangdanganstat',
		name: '健康档案统计',
		component: jiankangdangan
	}
	,{
		path: '/keshixinxi',
		name: '科室信息',
		component: keshixinxi
	}
	,{
		path: '/paibanxinxi',
		name: '排班信息',
		component: paibanxinxi
	}
	,{
		path: '/paibanxinxistat',
		name: '排班信息统计',
		component: paibanxinxi
	}
	,{
		path: '/zaixianyuyue',
		name: '在线预约',
		component: zaixianyuyue
	}
	,{
		path: '/zaixianyuyuestat',
		name: '在线预约统计',
		component: zaixianyuyue
	}
	,{
		path: '/dianzichufang',
		name: '电子处方',
		component: dianzichufang
	}
	,{
		path: '/dianzibingli',
		name: '电子病历',
		component: dianzibingli
	}
	,{
		path: '/chatmessage',
		name: '消息表',
		component: chatmessage
	}
	,{
		path: '/friend',
		name: '好友表',
		component: friend
	}
	,{
		path: '/chat',
		name: 'ai问诊',
		component: chat
	}
	,{
		path: '/syslog',
		name: '系统日志',
		component: syslog
	}
	,{
		path: '/popupremind',
		name: '弹窗提醒',
		component: popupremind
	}
	,{
		path: '/smsregistercode',
		name: '短信验证码',
		component: smsregistercode
	}
	,{
		path: '/users',
		name: '管理员',
		component: users
	}
	,{
		path: '/discusspaibanxinxi',
		name: '评论',
		component: discusspaibanxinxi
	}
	,{
		path: '/config/:type',
		name: '配置管理',
		component: config
	}
	]
	},
	{
		path: '/login',
		name: 'login',
		component: Login,
		meta: {icon:'', title:'login'}
	},
	{
		path: '/register',
		name: 'register',
		component: register,
		meta: {icon:'', title:'register'}
	},
	{
		path: '*',
		component: NotFound
	}
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
	mode: 'hash',
	/*hash模式改为history*/
	routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}
export default router;
