<template>
  <div class="test">
    <NavBar />
    <div class="container">
      <h1>中医体质测试</h1>

      <el-card v-if="!submitted">
        <el-form :model="answers" label-position="top">
          <div v-for="(question, index) in questions" :key="index" class="question">
            <h3>{{ index + 1 }}. {{ question.question }}</h3>
            <el-radio-group v-model="answers[`q${index + 1}`]">
              <el-radio :label="5">完全符合</el-radio>
              <el-radio :label="4">基本符合</el-radio>
              <el-radio :label="3">一般</el-radio>
              <el-radio :label="2">不太符合</el-radio>
              <el-radio :label="1">完全不符合</el-radio>
            </el-radio-group>
          </div>

          <el-button type="primary" @click="submitTest" :loading="loading" size="large">
            提交测试
          </el-button>
        </el-form>
      </el-card>

      <el-card v-else>
        <el-result icon="success" title="测试完成">
          <template #sub-title>
            <h2>您的体质类型：{{ result.constitutionType }}</h2>
            <p>得分：{{ result.score }}分</p>
          </template>

          <template #extra>
            <div class="suggestions">
              <h3>养生建议</h3>
              <div v-if="suggestions" class="suggestion-content">
                <p><strong>饮食建议：</strong>{{ suggestions.diet }}</p>
                <p><strong>运动建议：</strong>{{ suggestions.exercise }}</p>
                <p><strong>情志调养：</strong>{{ suggestions.emotion }}</p>
              </div>
            </div>

            <el-button type="primary" @click="resetTest">重新测试</el-button>
          </template>
        </el-result>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { testApi } from '@/api'
import { useUserStore } from '@/stores/user'
import NavBar from '@/components/NavBar.vue'

const userStore = useUserStore()
const loading = ref(false)
const submitted = ref(false)
const result = ref(null)

const questions = [
  { question: '您精力充沛吗？' },
  { question: '您容易疲乏吗？' },
  { question: '您容易气短、呼吸短促吗？' },
  { question: '您手脚发凉吗？' },
  { question: '您胃部、背部或腰膝部怕冷吗？' },
  { question: '您容易感冒吗？' },
  { question: '您感到口干咽燥、总想喝水吗？' },
  { question: '您面部或鼻部有油腻感或者油亮发光吗？' },
  { question: '您感到心情郁闷、不开心吗？' },
  { question: '您感到紧张或焦虑吗？' }
]

const answers = reactive({})

const suggestions = computed(() => {
  if (!result.value || !result.value.report) return null
  try {
    const reportObj = JSON.parse(result.value.report)
    return reportObj.suggestions
  } catch {
    return null
  }
})

const submitTest = async () => {
  // 检查是否所有问题都已回答
  if (Object.keys(answers).length < questions.length) {
    ElMessage.warning('请回答所有问题')
    return
  }

  loading.value = true
  try {
    const res = await testApi.submit({
      userId: userStore.user.userId,
      answers: answers
    })

    if (res.code === 200) {
      result.value = res.data
      submitted.value = true
      ElMessage.success('测试提交成功')
    }
  } catch (error) {
    ElMessage.error(error.message || '提交失败')
  } finally {
    loading.value = false
  }
}

const resetTest = () => {
  submitted.value = false
  result.value = null
  Object.keys(answers).forEach(key => delete answers[key])
}
</script>

<style scoped>
.test {
  min-height: 100vh;
  background-color: #f5f7fa;
}

.container {
  max-width: 900px;
  margin: 0 auto;
  padding: 30px 20px;
}

h1 {
  color: #2c5f2d;
  margin-bottom: 30px;
  text-align: center;
}

.question {
  margin-bottom: 30px;
  padding: 20px;
  background: #f9f9f9;
  border-radius: 8px;
}

.question h3 {
  color: #333;
  margin-bottom: 15px;
  font-size: 16px;
}

.suggestions {
  text-align: left;
  margin-bottom: 30px;
}

.suggestions h3 {
  color: #2c5f2d;
  margin-bottom: 20px;
}

.suggestion-content p {
  line-height: 2;
  color: #666;
  margin-bottom: 10px;
}
</style>
