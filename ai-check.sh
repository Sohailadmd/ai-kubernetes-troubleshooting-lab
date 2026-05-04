#!/bin/bash

echo "Checking for issues..."

POD=$(kubectl get pods | grep -E 'CrashLoopBackOff|ImagePullBackOff' | awk '{print $1}')

if [ -z "$POD" ]; then
  echo "✅ No issues found"
  exit 0
fi

echo "Problem found in pod: $POD"

kubectl describe pod $POD > debug.txt
kubectl logs $POD >> debug.txt

echo "🤖 AI ANALYSIS"

if grep -q "ImagePullBackOff" debug.txt; then
  echo "Root Cause: Invalid image"
  kubectl set image deployment/nginx nginx=nginx
  echo "✅ Auto-fix applied"

elif grep -q "CrashLoopBackOff" debug.txt; then
  echo "Root Cause: Application crash"
  echo "Manual fix required"

else
  echo "Unknown issue"
fi

