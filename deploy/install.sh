#!/bin/sh
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"

if kubectl get node --show-labels | grep -q topology.qsan.com/fc; then
	kubectl label nodes --all topology.qsan.com/fc-
fi

if kubectl get node --show-labels | grep -q topology.qsan.com/model; then
	kubectl label nodes --all topology.qsan.com/model-
fi


if ! kubectl get crd volumesnapshots.snapshot.storage.k8s.io > /dev/null 2>&1; then
	kubectl kustomize ${BASE_DIR}/config/crd | kubectl create -f -
fi

if ! kubectl get deploy snapshot-controller -n kube-system > /dev/null 2>&1; then
	kubectl -n kube-system kustomize ${BASE_DIR}/snapshot-controller/ | kubectl create -f -
fi

kubectl kustomize ${BASE_DIR}/ | kubectl create -f -
