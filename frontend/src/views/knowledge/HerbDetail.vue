<template>
  <div class="herb-detail">
    <el-button @click="$router.back()" class="back-btn">
      <el-icon><ArrowLeft /></el-icon>
      返回
    </el-button>

    <el-card v-loading="loading">
      <div v-if="herb">
        <div class="header">
          <h1>{{ herb.name }}</h1>
          <el-tag>{{ herb.category }}</el-tag>
        </div>

        <div class="pinyin">拼音：{{ herb.pinyin }}</div>
        <div class="latin-name" v-if="herb.latinName">拉丁名：{{ herb.latinName }}</div>

        <el-divider />

        <div class="section">
          <h3>功效</h3>
          <p>{{ herb.effect }}</p>
        </div>

        <div class="section" v-if="herb.usage">
          <h3>用法用量</h3>
          <p>{{ herb.usage }}</p>
        </div>

        <div class="section" v-if="herb.contraindication">
          <h3>禁忌</h3>
          <el-alert type="warning" :closable="false">
            {{ herb.contraindication }}
          </el-alert>
        </div>

        <div class="section" v-if="herb.description">
          <h3>详细描述</h3>
          <p class="description">{{ herb.description }}</p>
        </div>
      </div>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import { ArrowLeft } from '@element-plus/icons-vue'
import { herbApi } from '@/api'

const route = useRoute()
const loading = ref(false)
const herb = ref(null)

const fetchHerbDetail = async () => {
  loading.value = true
  try {
    const res = await herbApi.getDetail(route.params.id)
    if (res.code === 200) {
      herb.value = res.data
    }
  } catch (error) {
    ElMessage.error('获取药材详情失败')
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchHerbDetail()
})
</script>

<style scoped>
.herb-detail {
  max-width: 900px;
  margin: 0 auto;
}

.back-btn {
  margin-bottom: 20px;
}

.header {
  display: flex;
  align-items: center;
  gap: 20px;
  margin-bottom: 20px;
}

.header h1 {
  color: #2c5f2d;
  font-size: 32px;
  margin: 0;
}

.pinyin, .latin-name {
  color: #666;
  font-size: 14px;
  margin-bottom: 10px;
}

.section {
  margin-bottom: 30px;
}

.section h3 {
  color: #2c5f2d;
  font-size: 20px;
  margin-bottom: 15px;
}

.section p {
  line-height: 2;
  color: #666;
  font-size: 16px;
}

.description {
  text-indent: 2em;
}
</style>
