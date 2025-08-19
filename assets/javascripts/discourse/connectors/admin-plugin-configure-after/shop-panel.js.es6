import { apiInitializer } from "discourse/lib/api";
import { ajax } from "discourse/lib/ajax";
import { getURL } from "discourse-common/lib/get-url";

export default apiInitializer("1.11.0", (api) => {
  api.decoratePluginOutlet("admin-plugin-configure:after", (elem, args) => {
    const { pluginId } = args;
    if (pluginId !== "discourse-shop-pro-20250819-lite") return;
    const box = document.createElement("div");
    box.className = "card shop-admin";
    box.innerHTML = `
      <h3>快捷入口</h3>
      <p><a class="btn" href="${getURL('/shop/public/products')}" target="_blank">打开前台列表</a>
         <a class="btn" href="${getURL('/admin/site_settings/category/plugins?filter=shop')}" target="_blank">打开商城设置</a></p>
      <h3>订单（最近200）</h3>
      <table class="grid"><thead><tr><th>ID</th><th>用户</th><th>金额</th><th>状态</th><th>创建时间</th><th>发货</th></tr></thead><tbody></tbody></table>
    `;
    elem.append(box);
    const tbody = box.querySelector("tbody");
    function load() {
      ajax(getURL('/shop/admin/orders')).then((rows)=>{
        tbody.innerHTML = rows.map(r=>`<tr>
          <td>${r.id}</td><td>${r.user_id||''}</td><td>¥${(r.amount_cents||0)/100}</td>
          <td>${r.status||''}</td><td>${r.created_at}</td>
          <td><button class="btn btn-small" data-id="${r.id}">发货</button></td>
        </tr>`).join('');
        tbody.querySelectorAll("button[data-id]").forEach(btn=>{
          btn.onclick = ()=>{
            const id = btn.getAttribute("data-id");
            const carrier = prompt("快递公司编码（如 yunda/yuantong/zhongtong/shentong/sf）");
            if(!carrier) return;
            const tracking_no = prompt("运单号");
            if(!tracking_no) return;
            ajax(getURL(`/shop/admin/orders/${id}/ship`), { type:"POST", data:{ carrier, tracking_no } }).then(load);
          };
        });
      });
    }
    load();
  });
});
