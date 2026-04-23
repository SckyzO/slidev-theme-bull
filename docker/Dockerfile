FROM node:20-alpine
# node_modules est monté via un volume nommé Docker.
# chmod 777 garantit que n'importe quel UID hôte peut écrire dedans
# quand Docker initialise le volume depuis cette image.
RUN mkdir -p /workspace/node_modules && chmod 777 /workspace/node_modules
WORKDIR /workspace
EXPOSE 3030
