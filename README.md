# OpenAI 文本摘要助手

一个使用 OpenAI API 进行智能文本摘要的 Python 应用程序。通过精心设计的提示词，让 AI 能够准确理解和总结中文文本内容。

## ✨ 功能特性

- 🤖 集成 OpenAI GPT 模型进行文本处理
- 📝 智能文本摘要，一句话概括核心内容
- 🔧 灵活的提示词设计，支持自定义模型参数
- 🛡️ 安全的 API 密钥管理
- 🚀 一键安装和运行脚本
- 📦 虚拟环境自动管理

## 📋 环境要求

- Python 3.8+
- macOS / Linux / Windows
- 有效的 OpenAI API 密钥

## 🛠️ 快速开始

### 1. 克隆项目

```bash
git clone https://github.com/Aertes/frontend-to-agent-journey.git
cd frontend-to-agent-journey
```

### 2. 一键安装

运行自动安装脚本，它会：
- 创建 Python 虚拟环境
- 安装所需依赖包
- 设置环境变量模板

```bash
./install.sh
```

### 3. 配置 API 密钥

编辑 `.env` 文件，添加你的 OpenAI API 密钥：

```bash
OPENAI_API_KEY=your-api-key-here
```

> 💡 如何获取 OpenAI API 密钥：
> 1. 访问 [OpenAI 平台](https://platform.openai.com/)
> 2. 登录账户 → API Keys → Create new secret key
> 3. 复制生成的密钥

### 4. 运行程序

```bash
./run.sh
```

## 📖 使用说明

### 基本用法

程序会自动处理预设的文本内容，并输出摘要结果：

```python
# 示例输入文本
text = """
你应该提供尽可能清晰、具体的指示，以表达你希望模型执行的任务。
这将引导模型朝向所需的输出，并降低收到无关或不正确响应的可能性。
不要将写清晰的提示与写简短的提示混淆。
在许多情况下，更长的提示可以为模型提供更多的清晰度和上下文信息，从而导致更详细和相关的输出。
"""

# 输出结果
"清晰具体的指示有助于模型产生准确输出，长提示可提供更多上下文。"
```

### 自定义文本摘要

修改 `hello-prompt.py` 中的 `text` 变量，即可处理不同的文本：

```python
# 修改这里的内容
text = f"""
[你的文本内容]
"""
```

### 模型配置

程序默认使用 `gpt-3.5-turbo` 模型，你也可以修改为其他模型：

```python
response = get_completion(prompt, model="gpt-4")  # 使用 GPT-4
```

## 📁 项目结构

```
frontend-to-agent-journey/
├── hello-prompt.py          # 主程序文件
├── requirements.txt         # Python 依赖
├── .env                     # 环境变量配置
├── .env.example            # 环境变量模板
├── .gitignore              # Git 忽略文件
├── install.sh              # 自动安装脚本
├── run.sh                  # 运行脚本
├── fix-github.sh           # GitHub 问题修复脚本
├── GITHUB_FIX_README.md    # GitHub 配置指南
└── venv/                   # Python 虚拟环境（自动创建）
```

## 🔧 手动安装（可选）

如果你不想使用自动脚本，也可以手动安装：

```bash
# 1. 创建虚拟环境
python3 -m venv venv

# 2. 激活虚拟环境
source venv/bin/activate  # Linux/macOS
# 或
venv\Scripts\activate     # Windows

# 3. 安装依赖
pip install -r requirements.txt

# 4. 配置环境变量
cp .env.example .env
# 编辑 .env 文件添加 API 密钥

# 5. 运行程序
python3 hello-prompt.py
```

## ⚙️ 配置选项

### 环境变量

| 变量名 | 描述 | 必需 |
|--------|------|------|
| `OPENAI_API_KEY` | OpenAI API 密钥 | 是 |

### 模型参数

在 `get_completion()` 函数中可以调整：

- `model`: 使用的模型 (`gpt-3.5-turbo`, `gpt-4`, 等)
- `temperature`: 随机性控制 (0.0-1.0，0表示最确定)

## 🐛 故障排除

### 常见问题

**1. ModuleNotFoundError: No module named 'openai'**
- 确保已运行 `./install.sh` 或手动安装了依赖
- 确认虚拟环境已激活

**2. API 连接超时**
- 检查网络连接
- 确认 API 密钥有效
- 可能需要使用代理

**3. Git 推送被拒绝**
- 运行 `./fix-github.sh` 修复 GitHub 配置问题
- 参考 `GITHUB_FIX_README.md` 获取详细说明

### 调试模式

启用详细错误信息：

```bash
python3 -c "
import openai
print('OpenAI 库版本:', openai.__version__)
"
```

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

1. Fork 本项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🙏 致谢

- [OpenAI](https://openai.com/) - 提供强大的 AI 模型
- [python-dotenv](https://github.com/theskumar/python-dotenv) - 环境变量管理

## 📞 联系方式

- 项目地址: [https://github.com/Aertes/frontend-to-agent-journey](https://github.com/Aertes/frontend-to-agent-journey)
- 问题反馈: [提交 Issue](https://github.com/Aertes/frontend-to-agent-journey/issues)

---

⭐ 如果这个项目对你有帮助，请给它一个星标！