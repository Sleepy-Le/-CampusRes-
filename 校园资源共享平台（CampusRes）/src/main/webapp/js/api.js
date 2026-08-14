/**
 * 统一 API 请求工具
 * 后端返回格式: { code: number, message: string, data: any }
 * code: 200 成功 | 400 参数错误 | 401 未登录 | 403 权限不足 | 404 不存在 | 500 服务器错误
 */

// 从 <meta name="ctx" content="..."> 读取上下文路径。
// 每个 HTML 页面的 <head> 中都应包含：<meta name="ctx" content="/demo_1_0_SNAPSHOT_war">
// 如果没有该 meta 标签，则自动从 URL 推断。
const BASE = (function() {
  // 优先从 meta 标签读取
  var meta = document.querySelector('meta[name="ctx"]');
  if (meta) return meta.getAttribute('content') || '';

  // 降级：从 URL 推断
  var path = location.pathname;
  // 根路径或根目录下的文件，无上下文路径
  if (path === '/' || path.indexOf('/', 1) === -1) return '';
  // 查找 /pages/ 标记 — 上下文路径是它之前的部分
  var idx = path.indexOf('/pages/');
  if (idx > 0) return path.substring(0, idx);
  // 查找 /index.html — 上下文路径是它所在的目录
  var lastSlash = path.lastIndexOf('/');
  if (lastSlash > 0) return path.substring(0, lastSlash);
  return '';
})();

const API = {
  async request(url, options = {}) {
    const method = options.method || 'GET';
    const params = options.params;
    const raw = options.raw || false;

    let fullUrl = BASE + url;
    if (params) {
      const qs = Object.entries(params)
        .filter(([, v]) => v !== null && v !== undefined && v !== '')
        .map(([k, v]) => encodeURIComponent(k) + '=' + encodeURIComponent(v))
        .join('&');
      if (qs) fullUrl += '?' + qs;
    }

    const fetchOptions = { method, credentials: 'same-origin' };

    if (options.formData) {
      fetchOptions.body = options.formData;
    } else if (options.body && method !== 'GET') {
      fetchOptions.headers = { 'Content-Type': 'application/json' };
      fetchOptions.body = JSON.stringify(options.body);
    }

    try {
      const res = await fetch(fullUrl, fetchOptions);

      if (raw) return res;

      // Try to parse JSON; if server returned HTML (e.g. Tomcat error page), handle gracefully
      let json;
      try {
        json = await res.json();
      } catch (parseErr) {
        var msg = '服务器返回了非 JSON 响应 (HTTP ' + res.status + ')';
        if (window._toast) window._toast(msg, 'error');
        throw new Error(msg);
      }

      if (json.code === 401) {
        // Don't redirect if already on login/register page to avoid loops
        var p = location.pathname;
        var isOnAuthPage = p.indexOf('login.html') !== -1 || p.indexOf('register.html') !== -1;
        if (!isOnAuthPage) {
          if (window._toast) window._toast('请先登录', 'warning');
          localStorage.removeItem('currentUser');
          setTimeout(() => { location.href = BASE + '/pages/login.html'; }, 1000);
        }
        throw new Error(json.message || '未登录');
      }

      if (json.code === 403) {
        if (window._toast) window._toast('权限不足', 'error');
        throw new Error('权限不足');
      }

      if (json.code !== 200) {
        if (window._toast) window._toast(json.message || '请求失败', 'error');
        throw new Error(json.message || '请求失败');
      }

      return json.data;
    } catch (err) {
      if (err.name === 'TypeError' && err.message === 'Failed to fetch') {
        if (window._toast) window._toast('网络连接失败，请检查后端服务', 'error');
      }
      throw err;
    }
  },

  get(url, params)     { return this.request(url, { method: 'GET', params }); },
  post(url, body)      { return this.request(url, { method: 'POST', body }); },
  del(url)             { return this.request(url, { method: 'DELETE' }); },
  upload(url, formData){ return this.request(url, { method: 'POST', formData }); },
  download(url)        { return this.request(url, { method: 'GET', raw: true }); },
};
