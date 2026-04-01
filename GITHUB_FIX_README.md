# GitHub 推送问题解决方案

## 问题描述
`fatal: unable to access 'https://github.com/Aertes/frontend-to-agent-journey.git/': Failed to connect to github.com port 443 after 75002 ms: Couldn't connect to server`

## 解决方案

### 方法一：使用修复脚本（推荐）
运行自动修复脚本：
```bash
./fix-github.sh
```

### 方法二：手动配置

1. **检查网络连接**
```bash
ping -c 3 github.com
```

2. **生成 Personal Access Token**
   - 访问：https://github.com/settings/tokens
   - 点击 "Generate new token (classic)"
   - 权限：勾选 `repo` (全选)
   - 生成并复制令牌

3. **配置 Git 凭据存储**
```bash
git config --global credential.helper store
```

4. **推送时输入凭据**
```bash
git push --set-upstream origin main
```
当提示输入用户名和密码时：
- 用户名：你的 GitHub 用户名
- 密码：Personal Access Token（不是 GitHub 密码）

### 方法三：使用 SSH（需要 SSH 密钥）

1. **确保 SSH 密钥存在**
```bash
ls -la ~/.ssh/
```

2. **更改远程仓库 URL 为 SSH**
```bash
git remote set-url origin git@github.com:Aertes/frontend-to-agent-journey.git
```

3. **启动 SSH 代理**
```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_rsa
```

4. **推送**
```bash
git push --set-upstream origin main
```

## 常见问题

- **网络超时**：检查防火墙和代理设置
- **认证失败**：确认使用 Personal Access Token 而不是密码
- **SSH 连接问题**：确保 SSH 密钥已添加到 GitHub 账户

## 验证推送成功
```bash
git log --oneline -5
git status
```