docker pull nginx:alpine                # Скачать образ
docker images                           # Посмотреть список локальных образов
docker rmi nginx:alpine                 # Удалить образ

docker run -d --name web nginx:alpine   # Запустить в фоновом режиме
docker ps                               # Посмотреть всё запущеное
            -a                          # Все включая остановленые

docker exec -it web sh                  # Зайти внутрь фонового контейнера
docker stop web                         # Остановит контейнер
docker start web                        # Запустить снова

docker rm web                           # Удалить контейнер
docker system prune                     # Убрать все остановленный контейнеры (снести)