<template>
  <div class="article-detail">
    <NavBar />
    <div class="container">
      <el-button @click="$router.back()" class="back-btn">
        <el-icon><ArrowLeft /></el-icon>
        返回
      </el-button>

      <el-card v-loading="loading">
        <div v-if="article">
          <div class="article-header">
            <h1>{{ article.title }}</h1>
            <div class="article-meta">
              <el-tag>{{ article.type }}</el-tag>
              <span class="author">作者：{{ article.author }}</span>
              <span class="views">阅读：{{ article.views }}</span>
            </div>
          </div>

          <el-divider />

          <div class="article-content" v-html="formatContent(article.content)"></div>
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
import { articleApi } from '@/api'
import NavBar from '@/components/NavBar.vue'

const route = useRoute()
const loading = ref(false)
const article = ref(null)

const fetchArticleDetail = async () => {
  loading.value = true
  try {
    const res = await articleApi.getDetail(route.params.id)
    if (res.code === 200) {
      article.value = res.data
    }
  } catch (error) {
    ElMessage.error('获取文章详情失败')
  } finally {
    loading.value = false
  }
}

const formatContent = (content) => {
  return content.replace(/\n/g, '<br>')
}

onMounted(() => {
  fetchArticleDetail()
})
</script>

<style scoped>
.article-detail {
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

.article-header h1 {
  color: #2c5f2d;
  font-size: 32px;
  margin-bottom: 20px;
}

.article-meta {
  display: flex;
  gap: 20px;
  align-items: center;
  color: #666;
  font-size: 14px;
}

.article-content {
  line-height: 2.5;
  color: #333;
  font-size: 16px;
  padding: 20px 0;
}

.article-content :deep(p) {
  margin-bottom: 20px;
  text-indent: 2em;
}
</style>
