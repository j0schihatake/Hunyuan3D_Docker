# syntax=docker/dockerfile:1
FROM pytorch/pytorch:2.5.1-cuda12.4-cudnn9-devel

WORKDIR /app

# Установка системных зависимостей
RUN apt-get update && apt-get install -y \
    git \
    libgl1-mesa-glx \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# Клонирование репозитория Hunyuan3D-2
RUN git clone https://github.com/Tencent/Hunyuan3D-2.git .

# Установка Python-зависимостей
RUN pip install -r requirements.txt

# Компиляция пользовательских CUDA-расширений для текстур
RUN cd hy3dgen/texgen/custom_rasterizer && python setup.py install
RUN cd hy3dgen/texgen/differentiable_renderer && python setup.py install

# Копирование файлов gradio приложения (если они есть в репозитории)
# COPY gradio_app.py .

# Открытие порта для веб-интерфейса
EXPOSE 7860

# Команда для запуска Gradio приложения
CMD ["python", "gradio_app.py"]