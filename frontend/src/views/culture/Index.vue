<template>
  <div class="culture">
    <NavBar />
    <div class="container">
      <h1>文化长廊</h1>

      <el-tabs v-model="activeType" @tab-click="handleTabClick">
        <el-tab-pane label="全部" name="" />
        <el-tab-pane label="节气养生" name="节气养生" />
        <el-tab-pane label="名医故事" name="名医故事" />
        <el-tab-pane label="中医典故" name="中医典故" />
      </el-tabs>

      <div v-loading="loading" class="article-list">
        <el-card
          v-for="article in articleList"
          :key="article.articleId"
          class="article-card"
          shadow="hover"
          @click="goToDetail(article.articleId)"
        >
          <div class="article-header">
            <h3>{{ article.title }}</h3>
            <el-tag size="small" type="info">{{ article.type }}</el-tag>
          </div>
          <p class="article-summary">{{ article.summary || article.content }}</p>
          <div class="article-footer">
            <span class="author">作者：{{ article.author }}</span>
            <span class="views">阅读：{{ article.views }}</span>
          </div>
        </el-card>
      </div>

      <el-pagination
        v-if="total > 0"
        v-model:current-page="currentPage"
        v-model:page-size="pageSize"
        :total="total"
        layout="total, prev, pager, next"
        @current-change="fetchArticleList"
        class="pagination"
      />
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { articleApi } from '@/api'
import NavBar from '@/components/NavBar.vue'

const router = useRouter()
const loading = ref(false)
const articleList = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)
const activeType = ref('')

const fetchArticleList = async () => {
  loading.value = true
  try {
    const res = await articleApi.getList({
      page: currentPage.value,
      size: pageSize.value,
      type: activeType.value
    })

    if (res.code === 200) {
      articleList.value = res.data.records
      total.value = res.data.total
    }
  } catch (error) {
    ElMessage.error('获取文章列表失败')
  } finally {
    loading.value = false
  }
}

const handleTabClick = () => {
  currentPage.value = 1
  fetchArticleList()
}

const goToDetail = (id) => {
  router.push(`/culture/article/${id}`)
}

onMounted(() => {
  fetchArticleList()
})
</script>

<style scoped>
.culture {
  min-height: 100vh;
  background-color: #f5f7fa;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 30px 20px;
}

h1 {
  color: #2c5f2d;
  margin-bottom: 30px;
}

.article-list {
  min-height: 400px;
  margin-top: 20px;
}

.article-card {
  margin-bottom: 20px;
  cursor: pointer;
  transition: all 0.3s;
}

.article-card:hover {
  transform: translateX(5px);
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
}

.article-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
}

.article-header h3 {
  color: #2c5f2d;
  font-size: 20px;
  margin: 0;
}

.article-summary {
  color: #666;
  line-height: 1.8;
  margin-bottom: 15px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.article-footer {
  display: flex;
  justify-content: space-between;
  color: #999;
  font-size: 14px;
}

.pagination {
  display: flex;
  justify-content: center;
  margin-top: 30px;
}
</style>
