<template>
  <div class="home">
    <NavBar />

    <div class="hero">
      <div class="hero-content">
        <h1>中医文化科普网络系统</h1>
        <p>传承中医智慧，弘扬传统文化</p>
        <div class="hero-buttons">
          <el-button type="primary" size="large" @click="$router.push('/knowledge/herbs')">
            探索中医知识
          </el-button>
          <el-button size="large" @click="$router.push('/test')">
            体质测试
          </el-button>
        </div>
      </div>
    </div>

    <div class="features">
      <el-row :gutter="30">
        <el-col :xs="24" :sm="12" :md="6">
          <el-card class="feature-card" shadow="hover" @click="$router.push('/knowledge/herbs')">
            <div class="feature-icon">🌿</div>
            <h3>药材大全</h3>
            <p>了解中药材的功效、用法和禁忌</p>
          </el-card>
        </el-col>

        <el-col :xs="24" :sm="12" :md="6">
          <el-card class="feature-card" shadow="hover" @click="$router.push('/knowledge/prescriptions')">
            <div class="feature-icon">📜</div>
            <h3>方剂大全</h3>
            <p>学习经典方剂的组成和应用</p>
          </el-card>
        </el-col>

        <el-col :xs="24" :sm="12" :md="6">
          <el-card class="feature-card" shadow="hover" @click="$router.push('/test')">
            <div class="feature-icon">🔍</div>
            <h3>体质测试</h3>
            <p>了解自己的中医体质类型</p>
          </el-card>
        </el-col>

        <el-col :xs="24" :sm="12" :md="6">
          <el-card class="feature-card" shadow="hover" @click="$router.push('/culture')">
            <div class="feature-icon">📖</div>
            <h3>文化长廊</h3>
            <p>阅读养生文章和名医故事</p>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <div class="intro">
      <el-card>
        <h2>关于中医</h2>
        <p>
          中医学是中国传统医学，具有数千年的历史。它以阴阳五行作为理论基础，
          将人体看成是气、形、神的统一体，通过"望闻问切"四诊合参的方法，
          探求病因、病性、病位，分析病机及人体内五脏六腑、经络关节、气血津液的变化，
          判断邪正消长，进而得出病名，归纳出证型，以辨证论治原则，制定"汗、吐、下、和、温、清、补、消"等治法，
          使用中药、针灸、推拿、按摩、拔罐、气功、食疗等多种治疗手段，使人体达到阴阳调和而康复。
        </p>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import NavBar from '@/components/NavBar.vue'
</script>

<style scoped>
.home {
  min-height: 100vh;
  background-color: #f5f7fa;
}

.hero {
  background: linear-gradient(135deg, #2c5f2d 0%, #4a7c59 100%);
  color: white;
  padding: 100px 20px;
  text-align: center;
}

.hero-content h1 {
  font-size: 48px;
  margin-bottom: 20px;
  font-weight: bold;
}

.hero-content p {
  font-size: 24px;
  margin-bottom: 40px;
  opacity: 0.9;
}

.hero-buttons {
  display: flex;
  gap: 20px;
  justify-content: center;
}

.features {
  max-width: 1200px;
  margin: -50px auto 60px;
  padding: 0 20px;
}

.feature-card {
  text-align: center;
  cursor: pointer;
  transition: transform 0.3s;
  margin-bottom: 20px;
}

.feature-card:hover {
  transform: translateY(-10px);
}

.feature-icon {
  font-size: 60px;
  margin-bottom: 20px;
}

.feature-card h3 {
  font-size: 20px;
  margin-bottom: 10px;
  color: #2c5f2d;
}

.feature-card p {
  color: #666;
  font-size: 14px;
}

.intro {
  max-width: 1200px;
  margin: 0 auto 60px;
  padding: 0 20px;
}

.intro h2 {
  color: #2c5f2d;
  margin-bottom: 20px;
  font-size: 28px;
  text-align: center;
}

.intro p {
  line-height: 2;
  color: #666;
  font-size: 16px;
  text-indent: 2em;
}

@media (max-width: 768px) {
  .hero-content h1 {
    font-size: 32px;
  }

  .hero-content p {
    font-size: 18px;
  }

  .hero-buttons {
    flex-direction: column;
    align-items: center;
  }
}
</style>
