FROM node:22-bullseye

# Системні залежності
RUN apt-get update && apt-get install -y git build-essential wget

# Завантажуємо та встановлюємо CMake 3.26
RUN wget https://github.com/Kitware/CMake/releases/download/v3.26.4/cmake-3.26.4-linux-x86_64.sh \
    && sh cmake-3.26.4-linux-x86_64.sh --skip-license --prefix=/usr/local \
    && rm cmake-3.26.4-linux-x86_64.sh

# Встановлюємо pnpm глобально
RUN npm install -g pnpm

# Робоча директорія
WORKDIR /app

# Копіюємо проект
COPY . .

# Встановлюємо залежності
RUN pnpm install

# Відкриваємо порт
EXPOSE 3000

# Старт
CMD ["pnpm", "start"]
