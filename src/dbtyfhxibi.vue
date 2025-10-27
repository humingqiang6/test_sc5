<template>
  <div class="focus-directive-demo">
    <h2>Vue 自定义聚焦指令示例</h2>
    
    <!-- 使用自定义聚焦指令的输入框 -->
    <div class="input-container">
      <label>自动聚焦输入框:</label>
      <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    </div>
    
    <div class="input-container">
      <label>条件聚焦输入框:</label>
      <input v-focus="autoFocus" type="text" placeholder="根据数据属性决定是否聚焦" />
      <button @click="toggleAutoFocus">切换自动聚焦</button>
    </div>
    
    <div class="input-container">
      <label>手动聚焦输入框:</label>
      <input ref="manualFocusInput" type="text" placeholder="点击按钮使此输入框获得焦点" />
      <button @click="focusInput">手动聚焦</button>
    </div>
    
    <div class="input-container">
      <label>普通输入框:</label>
      <input type="text" placeholder="这个输入框不会自动获得焦点" />
    </div>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveComponent',
  data() {
    return {
      autoFocus: true
    }
  },
  methods: {
    toggleAutoFocus() {
      this.autoFocus = !this.autoFocus;
    },
    focusInput() {
      // 手动聚焦输入框
      this.$refs.manualFocusInput.focus();
    }
  },
  directives: {
    // 自定义聚焦指令定义
    focus: {
      // Vue 3 中的 mounted 钩子，等同于 Vue 2 中的 inserted
      mounted(el, binding) {
        // 检查指令是否应该执行聚焦
        const shouldFocus = binding.value !== false;
        
        if (shouldFocus) {
          // 使用 setTimeout 确保 DOM 已经更新完成
          setTimeout(() => {
            el.focus();
            
            // 可选：添加视觉反馈，比如选中文本
            if (el.select) {
              el.select();
            }
          }, 50); // 50ms 延迟以确保渲染完成
        }
      },
      // 当绑定值更新时触发
      updated(el, binding) {
        // 检查新值是否为真且旧值为假，如果是，则聚焦
        if (binding.value && !binding.oldValue) {
          setTimeout(() => {
            el.focus();
          }, 50);
        }
      }
    }
  }
}
</script>

<style scoped>
.focus-directive-demo {
  padding: 20px;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  max-width: 600px;
  margin: 0 auto;
}

h2 {
  color: #2c3e50;
  text-align: center;
  margin-bottom: 30px;
}

.input-container {
  margin-bottom: 20px;
  text-align: left;
  max-width: 400px;
  margin-left: auto;
  margin-right: auto;
}

label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
  color: #34495e;
}

input {
  width: 100%;
  padding: 10px;
  border: 2px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  transition: border-color 0.3s;
  box-sizing: border-box;
}

input:focus {
  outline: none;
  border-color: #3498db;
  box-shadow: 0 0 5px rgba(52, 152, 219, 0.5);
}

button {
  margin-top: 10px;
  padding: 10px 15px;
  background-color: #3498db;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 14px;
  transition: background-color 0.3s;
}

button:hover {
  background-color: #2980b9;
}
</style>