Запуск оффициального образа:

Сборка образа:

  docker build -t hunyuan3d-2-local .

Запуск:

  docker run -d --name hunyuan3d --gpus all -p 7860:7860 -v ${PWD}/data:/app/data -v ${PWD}/cache:/app/cache hunyuan3d-2-local

с полными путями:

  docker run -d --name hunyuan3d -p 7860:7860 -v ${PWD}/data:/app/data -v ${PWD}/cache:/app/cache hunyuan3d-2-local