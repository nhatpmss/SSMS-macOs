# SSMS-macOs
Link for dev-kit older version here: https://drive.google.com/drive/folders/1vsWOghAInwmcGJQIuBqRaW74R50w-lSM?usp=drive_link

## Cài đặt Microsoft SQL Server cho Macbook 

1. Cài đặt Homebrew (30s)
Mở Terminal và chạy lệnh sau:
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```
Sau khi cài đặt xong thì thêm đường dẫn Homebrew vào biến môi trường PATH:
```bash
echo 'export PATH="/opt/homebrew/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

Kiểm traHomebrew đã được cài đặt thành công:
```bash
brew --version
```

Cài đặt docker, visual studio code và azure data studio 
```bash
brew install --cask docker visual-studio-code azure-data-studio
```

Lưu nội dung bên dưới thnh file docker-compose.yml vào thư mục hiện tại
```yaml
services:
  mssql: # service name
      image: mcr.microsoft.com/mssql/server:latest
      container_name: mssql
      hostname: sql-server
      environment:
        ACCEPT_EULA: "Y"
        MSSQL_SA_PASSWORD: "yourStrong(!)Password"
      ports:
        - "1433:1433"
      volumes:
        - ./data:/home
```

2. Chạy docker
```bash
docker-compose up -d
```
