# Imagen base
FROM nginx:alpine

# Copia los archivos HTML y CSS al directorio de nginx
COPY index.html /usr/share/nginx/html/
COPY style.css /usr/share/nginx/html/

# Expone el puerto 80
EXPOSE 80
