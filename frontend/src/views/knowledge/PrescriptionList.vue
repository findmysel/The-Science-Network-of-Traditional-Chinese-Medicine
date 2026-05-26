<template>
  <div class="prescription-list">
    <h1>方剂大全</h1>

    <div class="search-bar">
      <el-input
        v-model="searchKeyword"
        placeholder="搜索方剂名称或拼音"
        class="search-input"
        clearable
        @keyup.enter="handleSearch"
      >
        <template #append>
          <el-button :icon="Search" @click="handleSearch" />
        </template>
      </el-input>
    </div>

    <div v-loading="loading" class="prescription-grid">
      <el-card
        v-for="prescription in prescriptionList"
        :key="prescription.prescriptionId"
        class="prescription-card"
        shadow="hover"
        @click="goToDetail(prescription.prescriptionId)"
      >
        <div class="prescription-name">{{ prescription.name }}</div>
        <div class="prescription-pinyin">{{ prescription.pinyin }}</div>
        <div class="prescription-category">
          <el-tag size="small" type="success">{{ prescription.category }}</el-tag>
        </div>
        <div class="prescription-effect">{{ prescription.effect }}</div>
      </el-card>
    </div>

    <el-pagination
      v-if="total > 0"
      v-model:current-page="currentPage"
      v-model:page-size="pageSize"
      :total="total"
      layout="total, prev, pager, next"
      @current-change="fetchPrescriptionList"
      class="pagination"
    />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Search } from '@element-plus/icons-vue'
import { prescriptionApi } from '@/api'

const router = useRouter()
const loading = ref(false)
const prescriptionList = ref([])
const currentPage = ref(1)
const pageSize = ref(12)
const total = ref(0)
const searchKeyword = ref('')

const fetchPrescriptionList = async () => {
  loading.value = true
  try {
    const res = await prescriptionApi.getList({
      page: currentPage.value,
      size: pageSize.value,
      keyword: searchKeyword.value
    })

    if (res.code === 200) {
      prescriptionList.value = res.data.records
      total.value = res.data.total
    }
  } catch (error) {
    ElMessage.error('获取方剂列表失败')
  } finally {
    loading.value = false
  }
}

const handleSearch = () => {
  currentPage.value = 1
  fetchPrescriptionList()
}

const goToDetail = (id) => {
  router.push(`/knowledge/prescription/${id}`)
}

onMounted(() => {
  fetchPrescriptionList()
})
</script>

<style scoped>
.prescription-list h1 {
  color: #2c5f2d;
  margin-bottom: 30px;
}

.search-bar {
  display: flex;
  gap: 20px;
  margin-bottom: 30px;
}

.search-input {
  flex: 1;
}

.prescription-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 20px;
  margin-bottom: 30px;
  min-height: 400px;
}

.prescription-card {
  cursor: pointer;
  transition: all 0.3s;
}

.prescription-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
}

.prescription-name {
  font-size: 20px;
  font-weight: bold;
  color: #2c5f2d;
  margin-bottom: 5px;
}

.prescription-pinyin {
  font-size: 14px;
  color: #999;
  margin-bottom: 10px;
}

.prescription-category {
  margin-bottom: 10px;
}

.prescription-effect {
  font-size: 14px;
  color: #666;
  line-height: 1.6;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.pagination {
  display: flex;
  justify-content: center;
}
</style>
