<template>
  <div class="admin">
    <NavBar />
    <div class="container">
      <h1>后台管理</h1>
      <el-row :gutter="20">
        <el-col :span="6">
          <el-menu default-active="herbs" @select="handleMenuSelect">
            <el-menu-item index="herbs">
              <el-icon><Goods /></el-icon>
              <span>药材管理</span>
            </el-menu-item>
            <el-menu-item index="prescriptions">
              <el-icon><Document /></el-icon>
              <span>方剂管理</span>
            </el-menu-item>
            <el-menu-item index="articles">
              <el-icon><Reading /></el-icon>
              <span>文章管理</span>
            </el-menu-item>
          </el-menu>
        </el-col>
        <el-col :span="18">
          <router-view />
        </el-col>
      </el-row>
    </div>
  </div>
</template>

<script setup>
import { useRouter } from 'vue-router'
import { Goods, Document, Reading } from '@element-plus/icons-vue'
import NavBar from '@/components/NavBar.vue'

const router = useRouter()

const handleMenuSelect = (key) => {
  router.push(`/admin/${key}`)
}
</script>

<style scoped>
.admin {
  min-height: 100vh;
  background-color: #f5f7fa;
}

.container {
  max-width: 1400px;
  margin: 0 auto;
  padding: 30px 20px;
}

h1 {
  color: #2c5f2d;
  margin-bottom: 30px;
}
</style>
