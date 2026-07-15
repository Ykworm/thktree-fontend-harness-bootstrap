# test-script/support/

Shared helpers: require-key, secrets.keys → `.env` bootstrap, spawn/launch.  
公共辅助：密钥硬失败、secrets 物化 `.env`、进程启动。

Never log secret values. Never commit `.env` or `docs/test/secrets.keys.md`.  
禁止打印密钥全文；禁止提交密钥文件。
