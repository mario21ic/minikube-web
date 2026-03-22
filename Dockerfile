FROM node:20-alpine

# node-pty requires build tools and a real PTY environment
RUN apk add --no-cache python3 docker-cli make g++ bash curl gnupg ebtables socat iproute2 util-linux

#RUN curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/arm64/kubectl" && \
RUN curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" && \
    install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl && \
    rm kubectl
RUN curl -LO https://github.com/kubernetes/minikube/releases/latest/download/minikube-linux-amd64 && \
    install minikube-linux-amd64 /usr/local/bin/minikube && \ 
    rm minikube-linux-amd64
#RUN curl -LO https://github.com/kubernetes/minikube/releases/latest/download/minikube-linux-arm64 && \
#    install minikube-linux-arm64 /usr/local/bin/minikube && \ 
#    rm minikube-linux-arm64
#RUN minikube start --driver=docker --force


WORKDIR /app

COPY package*.json ./

# Rebuild native modules (node-pty) inside the container
RUN npm install --build-from-source

COPY . .

ENV PORT=3001

EXPOSE 3001

CMD ["node", "server.js"]
