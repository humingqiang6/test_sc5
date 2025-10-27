import { createApp } from 'vue';
import App from './App.vue';
import { installFocusDirective } from './focusDirective';

// 创建Vue应用实例
const app = createApp(App);

// 全局注册聚焦指令
app.use(installFocusDirective);

// 挂载应用
app.mount('#app');