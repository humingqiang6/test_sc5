// Vue全局自定义聚焦指令
export const focusDirective = {
  // Vue 3 的写法
  mounted(el, binding) {
    // 检查是否需要聚焦
    const shouldFocus = binding.value !== false;
    if (shouldFocus) {
      // 延迟聚焦，确保DOM已渲染完成
      setTimeout(() => {
        el.focus();
      }, 0);
    }
  },
  // 当绑定值更新时触发
  updated(el, binding) {
    // 如果绑定的值变为true，则聚焦元素
    if (binding.value && !binding.oldValue) {
      setTimeout(() => {
        el.focus();
      }, 0);
    }
  }
};

// 也可以单独导出安装函数
export const installFocusDirective = {
  install(app) {
    app.directive('focus', {
      mounted(el, binding) {
        const shouldFocus = binding.value !== false;
        if (shouldFocus) {
          setTimeout(() => {
            el.focus();
          }, 0);
        }
      },
      updated(el, binding) {
        if (binding.value && !binding.oldValue) {
          setTimeout(() => {
            el.focus();
          }, 0);
        }
      }
    });
  }
};

// 默认导出聚焦指令
export default focusDirective;