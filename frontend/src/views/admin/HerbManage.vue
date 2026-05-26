<template>
  <div class="herb-manage">
    <div class="toolbar">
      <el-button type="primary" @click="handleAdd">
        <el-icon><Plus /></el-icon>
        添加药材
      </el-button>
    </div>

    <el-table :data="herbList" v-loading="loading" stripe>
      <el-table-column prop="herbId" label="ID" width="80" />
      <el-table-column prop="name" label="名称" width="120" />
      <el-table-column prop="pinyin" label="拼音" width="120" />
      <el-table-column prop="category" label="分类" width="100" />
      <el-table-column prop="effect" label="功效" show-overflow-tooltip />
      <el-table-column label="操作" width="180" fixed="right">
        <template #default="{ row }">
          <el-button size="small" @click="handleEdit(row)">编辑</el-button>
          <el-popconfirm title="确定删除吗？" @confirm="handleDelete(row.herbId)">
            <template #reference>
              <el-button size="small" type="danger">删除</el-button>
            </template>
          </el-popconfirm>
        </template>
      </el-table-column>
    </el-table>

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
import { ElMessage } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import { herbApi, adminApi } from '@/api'

const loading = ref(false)
const herbList = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)

const fetchHerbList = async () => {
  loading.value = true
  try {
    const res = await herbApi.getList({
      page: currentPage.value,
      size: pageSize.value
    })

    if (res.code === 200) {
      herbList.value = res.data.records
      total.value = res.data.total
    }
  } catch (error) {
    ElMessage.error('获取列表失败')
  } finally {
    loading.value = false
  }
}

const handleAdd = () => {
  ElMessage.info('添加功能待实现')
}

const handleEdit = (row) => {
  ElMessage.info('编辑功能待实现')
}

const handleDelete = async (id) => {
  try {
    const res = await adminApi.herb.delete(id)
    if (res.code === 200) {
      ElMessage.success('删除成功')
      fetchHerbList()
    }
  } catch (error) {
    ElMessage.error('删除失败')
  }
}

onMounted(() => {
  fetchHerbList()
})
</script>

<style scoped>
.herb-manage {
  background: white;
  padding: 20px;
  border-radius: 8px;
}

.toolbar {
  margin-bottom: 20px;
}

.pagination {
  margin-top: 20px;
  display: flex;
  justify-content: center;
}
</style>
