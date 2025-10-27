<template>
  <div>
    <h2>Vue自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="点击按钮使此输入框获得焦点" ref="focusInput" />
    <button @click="focusInput">聚焦输入框</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  methods: {
    focusInput() {
      // 触发自定义指令更新
      this.$refs.focusInput.focus();
    }
  },
  directives: {
    // 全局注册的自定义聚焦指令
    focus: {
      // 当被绑定的元素插入到 DOM 中时……
      mounted(el) {
        // 聚焦元素
        el.focus();
      }
    },
    // 按需聚焦的指令
    focusOnDemand: {
      // 只在初始绑定时聚焦
      mounted(el) {
        // 不在这里聚焦，只在需要时聚焦
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
button {
  padding: 8px 16px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
button:hover {
  background-color: #0056b3;
}
</style>