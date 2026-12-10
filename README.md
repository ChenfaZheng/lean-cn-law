<p><img src="site/assets/logo.svg" height="40" alt="LEAN-CHINA-LAW 谕示裁定枢机"></p>

# 中国法律体系形式化建模与立法验证

[**在线阅读门户**](https://www.yykspace.com/lean-cn-law/) | [**认识 Lean（原理导读）**](https://www.yykspace.com/lean-cn-law/docs/about-lean.html) | [**第一期公众报告**](https://www.yykspace.com/lean-cn-law/public/phase-1.html) | [**第一期研究报告**](https://www.yykspace.com/lean-cn-law/research/phase-1.html) | [**第二期研究报告**](https://www.yykspace.com/lean-cn-law/research/phase-2.html) | [**演进路线图**](https://www.yykspace.com/lean-cn-law/docs/roadmap.html) | [**English**](README_EN.md)

[![CI](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/ci.yml?branch=main&label=CI)](https://github.com/YinkaiYu/lean-cn-law/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/github/actions/workflow/status/YinkaiYu/lean-cn-law/pages.yml?branch=main&label=Pages)](https://www.yykspace.com/lean-cn-law/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-181830.svg)](lean-toolchain)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-1854C0.svg)](LICENSE)

项目把中国成文法中的金额、期限、顺位和引用关系写成 Lean 4 可以检查的规则。我们的目标是覆盖完整成文法体系，让立法者在审议草案时检验改动，让读者从一个算例追到适用条文、文本版本和证明。

## 常见问题

**能举一个机器确实能回答的问题吗？**

选举业主委员会时，假设共有90位业主、专有部分共9,000平方米，60人参与，代表6,000平方米，人数和面积都恰好达到三分之二的参与门槛。如果30人赞成，代表3,100平方米，赞成面积已过参与面积的一半，赞成人数却只有参与者的一半，所以未达到该事项的同意门槛。这两步可以分别验证。[《民法典》第278条第1款第（三）项及第2款](corpus/civil_code_property.md) · [Lean 模型](CnLaw/Semantics/OwnersVoting.lean)

**“公序良俗”这样的概念怎么处理？普通词也会有争议吗？**

词表可以提示条文里显性的裁量用语。普通词在新案件中也可能有不同解释，没命中词表不能推出含义确定。建模时把有争议的事实归类列为输入，分别检查在各项认定下会产生什么后果。[开放纹理讨论](https://github.com/YinkaiYu/lean-cn-law/issues/20)

**怎么知道法条被正确翻译成了代码？**

Lean 检查结论是否由写下的前提推出。读懂原文、找齐配套司法解释、判断前提是否忠实，还需要人。继承编的复核就是一个例子：读者发现“推定谁先死亡”的函数忽略了另一人的情况，改变了对所谓死锁的解释。可从[问题和算例](https://github.com/YinkaiYu/lean-cn-law/issues/19)追到源码。

**发现边界就应当修法吗？能用它检验判决吗？**

一个反例首先说明在给定条件下会出现什么结果。复核者还要分辨立法技术瑕疵、需要解释的空白和有意设置的制度阶梯。公开裁判可以帮助发现遗漏的事实条件和解释口径；个案证据、程序及裁量仍需分别审查。公众可从[第一期图文报告](https://www.yykspace.com/lean-cn-law/public/phase-1.html)了解算例，再到[复核记录](docs/audit-log.md)查后续讨论。

**与 Lexifina 有什么关系？普通法系也能用这种方法吗？**

项目起步时参考了 [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law)。不同法域都可以验证成文规则在给定条件下的推论；规则的效力、条文结构和个案适用依据要按各自法域建模。中国项目沿用部分发现表字段，并保留中文法条定位、双语解释和法学分类。[本库字段说明](results/SCHEMA.md)

**不懂 Lean 可以贡献什么？**

给出一条带版本的官方条文、一个能算出不同结果的例子，或一份已回应争议的司法解释，就能发起有价值的复核。会写代码的贡献者可以先在路线图对应的 issue 下认领一个验收项，再提交 PR。[贡献指南](CONTRIBUTING.md)

## 文档入口

| 要解决的问题 | 去哪里看 |
|---|---|
| 项目坚持哪些长期原则？ | [协作准则](AGENTS.md) |
| 下一项工作由谁做，怎样才算完成？ | [路线图](docs/ROADMAP.md) · [开放任务](https://github.com/YinkaiYu/lean-cn-law/issues) · [在审 PR](https://github.com/YinkaiYu/lean-cn-law/pulls) |
| 怎样建模、运行核验、审查和作出决策？ | [开发指南](docs/developer-guide.md) · [维护者手册](docs/maintainer-playbook.md) |
| 已验证哪些结论，依据在哪里？ | [当前研究报告](https://www.yykspace.com/lean-cn-law/research/phase-2.html) · [条文映射](docs/legal-mapping.md) · [发现数据](results/) · [一期归档](https://www.yykspace.com/lean-cn-law/research/phase-1.html) |

## 贡献者与许可

本项目由开源社区平等共建，衷心感谢每一位参与形式化建模、法学复核、问题反馈与法规清单核对的贡献者（以下按 GitHub 用户名顺序自动同步，完整动态名单见 [GitHub Contributors](https://github.com/YinkaiYu/lean-cn-law/graphs/contributors)）：

<!-- contributors:start -->
<table>
  <tr>
    <td align="center" width="145">
      <a href="https://github.com/alan-yahya">
        <img src="https://avatars.githubusercontent.com/u/67372285?v=4&amp;s=96" width="64" height="64" alt="alan-yahya" /><br />
        <sub><b>@alan-yahya</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/alexfanzong">
        <img src="https://avatars.githubusercontent.com/u/252719942?v=4&amp;s=96" width="64" height="64" alt="alexfanzong" /><br />
        <sub><b>@alexfanzong</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/asecond001">
        <img src="https://avatars.githubusercontent.com/u/45568874?v=4&amp;s=96" width="64" height="64" alt="asecond001" /><br />
        <sub><b>@asecond001</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/congwen-dotcom">
        <img src="https://avatars.githubusercontent.com/u/319395646?v=4&amp;s=96" width="64" height="64" alt="congwen-dotcom" /><br />
        <sub><b>@congwen-dotcom</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/crazywoola">
        <img src="https://avatars.githubusercontent.com/u/100913391?v=4&amp;s=96" width="64" height="64" alt="crazywoola" /><br />
        <sub><b>@crazywoola</b></sub>
      </a>
    </td>
  </tr>
  <tr>
    <td align="center" width="145">
      <a href="https://github.com/LianghongMo">
        <img src="https://avatars.githubusercontent.com/u/119024240?v=4&amp;s=96" width="64" height="64" alt="LianghongMo" /><br />
        <sub><b>@LianghongMo</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/maix00">
        <img src="https://avatars.githubusercontent.com/u/59402841?v=4&amp;s=96" width="64" height="64" alt="maix00" /><br />
        <sub><b>@maix00</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/messyqokee">
        <img src="https://avatars.githubusercontent.com/u/59786486?v=4&amp;s=96" width="64" height="64" alt="messyqokee" /><br />
        <sub><b>@messyqokee</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/picasso250">
        <img src="https://avatars.githubusercontent.com/u/1884104?v=4&amp;s=96" width="64" height="64" alt="picasso250" /><br />
        <sub><b>@picasso250</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/scruple2026">
        <img src="https://avatars.githubusercontent.com/u/281195729?v=4&amp;s=96" width="64" height="64" alt="scruple2026" /><br />
        <sub><b>@scruple2026</b></sub>
      </a>
    </td>
  </tr>
  <tr>
    <td align="center" width="145">
      <a href="https://github.com/taohuang1998th-droid">
        <img src="https://avatars.githubusercontent.com/u/269095561?v=4&amp;s=96" width="64" height="64" alt="taohuang1998th-droid" /><br />
        <sub><b>@taohuang1998th-droid</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/weartem13">
        <img src="https://avatars.githubusercontent.com/u/146886523?v=4&amp;s=96" width="64" height="64" alt="weartem13" /><br />
        <sub><b>@weartem13</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/WenjieChenfromChina">
        <img src="https://avatars.githubusercontent.com/u/159882841?v=4&amp;s=96" width="64" height="64" alt="WenjieChenfromChina" /><br />
        <sub><b>@WenjieChenfromChina</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/YinkaiYu">
        <img src="https://avatars.githubusercontent.com/u/104674783?v=4&amp;s=96" width="64" height="64" alt="YinkaiYu" /><br />
        <sub><b>@YinkaiYu</b></sub>
      </a>
    </td>
    <td align="center" width="145">
      <a href="https://github.com/Zhen1999">
        <img src="https://avatars.githubusercontent.com/u/64884652?v=4&amp;s=96" width="64" height="64" alt="Zhen1999" /><br />
        <sub><b>@Zhen1999</b></sub>
      </a>
    </td>
  </tr>
</table>
<!-- contributors:end -->

- **开源协议**：本项目代码、验证模型与研究文档采用 **Apache License 2.0**（详见 [`LICENSE`](LICENSE)）；`corpus/` 目录内收录的中国法律法规与司法解释原文依据《中华人民共和国著作权法》第五条第（一）项属于公有领域文件（详见 [`NOTICE`](NOTICE)）。
- **免责声明**：本项目全部内容仅用于立法技术研究、法学教育交流与公共讨论，**不构成任何具体案件、劳动争议、遗产分配或税务申报的正式法律意见、律师建议、税务筹划方案或司法裁判依据**。现实个案请结合全部证据材料、最新有效规定与专业律师、税务师意见处理。

## Star History

[![GitHub Star 数量随时间的变化](https://api.star-history.com/svg?repos=YinkaiYu/lean-cn-law&type=Date)](https://www.star-history.com/#YinkaiYu/lean-cn-law&Date)
