---
title: "First post: Creating the Website"
publishDate: "20 May 2025"
description: ""
updateDate: "20 May 2025"
tags: ["Web"]
---

I created this blog page with `astro` using "CHIRI" blog template and Aliyun ECS.

To preview the website:

```bash
pnpm run dev
```

at the root directory.

To build the website:

```bash
pnpm run build
```

at the root directory.

To upload the compiled folder `dist`:

1. Move folder `dist` to folder `Blogs`:

    ```bash
    rm -r /path/to/site/Blogs
    mv /path/to/blog/dist /path/to/site/Blogs
    ```

2. Ssh to the server and delete the original folder:

    ```bash
    cd /usr/share/nginx
    rm -r html
    ```

3. Sftp to the server and upload the `dist` folder:

    ```bash
    put -r /path/to/site /usr/share/nginx/html
    ```

4. Change the ownership of the folder:

    ```bash
    sudo chown -R www-data:www-data /usr/share/nginx/html
    ```
