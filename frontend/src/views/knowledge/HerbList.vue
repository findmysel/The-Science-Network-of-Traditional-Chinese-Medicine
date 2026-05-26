<template>
  <div class="herb-list">
    <h1>药材大全</h1>

    <div class="search-bar">
      <el-input
        v-model="searchKeyword"
        placeholder="搜索药材名称或拼音"
        class="search-input"
        clearable
        @keyup.enter="handleSearch"
      >
        <template #append>
          <el-button :icon="Search" @click="handleSearch" />
        </template>
      </el-input>

      <el-select v-model="category" placeholder="选择分类" clearable @change="handleSearch">
        <el-option label="全部分类" value="" />
        <el-option label="补虚药" value="补虚药" />
        <el-option label="利水渗湿药" value="利水渗湿药" />
        <el-option label="活血化瘀药" value="活血化瘀药" />
      </el-select>
    </div>

    <div v-loading="loading" class="herb-grid">
      <el-card
        v-for="herb in herbList"
        :key="herb.herbId"
        class="herb-card"
        shadow="hover"
        @click="goToDetail(herb.herbId)"
      >
        <div class="herb-name">{{ herb.name }}</div>
        <div class="herb-pinyin">{{ herb.pinyin }}</div>
        <div class="herb-category">
          <el-tag size="small">{{ herb.category }}</el-tag>
        </div>
        <div class="herb-effect">{{ herb.effect }}</div>
      </el-card>
    </div>

    <el-pagination
      v-if="total > 0"
      v-model:current-page="currentPage"
      v-model:page-size="pageSize"
      :total="total"
      layout="total, prev, pager, next"
      @current-change="fetchHerbList"
      class="pagination"
    />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Search } from '@element-plus/icons-vue'
import { herbApi } from '@/api'

const router = useRouter()

const loading = ref(false)
const herbList = ref([])
const currentPage = ref(1)
const pageSize = ref(12)
const total = ref(0)
const searchKeyword = ref('')
const category = ref('')

const fetchHerbList = async () => {
  loading.value = true
  try {
    const res = await herbApi.getList({
      page: currentPage.value,
      size: pageSize.value,
      keyword: searchKeyword.value,
      category: category.value
    })

    if (res.code === 200) {
      herbList.value = res.data.records
      total.value = res.data.total
    }
  } catch (error) {
    ElMessage.error('获取药材列表失败')
  } finally {
    loading.value = false
  }
}

const handleSearch = () => {
  currentPage.value = 1
  fetchHerbList()
}

const goToDetail = (id) => {
  router.push(`/knowledge/herb/${id}`)
}

onMounted(() => {
  fetchHerbList()
})
</script>

<style scoped>
.herb-list h1 {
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

.herb-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 20px;
  margin-bottom: 30px;
  min-height: 400px;
}

.herb-card {
  cursor: pointer;
  transition: all 0.3s;
}

.herb-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
}

.herb-name {
  font-size: 20px;
  font-weight: bold;
  color: #2c5f2d;
  margin-bottom: 5px;
}

.herb-pinyin {
  font-size: 14px;
  color: #999;
  margin-bottom: 10px;
}

.herb-category {
  margin-bottom: 10px;
}

.herb-effect {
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
