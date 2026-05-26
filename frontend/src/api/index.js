import request from '@/utils/request'

/**
 * 用户相关API
 */
export const userApi = {
  // 用户注册
  register(data) {
    return request({
      url: '/user/register',
      method: 'post',
      data
    })
  },

  // 用户登录
  login(data) {
    return request({
      url: '/user/login',
      method: 'post',
      data
    })
  },

  // 获取用户信息
  getUserInfo(id) {
    return request({
      url: `/user/${id}`,
      method: 'get'
    })
  }
}

/**
 * 药材相关API
 */
export const herbApi = {
  // 获取药材列表
  getList(params) {
    return request({
      url: '/herb/list',
      method: 'get',
      params
    })
  },

  // 获取药材详情
  getDetail(id) {
    return request({
      url: `/herb/${id}`,
      method: 'get'
    })
  }
}

/**
 * 方剂相关API
 */
export const prescriptionApi = {
  // 获取方剂列表
  getList(params) {
    return request({
      url: '/prescription/list',
      method: 'get',
      params
    })
  },

  // 获取方剂详情
  getDetail(id) {
    return request({
      url: `/prescription/${id}`,
      method: 'get'
    })
  }
}

/**
 * 文章相关API
 */
export const articleApi = {
  // 获取文章列表
  getList(params) {
    return request({
      url: '/article/list',
      method: 'get',
      params
    })
  },

  // 获取文章详情
  getDetail(id) {
    return request({
      url: `/article/${id}`,
      method: 'get'
    })
  }
}

/**
 * 测试相关API
 */
export const testApi = {
  // 提交测试结果
  submit(data) {
    return request({
      url: '/test/submit',
      method: 'post',
      data
    })
  },

  // 获取用户测试历史
  getHistory(userId) {
    return request({
      url: `/test/history/${userId}`,
      method: 'get'
    })
  },

  // 获取测试结果详情
  getResult(id) {
    return request({
      url: `/test/result/${id}`,
      method: 'get'
    })
  }
}

/**
 * 管理员相关API
 */
export const adminApi = {
  // 药材管理
  herb: {
    add(data) {
      return request({
        url: '/admin/herb/add',
        method: 'post',
        data
      })
    },
    update(id, data) {
      return request({
        url: `/admin/herb/update/${id}`,
        method: 'put',
        data
      })
    },
    delete(id) {
      return request({
        url: `/admin/herb/delete/${id}`,
        method: 'delete'
      })
    }
  },

  // 方剂管理
  prescription: {
    add(data) {
      return request({
        url: '/admin/prescription/add',
        method: 'post',
        data
      })
    },
    update(id, data) {
      return request({
        url: `/admin/prescription/update/${id}`,
        method: 'put',
        data
      })
    },
    delete(id) {
      return request({
        url: `/admin/prescription/delete/${id}`,
        method: 'delete'
      })
    }
  },

  // 文章管理
  article: {
    add(data) {
      return request({
        url: '/admin/article/add',
        method: 'post',
        data
      })
    },
    update(id, data) {
      return request({
        url: `/admin/article/update/${id}`,
        method: 'put',
        data
      })
    },
    delete(id) {
      return request({
        url: `/admin/article/delete/${id}`,
        method: 'delete'
      })
    }
  }
}
