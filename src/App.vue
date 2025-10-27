<template>
  <div id="app">
    <h1>Vue 自定义聚焦指令演示</h1>
    
    <!-- 使用自定义聚焦指令 -->
    <div class="input-group">
      <label>自动聚焦输入框:</label>
      <input v-focus type="text" placeholder="页面加载时自动聚焦" />
    </div>
    
    <div class="input-group">
      <label>条件聚焦输入框:</label>
      <input v-focus="shouldFocus" type="text" placeholder="根据条件决定是否聚焦" />
      <button @click="toggleFocus">切换聚焦状态</button>
    </div>
    
    <div class="input-group">
      <label>延迟聚焦输入框:</label>
      <input ref="delayedFocusInput" type="text" placeholder="点击按钮后聚焦" />
      <button @click="focusDelayedInput">聚焦此输入框</button>
    </div>
    
    <div class="input-group">
      <label>普通输入框 (无指令):</label>
      <input type="text" placeholder="这个不会自动聚焦" />
    </div>
  </div>
</template>

<script>
import { focusDirective } from './focusDirective';

export default {
  name: 'App',
  data() {
    return {
      shouldFocus: true
    }
  },
  directives: {
    focus: focusDirective
  },
  methods: {
    toggleFocus() {
      this.shouldFocus = !this.shouldFocus;
    },
    focusDelayedInput() {
      // 直接使用JavaScript聚焦
      this.$refs.delayedFocusInput.focus();
    }
  }
}
</script>

<style>
#app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  text-align: center;
  color: #2c3e50;
  margin-top: 60px;
}

.input-group {
  margin: 20px 0;
}

input {
  padding: 10px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

button {
  padding: 10px 15px;
  margin: 5px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

button:hover {
  background-color: #359c6d;
}
</style>