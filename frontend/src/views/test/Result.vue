<template>
  <div class="test-result">
    <NavBar />
    <div class="container">
      <el-button @click="$router.back()" class="back-btn">
        <el-icon><ArrowLeft /></el-icon>
        返回
      </el-button>

      <el-card v-loading="loading">
        <div v-if="result">
          <h1>测试结果</h1>
          <div class="result-info">
            <p><strong>体质类型：</strong>{{ result.constitutionType }}</p>
            <p><strong>得分：</strong>{{ result.score }}分</p>
            <p><strong>测试时间：</strong>{{ result.testDate }}</p>
          </div>
        </div>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import { ArrowLeft } from '@element-plus/icons-vue'
import { testApi } from '@/api'
import NavBar from '@/components/NavBar.vue'

const route = useRoute()
const loading = ref(false)
const result = ref(null)

const fetchResult = async () => {
  loading.value = true
  try {
    const res = await testApi.getResult(route.params.id)
    if (res.code === 200) {
      result.value = res.data
    }
  } catch (error) {
    ElMessage.error('获取测试结果失败')
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchResult()
})
</script>

<style scoped>
.test-result {
  min-height: 100vh;
  background-color: #f5f7fa;
}

.container {
  max-width: 900px;
  margin: 0 auto;
  padding: 30px 20px;
}

.back-btn {
  margin-bottom: 20px;
}

h1 {
  color: #2c5f2d;
  margin-bottom: 30px;
}

.result-info {
  line-height: 2;
  font-size: 16px;
}

.result-info p {
  margin-bottom: 15px;
}
</style>
