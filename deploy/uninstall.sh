#!/bin/sh
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"

kubectl kustomize ${BASE_DIR}/ | kubectl delete -f -

if kubectl get node --show-labels | grep -q topology.qsan.com/fc; then
	kubectl label nodes --all topology.qsan.com/fc-
fi

if kubectl get node --show-labels | grep -q topology.qsan.com/model; then
	kubectl label nodes --all topology.qsan.com/model-
fi
