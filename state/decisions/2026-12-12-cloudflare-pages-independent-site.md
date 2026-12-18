# Cloudflare Pages 独立站上线经验

- Date: 2026-12-12
- Decision: 小型独立网页需要快速获得公网入口时，默认优先建立独立 Cloudflare Pages 项目并使用自动生成的 `*.pages.dev` 地址；不要挂进无关主项目，也不要把 Pages 部署成功误写成已绑定自定义域名。
- Scope: 跨项目可复用的静态站、轻量工具页和媒体播放页上线方法。
- Reason: 这条路径已真实跑通，项目隔离清楚，手机可直接访问，也不要求先改现有主站或 DNS。

## 已验证路径

1. 在目标项目自己的目录准备静态资源和 Pages Functions；不复制到其他业务项目。
2. 用 Wrangler OAuth 登录 Cloudflare，创建独立 Pages project。
3. 用 `wrangler pages deploy <静态目录> --project-name <项目名> --branch main` 发布；Cloudflare 自动分配 `*.pages.dev` 地址。
4. Wrangler 在 Windows 上若因网络代理或 TLS 出现 `fetch failed`，可以保留 OAuth 登录，改用 Cloudflare Pages REST API 创建项目或更新环境变量，再回到 Wrangler 上传资源和 Functions。
5. Pages 单个静态资源必须控制在平台允许范围内。对纯人声音频，可转为 64 kbps 单声道 MP3，在音质可接受的情况下显著降低体积；若仍超限，再启用 R2，不要一开始就扩建存储链路。
6. R2 尚未在账户启用时，创建 bucket 会返回错误码 `10042`；这代表账户能力未开启，不是 OAuth 登录失败。
7. 需要密码时，把访问密码放在 Pages 的 `secret_text` 环境变量中，由 Functions 校验；取消密码时同时删除验证逻辑和未再使用的 secret。
8. `robots.txt`、`noindex` 响应头只能降低搜索引擎收录概率，不等于访问控制。

## 最小闭环

- 无 Cookie 打开首页，确认预期的 HTTP 状态和页面内容。
- 直接请求一个真实媒体资源，确认状态码和 MIME 类型。
- 浏览器实际播放，确认 `currentTime` 持续前进，而不是只看上传成功。
- 用手机宽度检查横向溢出和主要控件可见性。

## 尚未验证

- 本次只验证了 Cloudflare 自动生成的 `*.pages.dev` 地址，没有执行自定义域名的 DNS 绑定、证书签发和最终 HTTPS 回读。以后完成自定义域名实测后，再把那部分补成已验证路径。

- Rejected alternative: 未启用 R2 时，不为几十 MB 的纯人声音频强行开通额外存储；先压缩到 Pages 可接受的单文件大小更简单。
- Review trigger: 首次真实绑定自定义域名、Pages/R2 限制变化，或媒体质量要求不再适合 64 kbps 单声道时。
- Project truth reference: 本经验来自一次独立媒体页的真实部署和手机端回读；具体项目路径、网址、内容和凭据不进入全局公开工作区。
