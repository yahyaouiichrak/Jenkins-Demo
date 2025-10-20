#!/bin/bash

echo "Compilation du projet Spring Boot"
mvn clean package
echo "Construction de l'image Docker"
docker build -t ichrakyhy/devops-demo:v1 .

echo "Push de l'image vers Docker Hub"
docker push ichrakyhy/devops-demo:v1

echo "Déploiement dans Kubernetes"
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

echo "Déploiement terminé"
