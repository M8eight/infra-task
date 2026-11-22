#!/bin/bash
set -e
kubectl apply -f 00-namespace.yaml
kubectl apply -f secrets.yaml
kubectl apply -k postgres/
kubectl apply -f redis/
kubectl apply -f silo/
kubectl apply -f kafka/
kubectl apply -k keycloak/
kubectl apply -f backend/eureka-server/
kubectl apply -f backend/subscription/
kubectl apply -f backend/pdf-converter/
kubectl apply -f backend/flow-manager/
kubectl apply -f backend/api-gateway/