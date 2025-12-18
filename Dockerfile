FROM python:3.12.3-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Cài đặt các thư viện hệ thống cần thiết
RUN apt update && apt upgrade -y && \
    apt install -y nano unixodbc unixodbc-dev && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Cấp quyền thực thi cho script
RUN chmod +x entrypoint.sh

# Lệnh chạy mặc định khi container khởi động
CMD ["./entrypoint.sh"]