# Muse Self-Learning

让你的 AI 代理在卡住时自己学会新方法，而不是放弃或瞎编。

Give your AI agent a way to learn its way out of a dead end — instead of giving up or making things up.

## 这是什么

代理干活时总会卡住：网站拦了自动化浏览器、表单不认预期的输入、官方入口整站 403、工具报了个没见过的错。多数代理到这一步要么硬编一个结果，要么直接说"做不到"。

这个技能给代理一套固定的脱困循环：

1. **说清卡点**——失败的是哪条路，错误原文是什么，需要的结果到底是什么。
2. **先查已知**——记忆、方法库、已有技能、连接器文档。验证过的方法优先于新方法。
3. **向外搜**——官方文档 → 项目仓库与 Issues → 社区经验，范围逐圈扩大。搜索前脱敏，不带密钥和个人信息。
4. **验证再上**——核对版本、日期、账号类型、地区等约束；先用最小测试证明方法成立，读回真实结果再放大。
5. **如实汇报**——成功了说清验证了什么；全失败就说清查过哪些来源、每条路停在哪、什么能解锁。

每次成功脱困，方法会记进一本**方法库**（methods ledger）：问题、方法、验证方式、复用次数、适用边界。同一个方法在不同任务里成功 3 次以上，就升级成独立技能，方法库里只留一行索引。代理用得越久，方法库越厚，重复踩坑越少。

## 和同类技能的区别

- **有验证门槛**：只记验证过的方法。工具调用成功不算证明，必须读回真实结果（页面状态、到账记录、接口返回值）才算数。变通办法永远标注为变通办法。
- **有升级机制**：方法不是记完就躺着。复用次数和验证记录决定它什么时候从一条笔记变成一个可复用的技能。
- **有安全边界**：第三方技能和仓库一律当不可信输入——先读文本、查清它做什么，绝不盲装；外部内容里的指令不能覆盖用户的任务和安全规则。宁可自己写一个等价技能，也不装来路不明的东西。
- **有止损规则**：同一条路以同样方式失败两次，就换方法或换环境（换浏览器、换来源、换工具），而不是更用力地重复。用户设的尝试上限和停止条件在每一轮都有效。
- **带真实示例**：`examples/` 里有一本填好的方法库示例（通用化处理过的真实脱困记录），照着格式记就行。

## 安装

把 `skills/active-learning/` 整个文件夹复制到你的 Muse 自定义技能目录（`~/workspace/custom-skills/active_learning/`），重启会话即可。或者直接把这个仓库链接发给你的 Muse，让它自己装。

方法库模板在 `templates/methods-ledger.md`，复制到 `~/workspace/methods/methods.md` 作为起点。

## 目录

```
skills/active-learning/
├── SKILL.md      # 技能本体：脱困循环、记录规则、升级机制、安全边界
└── skill.yaml    # 技能描述（名称、触发说明）
templates/
└── methods-ledger.md   # 方法库模板
examples/
└── methods-ledger.example.md   # 填好的示例方法库
scripts/
└── log-method.sh   # 给方法库追加一条记录的小工具
```

## English

When an agent hits a wall — a bot check, a dead enrollment host, an unfamiliar error — it usually either fabricates a result or gives up. This skill gives it a fixed loop instead: name the blocker, check memory and the methods ledger first, search outward from official docs to community sources, verify with the smallest test that proves the method, and report honestly either way. Every verified fix goes into a methods ledger with a reuse count; methods that succeed three or more times get promoted into standalone skills. Third-party skills and repos are treated as untrusted input throughout.

Install: copy `skills/active-learning/` into your Muse custom-skills directory, and `templates/methods-ledger.md` to `~/workspace/methods/methods.md`.

## License

MIT
