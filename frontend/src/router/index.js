import { createRouter, createWebHistory } from 'vue-router'
import { useUserStore } from '@/stores/user'

const routes = [
  {
    path: '/',
    name: 'Home',
    component: () => import('@/views/home/Index.vue'),
    meta: { title: '首页' }
  },
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/user/Login.vue'),
    meta: { title: '登录' }
  },
  {
    path: '/register',
    name: 'Register',
    component: () => import('@/views/user/Register.vue'),
    meta: { title: '注册' }
  },
  {
    path: '/knowledge',
    name: 'Knowledge',
    component: () => import('@/views/knowledge/Index.vue'),
    meta: { title: '中医知识库' },
    children: [
      {
        path: 'herbs',
        name: 'HerbList',
        component: () => import('@/views/knowledge/HerbList.vue'),
        meta: { title: '药材大全' }
      },
      {
        path: 'herb/:id',
        name: 'HerbDetail',
        component: () => import('@/views/knowledge/HerbDetail.vue'),
        meta: { title: '药材详情' }
      },
      {
        path: 'prescriptions',
        name: 'PrescriptionList',
        component: () => import('@/views/knowledge/PrescriptionList.vue'),
        meta: { title: '方剂大全' }
      },
      {
        path: 'prescription/:id',
        name: 'PrescriptionDetail',
        component: () => import('@/views/knowledge/PrescriptionDetail.vue'),
        meta: { title: '方剂详情' }
      }
    ]
  },
  {
    path: '/test',
    name: 'Test',
    component: () => import('@/views/test/Index.vue'),
    meta: { title: '体质测试', requiresAuth: true }
  },
  {
    path: '/test/result/:id',
    name: 'TestResult',
    component: () => import('@/views/test/Result.vue'),
    meta: { title: '测试结果', requiresAuth: true }
  },
  {
    path: '/culture',
    name: 'Culture',
    component: () => import('@/views/culture/Index.vue'),
    meta: { title: '文化长廊' }
  },
  {
    path: '/culture/article/:id',
    name: 'ArticleDetail',
    component: () => import('@/views/culture/ArticleDetail.vue'),
    meta: { title: '文章详情' }
  },
  {
    path: '/admin',
    name: 'Admin',
    component: () => import('@/views/admin/Index.vue'),
    meta: { title: '后台管理', requiresAuth: true, requiresAdmin: true },
    children: [
      {
        path: 'herbs',
        name: 'AdminHerbs',
        component: () => import('@/views/admin/HerbManage.vue'),
        meta: { title: '药材管理', requiresAuth: true, requiresAdmin: true }
      },
      {
        path: 'prescriptions',
        name: 'AdminPrescriptions',
        component: () => import('@/views/admin/PrescriptionManage.vue'),
        meta: { title: '方剂管理', requiresAuth: true, requiresAdmin: true }
      },
      {
        path: 'articles',
        name: 'AdminArticles',
        component: () => import('@/views/admin/ArticleManage.vue'),
        meta: { title: '文章管理', requiresAuth: true, requiresAdmin: true }
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

// 路由守卫
router.beforeEach((to, from, next) => {
  const userStore = useUserStore()

  // 设置页面标题
  document.title = `${to.meta.title || ''} - 中医文化科普网络系统`

  // 检查是否需要登录
  if (to.meta.requiresAuth && !userStore.isLogin) {
    next('/login')
    return
  }

  // 检查是否需要管理员权限
  if (to.meta.requiresAdmin && !userStore.isAdmin) {
    next('/')
    return
  }

  next()
})

export default router
