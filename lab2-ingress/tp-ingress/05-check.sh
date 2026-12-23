#!/usr/bin/env bash
set -e
NS=tp-ingress
echo "1. Namespace :"
kubectl get ns $NS
echo "2. Pods :"
kubectl -n $NS get pods
echo "3. Service :"
kubectl -n $NS get svc echo-svc
echo "4. Ingress :"
kubectl -n $NS get ingress echo-ingress
echo "5. Adresse Ingress :"
kubectl -n $NS get ingress echo-ingress -o jsonpath='{.status.loadBalancer.ingress[0].ip}{"\n"}'
echo "6. Test DNS local :"
nslookup echo.lab.local || echo "➜ Ajoutez echo.lab.local dans /etc/hosts"
