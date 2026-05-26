<template>
  <div class="prescription-detail">
    <el-button @click="$router.back()" class="back-btn">
      <el-icon><ArrowLeft /></el-icon>
      返回
    </el-button>

    <el-card v-loading="loading">
      <div v-if="prescription">
        <div class="header">
          <h1>{{ prescription.name }}</h1>
          <el-tag type="success">{{ prescription.category }}</el-tag>
        </div>

        <div class="pinyin">拼音：{{ prescription.pinyin }}</div>

        <el-divider />

        <div class="section">
          <h3>功效</h3>
          <p>{{ prescription.effect }}</p>
        </div>

        <div class="section" v-if="prescription.composition">
          <h3>组成</h3>
          <p>{{ prescription.composition }}</p>
        </div>

        <div class="section" v-if="prescription.usage">
          <h3>用法</h3>
          <p>{{ prescription.usage }}</p>
        </div>

        <div class="section" v-if="prescription.indications">
          <h3>主治</h3>
          <p>{{ prescription.indications }}</p>
        </div>

        <div class="section" v-if="prescription.contraindication">
          <h3>禁忌</h3>
          <el-alert type="warning" :closable="false">
            {{ prescription.contraindication }}
          </el-alert>
        </div>

        <div class="section" v-if="prescription.source">
          <h3>出处</h3>
          <p>{{ prescription.source }}</p>
        </div>

        <div class="section" v-if="prescription.description">
          <h3>详细描述</h3>
          <p class="description">{{ prescription.description }}</p>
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
import { prescriptionApi } from '@/api'

const route = useRoute()
const loading = ref(false)
const prescription = ref(null)

const fetchPrescriptionDetail = async () => {
  loading.value = true
  try {
    const res = await prescriptionApi.getDetail(route.params.id)
    if (res.code === 200) {
      prescription.value = res.data
    }
  } catch (error) {
    ElMessage.error('获取方剂详情失败')
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchPrescriptionDetail()
})
</script>

<style scoped>
.prescription-detail {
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

.pinyin {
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
