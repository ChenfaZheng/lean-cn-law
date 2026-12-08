# 参与贡献指南（Contributing to LEAN-CHINA-LAW）

欢迎法学研究者、立法工作者、法官、律师、财税与人力从业者，以及关注公共法学的读者共同参与 LEAN-CHINA-LAW 的建设。

---

## 方式一：通过网页提交线索与意见

1. **提交疑似法律逻辑漏洞或算例冲突线索**
   - 直接打开 [法律漏洞 / 冲突线索模板](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=legal-loophole.md) 提交一条反馈；
   - 只需用自然语言写清：**相关法条原文 + 触发场景（具体工资金额、工龄或亲属关系）+ 实务影响 + 您的修改建议**；
   - 如果事例来源于真实案件，请务必做好姓名、公司名、案号等个人隐私与涉密信息脱敏。
2. **对现有结论做“法条忠实性”对抗复核**
   - 审阅 [`docs/findings-for-public.md`](docs/findings-for-public.md) 与 [`docs/amendment-proposals.md`](docs/amendment-proposals.md)；
   - 使用 [法条核对与法学复核模板](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=legal-review.md) 指出：哪些情形已被最新司法解释解决、哪些属于立法有意留白、以及修法草案是否符合我国立法技术规范。
3. **提名下一批需要“数学体检”的中国法律法规**
   - 使用 [新增法规建议模板](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=new-statute.md)，推荐社会关注度高或计算/顺位复杂的法规（如《公司法》《企业破产法》《社会保险法》《刑法》总则等）。

---

## 方式二：借助 AI 助手参与补充

将下方括号内的内容换成您的想法，直接发给您的 AI 助手（如千问办公、Workbuddy、豆包、DeepSeek Harness、Claude Code 等）即可：

```text
请帮我向开源项目 https://github.com/YinkaiYu/lean-cn-law 贡献以下内容：【填写想补充的法律法规、漏洞线索或修改意见】。请先拉取仓库并阅读其中的 AGENTS.md，按规范完成修改、核验并帮我提交贡献（PR）。
```

---

## 方式三：仓库规范与验证说明

仓库目录结构、法定文本校对准则、形式化核验规范与自动化检查流程统一维护在 [`AGENTS.md`](AGENTS.md) 与 [`.github/PULL_REQUEST_TEMPLATE.md`](.github/PULL_REQUEST_TEMPLATE.md) 中，供维护者与 AI 协作工具查阅。
