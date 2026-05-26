<template>
  <el-menu
    :default-active="activeIndex"
    mode="horizontal"
    :ellipsis="false"
    background-color="#2c5f2d"
    text-color="#fff"
    active-text-color="#ffd04b"
    @select="handleSelect"
  >
    <div class="logo">
      <h2>中医文化科普</h2>
    </div>

    <el-menu-item index="/">首页</el-menu-item>
    <el-sub-menu index="knowledge">
      <template #title>中医知识库</template>
      <el-menu-item index="/knowledge/herbs">药材大全</el-menu-item>
      <el-menu-item index="/knowledge/prescriptions">方剂大全</el-menu-item>
    </el-sub-menu>
    <el-menu-item index="/test">体质测试</el-menu-item>
    <el-menu-item index="/culture">文化长廊</el-menu-item>

    <div class="flex-grow" />

    <template v-if="userStore.isLogin">
      <el-sub-menu index="user" v-if="userStore.isAdmin">
        <template #title>
          <el-icon><Setting /></el-icon>
          管理后台
        </template>
        <el-menu-item index="/admin/herbs">药材管理</el-menu-item>
        <el-menu-item index="/admin/prescriptions">方剂管理</el-menu-item>
        <el-menu-item index="/admin/articles">文章管理</el-menu-item>
      </el-sub-menu>

      <el-sub-menu index="profile">
        <template #title>
          <el-icon><User /></el-icon>
          {{ userStore.user?.nickname || userStore.user?.username }}
        </template>
        <el-menu-item @click="handleLogout">退出登录</el-menu-item>
      </el-sub-menu>
    </template>

    <template v-else>
      <el-menu-item index="/login">登录</el-menu-item>
      <el-menu-item index="/register">注册</el-menu-item>
    </template>
  </el-menu>
</template>

<script setup>
import { ref, computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { ElMessage } from 'element-plus'
import { User, Setting } from '@element-plus/icons-vue'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const activeIndex = computed(() => route.path)

const handleSelect = (key) => {
  router.push(key)
}

const handleLogout = () => {
  userStore.logout()
  ElMessage.success('退出登录成功')
  router.push('/')
}
</script>

<style scoped>
.logo {
  padding: 0 20px;
  display: flex;
  align-items: center;
}

.logo h2 {
  color: #ffd04b;
  font-size: 20px;
  font-weight: bold;
  white-space: nowrap;
}

.flex-grow {
  flex-grow: 1;
}

:deep(.el-menu--horizontal) {
  border-bottom: none;
}

:deep(.el-sub-menu__title) {
  border-bottom: none !important;
}
</style>
