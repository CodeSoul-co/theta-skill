# THETA Agent Workflow Skill

[English](README.md) | **中文**

这是 THETA workflow skill 的独立公开仓库。主 [CodeSoul-co/THETA](https://github.com/CodeSoul-co/THETA) 仓库中也保留同一份 skill，路径为 `skills/theta-workflow/`。

## 功能

`theta-workflow` 用来引导 agent 安全执行完整 THETA 主题建模流程：

- 在做任何环境配置或训练前，先检查是否存在可用 THETA 仓库。
- 如果仓库不存在，先请求用户确认后再克隆。
- 只读检查环境、`.env`、模型路径和数据集。
- 安全选择 embedding：`zero_shot` 可以确认后使用云服务；`supervised`、`unsupervised` 或任何需要 finetune 的流程必须使用本地模型。
- 推荐模型和参数。
- 生成命令但不直接执行。
- 写文件、安装依赖、调用云 API、下载模型、训练、覆盖、删除或修改 git 状态前，都必须明确确认。
- 读取并解释模型结果、调参建议和报告选项。

这个 skill 由 Markdown 指令和一个只读 Python 预检脚本组成，不依赖 Codex 专有 API。任何能读取本地文件并遵循 skill-style 指令的 agent runtime 都可以使用。

## 目录结构

```text
theta-workflow/
├── SKILL.md
├── agents/
│   └── openai.yaml
├── references/
│   ├── commands.md
│   ├── confirmation-flow.en.md
│   ├── confirmation-flow.zh.md
│   ├── result-analysis.md
│   ├── user-questions.md
│   └── workflow.md
└── scripts/
    └── inspect_theta_env.py
```

## 通用安装

把 skill 目录复制到你的 agent runtime 的 skills 目录：

```bash
mkdir -p "<AGENT_SKILLS_DIR>"
cp -R theta-workflow "<AGENT_SKILLS_DIR>/theta-workflow"
```

如果你的 agent runtime 没有固定 skills 目录，可以直接让 agent 读取：

```text
theta-workflow/SKILL.md
```

示例提示词：

```text
使用 theta-workflow 里的 THETA Workflow skill 帮我跑一个政策文本主题建模流程。
```

如果你的 runtime 支持命名 skill 调用，也可以使用 `$theta-workflow`。

## 可选 Codex 兼容安装

```bash
mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills"
cp -R theta-workflow "${CODEX_HOME:-$HOME/.codex}/skills/theta-workflow"
```

如果 runtime 会缓存 skill 列表，安装后需要重启或重新加载。

## 只读预检

在 THETA checkout 上运行：

```bash
python theta-workflow/scripts/inspect_theta_env.py \
  --repo /path/to/THETA \
  --dataset data/example \
  --mode zero_shot
```

这个 helper 不会写文件、安装依赖、调用 API、启动训练或打印密钥值。

## 和 THETA 主仓库同步

这个独立仓库镜像主 [CodeSoul-co/THETA](https://github.com/CodeSoul-co/THETA) 仓库中的 skill。THETA 主仓库 README 也会反向链接到这个独立 skill 仓库。

从 THETA checkout 拉取最新 skill：

```bash
bash scripts/sync_from_theta.sh /path/to/THETA
```

把独立仓库中的修改同步回 THETA checkout：

```bash
bash scripts/sync_to_theta.sh /path/to/THETA
```

同步后建议运行：

```bash
python /path/to/skill-creator/scripts/quick_validate.py theta-workflow
python theta-workflow/scripts/inspect_theta_env.py --repo /path/to/THETA --json
```
