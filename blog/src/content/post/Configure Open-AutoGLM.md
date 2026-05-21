---
title: "Configure Open-AutoGLM"
description: ""
publishDate: "20 Dec 2025"
updateDate: "20 Sep 2025"
tags: ["bash", "Android"]
---

I found a very interesting and useful open-source project [Open-AutoGLM](https://github.com/zai-org/Open-AutoGLM/).

# Install ADB

(I'm using Galaxy S24+.)

Download ADB/paltform-tools from https://developer.android.com/tools/releases/platform-tools.

Make sure my MacOS has linked with Android:

```bash
adb devices
```

```plaintext
List of devices attached
R5CX528X16A	device
```

Install [ADB KeyBoard](https://github.com/senzhk/ADBKeyBoard/blob/master/ADBKeyboard.apk) and use it.

# Download the Project

I download the project to `/Applications/Open-AutoGLM`

# Configure BigModel API

```bash
echo 'export BIGMODEL_API_KEY=My_API_Key' >> ~/.zshrc
```

# Create a Command Line Function to Use AutoGLM

Paste following function in to `~/.zshrc`:

```bash
glm() {
  /Applications/Open-AutoGLM/venv/bin/python \
    /Applications/Open-AutoGLM/main.py \
    --base-url https://open.bigmodel.cn/api/paas/v4 \
    --model autoglm-phone \
    --apikey "$BIGMODEL_API_KEY" \
    "$*"
}
```

## Usage

```bash
glm 打开美团搜索烧烤
```

![image-20251220075617839](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20251220075624346.png)

![Screenshot 2025-12-20 at 07.57.15](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20251220075749109.png)

![Screenshot 2025-12-20 at 07.57.32](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20251220075755673.png)

