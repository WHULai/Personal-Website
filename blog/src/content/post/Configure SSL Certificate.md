---
title: "Configure SSL Certificate"
description: ""
publishDate: "7 Dec 2025"
updateDate: "7 Dec 2025"
tags: ["Web"]
---

Download the SSL certificate from Aliyun:

![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20251207003034381.png)

![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20251207003224680.png)

Upload the the the ECS server `/usr/share/nginx/cert/`:

![image-20251207003411307](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20251207003411348.png)

Restart Nginx service:

```bash
sudo pkill -9 nginx && sudo systemctl start nginx
```

