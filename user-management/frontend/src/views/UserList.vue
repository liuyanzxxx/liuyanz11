<template>
  <div class="user-list-container">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>用户管理</span>
          <div>
            <span style="margin-right: 16px;">欢迎，{{ userStore.username }}</span>
            <el-button type="danger" size="small" @click="handleLogout">退出登录</el-button>
          </div>
        </div>
      </template>

      <div class="toolbar">
        <el-input v-model="keyword" placeholder="搜索用户名/邮箱/手机号" style="width: 300px;"
                  clearable @clear="loadData" @keyup.enter="loadData">
          <template #append>
            <el-button @click="loadData">搜索</el-button>
          </template>
        </el-input>
        <el-button type="primary" @click="openDialog(null)">新增用户</el-button>
      </div>

      <el-table :data="tableData" stripe border style="width: 100%; margin-top: 16px;">
        <el-table-column prop="id" label="ID" width="80" />
        <el-table-column prop="username" label="用户名" width="120" />
        <el-table-column prop="email" label="邮箱" />
        <el-table-column prop="phone" label="手机号" width="140" />
        <el-table-column prop="status" label="状态" width="80">
          <template #default="{ row }">
            <el-tag :type="row.status === 1 ? 'success' : 'danger'">
              {{ row.status === 1 ? '启用' : '禁用' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="createTime" label="创建时间" width="180" />
        <el-table-column label="操作" width="160" fixed="right">
          <template #default="{ row }">
            <el-button size="small" @click="openDialog(row)">编辑</el-button>
            <el-popconfirm title="确认删除该用户?" @confirm="handleDelete(row.id)">
              <template #reference>
                <el-button size="small" type="danger">删除</el-button>
              </template>
            </el-popconfirm>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        style="margin-top: 16px; justify-content: flex-end;"
        v-model:current-page="page"
        v-model:page-size="size"
        :page-sizes="[5, 10, 20, 50]"
        :total="total"
        layout="total, sizes, prev, pager, next, jumper"
        @size-change="loadData"
        @current-change="loadData"
      />
    </el-card>

    <el-dialog v-model="dialogVisible" :title="editingUser ? '编辑用户' : '新增用户'" width="500px">
      <el-form :model="dialogForm" :rules="dialogRules" ref="dialogFormRef" label-width="80px">
        <el-form-item label="用户名" prop="username">
          <el-input v-model="dialogForm.username" :disabled="!!editingUser" />
        </el-form-item>
        <el-form-item label="密码" prop="password" v-if="!editingUser">
          <el-input v-model="dialogForm.password" type="password" show-password />
        </el-form-item>
        <el-form-item label="邮箱" prop="email">
          <el-input v-model="dialogForm.email" />
        </el-form-item>
        <el-form-item label="手机号" prop="phone">
          <el-input v-model="dialogForm.phone" />
        </el-form-item>
        <el-form-item label="状态">
          <el-switch v-model="dialogForm.status" :active-value="1" :inactive-value="0"
                     active-text="启用" inactive-text="禁用" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="submitting" @click="handleSubmit">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '../store/user'
import { ElMessage } from 'element-plus'
import request from '../utils/request'

const router = useRouter()
const userStore = useUserStore()

const tableData = ref([])
const page = ref(1)
const size = ref(10)
const total = ref(0)
const keyword = ref('')

const dialogVisible = ref(false)
const editingUser = ref(null)
const submitting = ref(false)
const dialogFormRef = ref(null)
const dialogForm = reactive({
  username: '',
  password: '',
  email: '',
  phone: '',
  status: 1
})

const dialogRules = {
  username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }],
  email: [{ type: 'email', message: '邮箱格式不正确', trigger: 'blur' }]
}

const loadData = async () => {
  const res = await request.get('/users', {
    params: { page: page.value, size: size.value, keyword: keyword.value }
  })
  tableData.value = res.data.records
  total.value = Number(res.data.total)
}

const openDialog = (user) => {
  editingUser.value = user
  if (user) {
    Object.assign(dialogForm, { username: user.username, password: '', email: user.email, phone: user.phone, status: user.status })
  } else {
    Object.assign(dialogForm, { username: '', password: '', email: '', phone: '', status: 1 })
  }
  dialogVisible.value = true
}

const handleSubmit = async () => {
  await dialogFormRef.value.validate()
  submitting.value = true
  try {
    if (editingUser.value) {
      await request.put(`/users/${editingUser.value.id}`, {
        email: dialogForm.email,
        phone: dialogForm.phone,
        status: dialogForm.status
      })
      ElMessage.success('更新成功')
    } else {
      await request.post('/users', dialogForm)
      ElMessage.success('创建成功')
    }
    dialogVisible.value = false
    loadData()
  } finally {
    submitting.value = false
  }
}

const handleDelete = async (id) => {
  await request.delete(`/users/${id}`)
  ElMessage.success('删除成功')
  loadData()
}

const handleLogout = () => {
  userStore.logout()
  router.push('/login')
}

onMounted(() => {
  loadData()
})
</script>

<style scoped>
.user-list-container {
  padding: 20px;
  background: #f0f2f5;
  min-height: 100vh;
}
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
.toolbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>
