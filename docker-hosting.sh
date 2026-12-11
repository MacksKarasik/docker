docker run -d --name web -p 8080:80 nginx:alpine    # Образ nginx для поднятия сервера
curl localhost:8080                                 # Страница в локал хосте
docker port web

curl -L localhost:8080 -o index.html

docker cp ./site/index.html web:/usr/share/nginx/html/index.html

docker run -d --name web-site -p 8085:80 -v "$(pwd)"/site:/usr/share/nginx/html:ro nginx:alpine